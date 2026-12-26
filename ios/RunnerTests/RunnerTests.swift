import Foundation
import Testing
import UniformTypeIdentifiers

@testable import Runner

/// What `FileIntake.swift` copies of the files another app gives.
struct FileIntakeTests {
  /// Stands for the other app's files.
  private let given: URL

  init() throws {
    given = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(at: given, withIntermediateDirectories: true)
  }

  private func write(_ path: String, _ bytes: Data) throws -> URL {
    let file = given.appendingPathComponent(path)
    try FileManager.default.createDirectory(
      at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
    try bytes.write(to: file)
    return file
  }

  private func copy(files: Int = 100, bytes: Int = 1 << 20, depth: Int = 32, textOnly: Bool = false)
    -> IntakeCopy
  {
    IntakeCopy(
      limits: IntakeLimits(files: files, bytes: bytes, depth: depth), textOnly: textOnly)
  }

  /// The paths of the files under `folder`, from there.
  private func tree(_ folder: String) -> [String] {
    (FileManager.default.enumerator(atPath: folder)?.allObjects as? [String] ?? []).sorted()
  }

  @Test func filesKeepTheirNamesAndOrder() throws {
    let first = try write("a/same.txt", Data("one".utf8))
    let second = try write("b/same.txt", Data("two".utf8))
    let copy = copy()
    copy.take(second, 1)
    copy.take(first, 0)
    copy.finish()

    #expect(copy.failure == nil)
    #expect(try copy.paths.map { try String(contentsOfFile: $0, encoding: .utf8) } == ["one", "two"])
    #expect(copy.paths.allSatisfy { $0.hasPrefix(copy.folder.path + "/") })
    #expect(copy.paths.allSatisfy { $0.hasSuffix("/same.txt") })
  }

  @Test func aFolderComesWithoutLinksAndHiddenFiles() throws {
    let secret = try write("secret.txt", Data("not yours".utf8))
    _ = try write("folder/sub/deep.txt", Data("deep".utf8))
    _ = try write("folder/.hidden", Data("hidden".utf8))
    try FileManager.default.createSymbolicLink(
      at: given.appendingPathComponent("folder/link.txt"), withDestinationURL: secret)
    let copy = copy()
    copy.take(given.appendingPathComponent("folder"), 0)

    #expect(tree(try #require(copy.paths.first)) == ["sub", "sub/deep.txt"])
  }

  @Test func aLinkIsNotAFile() throws {
    let secret = try write("secret.txt", Data("not yours".utf8))
    let link = given.appendingPathComponent("link.txt")
    try FileManager.default.createSymbolicLink(at: link, withDestinationURL: secret)
    let copy = copy()
    copy.take(link, 0)

    #expect(copy.paths.isEmpty)
    #expect(copy.unread.map { $0["name"] as? String } == ["link.txt"])
  }

  @Test func whatIsGoneIsSaidAndTheRestCome() throws {
    let file = try write("here.txt", Data("here".utf8))
    let copy = copy()
    copy.take(given.appendingPathComponent("gone.txt"), 0)
    copy.take(file, 1)
    copy.finish()

    #expect(copy.failure == nil)
    #expect(copy.paths.count == 1)
    #expect(copy.unread.map { $0["name"] as? String } == ["gone.txt"])
  }

  @Test func tooManyFilesLeaveNothing() throws {
    for number in 0..<4 { _ = try write("folder/\(number).txt", Data("x".utf8)) }
    let copy = copy(files: 3)
    copy.take(given.appendingPathComponent("folder"), 0)
    copy.finish()

    #expect(copy.failure?.code == "too_much")
    #expect(!FileManager.default.fileExists(atPath: copy.folder.path))
  }

  @Test func tooManyBytesLeaveNothing() throws {
    let first = try write("first.bin", Data(count: 600_000))
    let second = try write("second.bin", Data(count: 600_000))
    let copy = copy(bytes: 1_000_000)
    copy.take(first, 0)
    #expect(copy.failure == nil)
    copy.take(second, 1)
    copy.finish()

    #expect(copy.failure?.code == "too_much")
    #expect(!FileManager.default.fileExists(atPath: copy.folder.path))
  }

  @Test func aFileOfTheLargestSizeComesWhole() throws {
    let bytes = Data((0..<1_000_000).map { UInt8(truncatingIfNeeded: $0 &* 31) })
    let file = try write("large.bin", bytes)
    let copy = copy(bytes: bytes.count)
    copy.take(file, 0)

    #expect(copy.failure == nil)
    #expect(try Data(contentsOf: URL(fileURLWithPath: #require(copy.paths.first))) == bytes)
  }

  @Test func aFolderIsSearchedToTheDepth() throws {
    _ = try write("folder/1/2/3/deep.txt", Data("deep".utf8))
    let copy = copy(depth: 2)
    copy.take(given.appendingPathComponent("folder"), 0)

    #expect(tree(try #require(copy.paths.first)) == ["1", "1/2"])
  }

  @Test func whatIsCancelledLeavesNothing() throws {
    let file = try write("a.txt", Data("a".utf8))
    let copy = copy()
    copy.take(file, 0)
    copy.cancel()
    copy.take(file, 1)
    copy.finish()

    #expect(!FileManager.default.fileExists(atPath: copy.folder.path))
  }

  @Test func ofAPickedFolderOnlyTextIsCopied() throws {
    let text = String(repeating: "\u{6E2C}\u{7AD9}", count: 3000)
    _ = try write("folder/RESP.TW", Data(text.utf8))
    _ = try write("folder/waves.mseed", Data([0x30, 0xFF, 0xFE, 0x00] + [UInt8](repeating: 0x80, count: 9000)))
    let copy = copy(textOnly: true)
    copy.take(given.appendingPathComponent("folder"), 0)

    let folder = try #require(copy.paths.first)
    #expect(try String(contentsOfFile: folder + "/RESP.TW", encoding: .utf8) == text)
    #expect(try Data(contentsOf: URL(fileURLWithPath: folder + "/waves.mseed")).isEmpty)
  }

  @Test(arguments: [
    ("RESP.TW.STA..HHZ", "RESP.TW.STA..HHZ"),
    ("測站 1.xml", "測站 1.xml"),
    ("../../Library/x", "_.._Library_x"),
    ("..", "file"),
    ("", "file"),
    (".hidden", "hidden"),
    ("a\u{0}b\nc", "a_b_c"),
    ("txt.\u{202E}gpj.exe", "txt._gpj.exe"),
  ])
  func aNameIsOnePartOfAPath(given: String, safe: String) {
    #expect(IntakeCopy.safeName(given) == safe)
  }

  @Test func aLongNameKeepsItsEnd() {
    let name = IntakeCopy.safeName(String(repeating: "測", count: 5000) + ".mseed")
    #expect(name.utf8.count <= 200)
    #expect(name.hasSuffix("測.mseed"))
  }

  @Test func twoNamesInOneFolderStayTwo() {
    var names = Set<String>()
    #expect(IntakeCopy.freeName("a_b", &names) == "a_b")
    #expect(IntakeCopy.freeName("A_B", &names) == "2-A_B")
    #expect(IntakeCopy.freeName("a_b", &names) == "3-a_b")
  }

  // MARK: What is a file

  @Test func aFileWithoutANameIsAFile() throws {
    // What `NSItemProvider(contentsOf:)` registers: the type, and the address of the file.
    let file = try write("note.txt", Data("a".utf8))
    let item = try #require(NSItemProvider(contentsOf: file))
    #expect(item.fileType == UTType.plainText.identifier)
  }

  @Test func aNamedItemIsAFile() {
    let item = NSItemProvider()
    item.registerDataRepresentation(forTypeIdentifier: UTType.xml.identifier, visibility: .all) {
      $0(Data(), nil)
      return nil
    }
    #expect(item.fileType == nil)
    item.suggestedName = "station.xml"
    #expect(item.fileType == UTType.xml.identifier)
  }

  @Test func textAndLinksAreNotFiles() throws {
    #expect(NSItemProvider(object: "text" as NSString).fileType == nil)
    let link = NSItemProvider(object: try #require(NSURL(string: "https://example.org/a.xml")))
    link.suggestedName = "A page"
    #expect(link.fileType == nil)
  }
}
