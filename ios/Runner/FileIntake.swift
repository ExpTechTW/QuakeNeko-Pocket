import Flutter
import UIKit
import UniformTypeIdentifiers

/// Files that come from other apps: dragged onto the page, or in a folder the user picks.
///
/// The other side of `lib/shared/files/file_intake.dart`. It copies them into a folder of the cache
/// and gives Dart the paths: iOS opens the originals to this app only for a moment, and the engine
/// reads a path. Dart deletes each folder when it is done with it.
final class FileIntake: NSObject, FlutterPlugin {
  private let registrar: FlutterPluginRegistrar
  private let channel: FlutterMethodChannel
  private var limits = IntakeLimits(files: 0, bytes: 0, depth: 0)
  private weak var watched: UIView?

  /// Whether the page takes files where the finger last was. Dart answers a moment after iOS has
  /// asked, so this is the answer to the question before. Until the first one, yes: a drop that
  /// nobody takes does nothing, but one that is refused here never gets as far as Dart.
  private var taken = true
  private var drops = 0
  private var picking: FlutterResult?

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "qnp/files", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(
      FileIntake(registrar: registrar, channel: channel), channel: channel)
  }

  private init(registrar: FlutterPluginRegistrar, channel: FlutterMethodChannel) {
    self.registrar = registrar
    self.channel = channel
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "start":
      start(call.arguments as? [String: Int] ?? [:])
      result(nil)
    case "pickFolder":
      pickFolder(result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func start(_ given: [String: Int]) {
    limits = IntakeLimits(
      files: given["maxFiles"] ?? 0, bytes: given["maxBytes"] ?? 0, depth: given["maxDepth"] ?? 0)
    IntakeCopy.deleteLeftovers()
    // Dart calls when it runs, and by then the page has its view. After a hot restart it calls
    // again.
    guard let view = registrar.viewController?.view, view !== watched else { return }
    view.addInteraction(UIDropInteraction(delegate: self))
    watched = view
  }

  /// What `copy` holds, for Dart. Off the main thread.
  private static func files(of copy: IntakeCopy) -> [String: Any] {
    ["folder": copy.folder.path, "paths": copy.paths, "unread": copy.unread]
  }
}

// MARK: - Dragged files

extension FileIntake: UIDropInteractionDelegate {
  func dropInteraction(_ interaction: UIDropInteraction, canHandle session: UIDropSession) -> Bool {
    session.items.contains { $0.itemProvider.fileType != nil }
  }

  func dropInteraction(_ interaction: UIDropInteraction, sessionDidEnter session: UIDropSession) {
    taken = true
  }

  func dropInteraction(
    _ interaction: UIDropInteraction, sessionDidUpdate session: UIDropSession
  ) -> UIDropProposal {
    channel.invokeMethod("drag", arguments: place(of: session)) { [weak self] answer in
      if let answer = answer as? Bool { self?.taken = answer }
    }
    return UIDropProposal(operation: taken ? .copy : .cancel)
  }

  func dropInteraction(_ interaction: UIDropInteraction, sessionDidExit session: UIDropSession) {
    channel.invokeMethod("leave", arguments: nil)
  }

  func dropInteraction(_ interaction: UIDropInteraction, sessionDidEnd session: UIDropSession) {
    channel.invokeMethod("leave", arguments: nil)
  }

  func dropInteraction(_ interaction: UIDropInteraction, performDrop session: UIDropSession) {
    drops += 1
    let id = drops
    let copy = IntakeCopy(limits: limits)
    channel.invokeMethod("drop", arguments: place(of: session).merging(["id": id]) { $1 }) {
      if $0 as? Bool != true { copy.cancel() }
    }
    // Only in this call does iOS hand out what is dragged, so it starts before Dart has answered.
    let group = DispatchGroup()
    for (number, provider) in session.items.map(\.itemProvider).enumerated() {
      guard let type = provider.fileType else { continue }
      group.enter()
      copy.loads.append(
        provider.loadInPlaceFileRepresentation(forTypeIdentifier: type) { url, _, error in
          // On a thread of the system's, and the file is there only until this returns.
          if let url {
            copy.take(url, number)
          } else {
            copy.missed(provider.suggestedName ?? "", error)
          }
          group.leave()
        })
    }
    group.notify(queue: .global(qos: .userInitiated)) { [channel] in
      copy.finish()
      let failure = copy.failure
      let files = Self.files(of: copy).merging(["id": id]) { $1 }
      DispatchQueue.main.async {
        if let failure {
          channel.invokeMethod(
            "failed", arguments: ["id": id, "code": failure.code, "message": failure.message])
        } else {
          channel.invokeMethod("received", arguments: files)
        }
      }
    }
  }

  private func place(of session: UIDropSession) -> [String: Any] {
    let point = watched.map(session.location(in:)) ?? .zero
    return ["x": point.x, "y": point.y]
  }
}

extension NSItemProvider {
  /// The type of the file this is; nil for a piece of text or a link that was dragged. A file comes
  /// with its name or its address. Some apps give only one of them, and some neither.
  var fileType: String? {
    let has = { (type: UTType) in self.hasItemConformingToTypeIdentifier(type.identifier) }
    guard suggestedName != nil || has(.fileURL) || !(has(.text) || has(.url)) else { return nil }
    // The address is a type of its own, and loading that gives the address, not the file.
    return registeredTypeIdentifiers.first { UTType($0)?.conforms(to: .url) != true }
  }
}

// MARK: - A picked folder

extension FileIntake: UIDocumentPickerDelegate, UIAdaptivePresentationControllerDelegate {
  private func pickFolder(_ result: @escaping FlutterResult) {
    guard picking == nil, var top = registrar.viewController else {
      result(FlutterError(code: "failed", message: "no page to open the picker over", details: nil))
      return
    }
    while let over = top.presentedViewController { top = over }
    picking = result
    let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.folder])
    picker.delegate = self
    // The sheet can also be swiped away.
    picker.presentationController?.delegate = self
    top.present(picker, animated: true)
  }

  func documentPicker(
    _ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]
  ) {
    guard let result = picking else { return }
    picking = nil
    let copy = IntakeCopy(limits: limits, textOnly: true)
    DispatchQueue.global(qos: .userInitiated).async {
      for (number, url) in urls.enumerated() { copy.take(url, number) }
      copy.finish()
      let failure = copy.failure
      let files = Self.files(of: copy)
      DispatchQueue.main.async {
        result(
          failure.map { FlutterError(code: $0.code, message: $0.message, details: nil) } ?? files)
      }
    }
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) { closed() }

  func presentationControllerDidDismiss(_ presentationController: UIPresentationController) {
    closed()
  }

  private func closed() {
    picking?(nil)
    picking = nil
  }
}

// MARK: - Copying

/// The most one drag or one folder may bring.
struct IntakeLimits {
  let files: Int
  let bytes: Int
  let depth: Int
}

/// The copies of one drag or one picked folder, in a folder of their own.
///
/// What another app gives is not trusted. Its names are made safe before they are part of a path, a
/// link is not followed, and what is copied is counted while it is copied: a size that a file states
/// can be wrong. Too much ends the whole of it, so that nobody takes half a folder for all of it.
final class IntakeCopy {
  struct Failure: Error {
    let code: String
    let message: String
  }

  /// Copies of a run that ended are in another folder than this run's.
  private static let root = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
    .appendingPathComponent("intake", isDirectory: true)
  private static let run = root.appendingPathComponent(UUID().uuidString, isDirectory: true)

  static func deleteLeftovers() {
    DispatchQueue.global(qos: .utility).async {
      let old = try? FileManager.default.contentsOfDirectory(
        at: root, includingPropertiesForKeys: nil)
      for folder in old ?? [] where folder.lastPathComponent != run.lastPathComponent {
        try? FileManager.default.removeItem(at: folder)
      }
    }
  }

  let folder = run.appendingPathComponent(UUID().uuidString, isDirectory: true)
  private let limits: IntakeLimits
  private let textOnly: Bool

  // The items of a drag come on threads of their own.
  private let lock = NSLock()
  private var files = 0
  private var bytes = 0
  private var stopped: Failure?
  private var copied: [Int: String] = [:]
  private var missing: [[String: Any]] = []

  /// The system's loading of the dragged items. On the main thread.
  var loads: [Progress] = []

  /// With `textOnly`, a file that is not text leaves an empty one with its name: the engine counts
  /// the files of a folder and reads no response from this one, whole or empty.
  init(limits: IntakeLimits, textOnly: Bool = false) {
    self.limits = limits
    self.textOnly = textOnly
  }

  /// In the order they were given, whichever was copied first.
  var paths: [String] { lock.withLock { copied.sorted { $0.key < $1.key }.map(\.value) } }
  var unread: [[String: Any]] { lock.withLock { missing } }
  var failure: Failure? { lock.withLock { stopped } }

  /// Nobody wants them. On the main thread.
  func cancel() {
    stop(Failure(code: "cancelled", message: "cancelled"))
    loads.forEach { $0.cancel() }
  }

  /// Copies the file or folder at `source`, which another app gave as its `number`th.
  func take(_ source: URL, _ number: Int) {
    let opened = source.startAccessingSecurityScopedResource()
    defer { if opened { source.stopAccessingSecurityScopedResource() } }
    let place = folder.appendingPathComponent(String(number), isDirectory: true)
    // A file in the cloud is fetched for a coordinated read.
    var refused: NSError?
    NSFileCoordinator().coordinate(readingItemAt: source, options: [], error: &refused) { url in
      do {
        let name = Self.safeName(source.lastPathComponent)
        try FileManager.default.createDirectory(at: place, withIntermediateDirectories: true)
        let copy = place.appendingPathComponent(name)
        if try copyItem(url, to: copy, depth: 0) {
          lock.withLock { copied[number] = copy.path }
        } else {
          missed(name, nil)
        }
      } catch let failure as Failure {
        stop(failure)
      } catch {
        missed(source.lastPathComponent, error)
      }
    }
    if let refused { missed(source.lastPathComponent, refused) }
  }

  func missed(_ name: String, _ error: Error?) {
    let why = error?.localizedDescription ?? "not a file"
    lock.withLock { missing.append(["name": Self.safeName(name), "why": why]) }
  }

  /// After the last item. A copy that was stopped leaves nothing behind.
  func finish() {
    if failure != nil { try? FileManager.default.removeItem(at: folder) }
  }

  /// False when there is nothing there to copy: a link, a pipe.
  private func copyItem(_ source: URL, to target: URL, depth: Int) throws -> Bool {
    let kind = try source.resourceValues(forKeys: [
      .isSymbolicLinkKey, .isDirectoryKey, .isRegularFileKey,
    ])
    if kind.isSymbolicLink == true { return false }
    if kind.isDirectory == true {
      try FileManager.default.createDirectory(at: target, withIntermediateDirectories: true)
      if depth < limits.depth { try copyContents(of: source, to: target, depth: depth + 1) }
      return true
    }
    if kind.isRegularFile != true { return false }
    try copyFile(source, to: target)
    return true
  }

  private func copyContents(of source: URL, to target: URL, depth: Int) throws {
    let entries = try FileManager.default.contentsOfDirectory(
      at: source, includingPropertiesForKeys: nil, options: [.skipsHiddenFiles])
    var names = Set<String>()
    for entry in entries.sorted(by: { $0.path < $1.path }) {
      if let failure { throw failure }
      let name = Self.freeName(Self.safeName(entry.lastPathComponent), &names)
      do {
        _ = try copyItem(entry, to: target.appendingPathComponent(name), depth: depth)
      } catch let failure as Failure {
        throw failure
      } catch {
        missed(name, error)
      }
    }
  }

  private func copyFile(_ source: URL, to target: URL) throws {
    try count(files: 1)
    let input = try FileHandle(forReadingFrom: source)
    defer { try? input.close() }
    var chunk = try input.read(upToCount: Self.headSize) ?? Data()
    FileManager.default.createFile(atPath: target.path, contents: nil)
    if textOnly && !Self.looksLikeText(chunk) { return }
    let output = try FileHandle(forWritingTo: target)
    defer { try? output.close() }
    do {
      while !chunk.isEmpty {
        try count(bytes: chunk.count)
        try output.write(contentsOf: chunk)
        chunk = try autoreleasepool { try input.read(upToCount: 1 << 20) } ?? Data()
      }
    } catch {
      // Half a file reads like a whole one that is broken.
      try? FileManager.default.removeItem(at: target)
      throw error
    }
  }

  private func count(files: Int = 0, bytes: Int = 0) throws {
    try lock.withLock {
      if let stopped { throw stopped }
      self.files += files
      self.bytes += bytes
      if self.files > limits.files || self.bytes > limits.bytes {
        throw Failure(code: "too_much", message: "too many or too large files")
      }
    }
  }

  private func stop(_ failure: Failure) {
    lock.withLock { stopped = stopped ?? failure }
  }

  // MARK: Rules

  /// What the engine reads of a file to tell what it is.
  static let headSize = 8 * 1024

  /// Whether a file that begins with `head` can be a response file: they are all UTF-8 text. The head
  /// may end inside a character.
  static func looksLikeText(_ head: Data) -> Bool {
    (0...3).contains { String(data: head.dropLast($0), encoding: .utf8) != nil }
  }

  /// `given` as the name of a file here: one part of a path, visible, with nothing in it that is not
  /// drawn, and short enough for the disk. The end of the name is kept, because it often says what
  /// the file is.
  static func safeName(_ given: String) -> String {
    let unsafe = CharacterSet.controlCharacters.union(.illegalCharacters)
      .union(.newlines).union(CharacterSet(charactersIn: "/\\:"))
    let end = given.unicodeScalars.suffix(200)
    var name = String(String.UnicodeScalarView(end.map { unsafe.contains($0) ? "_" : $0 }))
    name = String(name.drop { $0 == "." || $0 == " " })
    while name.utf8.count > 200 { name.removeFirst() }
    return name.isEmpty ? "file" : name
  }

  /// `name`, or with a number before it when `names` has it: two names can become the same one, and
  /// a disk may not tell large letters from small ones.
  static func freeName(_ name: String, _ names: inout Set<String>) -> String {
    var free = name
    var number = 2
    while !names.insert(free.lowercased()).inserted {
      free = "\(number)-\(name)"
      number += 1
    }
    return free
  }
}
