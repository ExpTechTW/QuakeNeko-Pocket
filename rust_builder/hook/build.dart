/// Builds the Rust bridge for iOS.
///
/// Flutter runs this for every build and puts the library into the app as
/// `qnp_bridge.framework`, the name flutter_rust_bridge opens. The iOS project
/// so needs no CocoaPods: the plugins are Swift packages, and this is the one
/// native library that is not.
///
/// Android's is built by cargokit from Gradle, and a test on the computer uses
/// none, so there is nothing to do for either.
library;

import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';

const String _crate = 'qnp_bridge';

void main(List<String> args) => build(args, (input, output) async {
  if (!input.config.buildCodeAssets) return;
  final code = input.config.code;
  if (code.targetOS != OS.iOS) return;

  final repo = input.packageRoot.resolve('../');
  final rust = repo.resolve('rust/');
  final pin = repo.resolve('mise.toml');
  final target = _target(code.targetArchitecture, code.iOS.targetSdk);
  // Only an ahead-of-time build, release or profile, has linking on. Hooks are
  // not told the build mode.
  final release = input.config.linkingEnabled;
  final targetDir = input.outputDirectoryShared.resolve('target/');
  final version = code.iOS.deploymentVersion;
  final run = _Toolchain(_pinnedRust(File.fromUri(pin)), {
    'IPHONEOS_DEPLOYMENT_TARGET': '${version.major}.${version.minor}',
  });

  await run.addTarget(target);
  await run.cargo([
    'rustc',
    '--locked',
    '--lib',
    '--manifest-path',
    rust.resolve('Cargo.toml').toFilePath(),
    '--target',
    target,
    '--target-dir',
    targetDir.toFilePath(),
    if (release) '--release',
    '--',
    // Flutter gives the library its place in the app as a new, longer name.
    '-Clink-arg=-Wl,-headerpad_max_install_names',
  ], from: repo);

  final built = targetDir.resolve(
    '$target/${release ? 'release' : 'debug'}/lib$_crate.dylib',
  );
  output.assets.code.add(
    CodeAsset(
      package: input.packageName,
      name: '$_crate.dart',
      linkMode: DynamicLoadingBundled(),
      file: built,
    ),
  );
  output.dependencies.addAll([
    pin,
    repo.resolve('.cargo/config.toml'),
    rust.resolve('Cargo.toml'),
    rust.resolve('Cargo.lock'),
    // Without what its build script wrote: that is newer than the start of this
    // build, and would have the next one start over.
    for (final source in _sources(File.fromUri(built.resolve('lib$_crate.d'))))
      if (!source.path.startsWith(targetDir.path)) source,
  ]);
});

/// What Rust calls the machine the app runs on.
String _target(Architecture architecture, IOSSdk sdk) =>
    switch ((architecture, sdk)) {
      (Architecture.arm64, IOSSdk.iPhoneOS) => 'aarch64-apple-ios',
      (Architecture.arm64, IOSSdk.iPhoneSimulator) => 'aarch64-apple-ios-sim',
      (Architecture.x64, IOSSdk.iPhoneSimulator) => 'x86_64-apple-ios',
      _ => throw UnsupportedError('no Rust target for $architecture on $sdk'),
    };

/// The compiler `mise.toml` pins. rustup's `stable` is another one.
String _pinnedRust(File mise) {
  final pin = RegExp(
    r'^rust\s*=.*?"(\d+\.\d+\.\d+)"',
    multiLine: true,
  ).firstMatch(mise.readAsStringSync());
  return pin?.group(1) ??
      (throw FormatException('${mise.path} pins no Rust release'));
}

/// The crate's own files, from the list Cargo writes beside the library, so
/// that a change to one builds it again. The path of a file may hold a space,
/// which the list escapes.
Iterable<Uri> _sources(File list) => list
    .readAsLinesSync()
    .map((line) => line.substring(line.indexOf(': ') + 2))
    .expand((files) => files.split(RegExp(r'(?<!\\) ')))
    .where((path) => path.isNotEmpty)
    .map((path) => Uri.file(path.replaceAll(r'\ ', ' ')));

/// The pinned compiler, through rustup.
final class _Toolchain {
  _Toolchain(this._version, Map<String, String> environment)
    : _environment = {
        ...environment,
        // Xcode puts its own compiler in front, which has no SDK for this
        // computer: the build scripts of the crates would not link.
        'PATH': [
          for (final directory in Platform.environment['PATH']!.split(':'))
            if (!directory.contains('Contents/Developer/')) directory,
        ].join(':'),
      };

  final String _version;
  final Map<String, String> _environment;

  /// Xcode started from the Dock does not have it in its path.
  static final String _rustup = () {
    final home =
        Platform.environment['CARGO_HOME'] ??
        '${Platform.environment['HOME']}/.cargo';
    final installed = '$home/bin/rustup';
    return File(installed).existsSync() ? installed : 'rustup';
  }();

  /// Installs what the pin in `mise.toml` does not list: the simulator of an
  /// Intel Mac.
  Future<void> addTarget(String target) async {
    final installed = await Process.run(_rustup, [
      'target',
      'list',
      '--installed',
      '--toolchain',
      _version,
    ], environment: _environment);
    if ('${installed.stdout}'.split('\n').contains(target)) return;
    await _run(['target', 'add', '--toolchain', _version, target]);
  }

  /// From the root of the repo, whose `.cargo/config.toml` then holds.
  Future<void> cargo(List<String> arguments, {required Uri from}) =>
      _run(['run', _version, 'cargo', ...arguments], from: from);

  Future<void> _run(List<String> arguments, {Uri? from}) async {
    stdout.writeln('rustup ${arguments.join(' ')}');
    final process = await Process.start(
      _rustup,
      arguments,
      workingDirectory: from?.toFilePath(),
      environment: _environment,
      mode: ProcessStartMode.inheritStdio,
    );
    final code = await process.exitCode;
    if (code != 0) {
      throw ProcessException(_rustup, arguments, 'it failed', code);
    }
  }
}
