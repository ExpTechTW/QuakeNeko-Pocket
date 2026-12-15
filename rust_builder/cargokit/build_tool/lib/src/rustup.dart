/// This is copied from Cargokit (which is the official way to use it currently)
/// Details: https://fzyzcjy.github.io/flutter_rust_bridge/manual/integrate/builtin

import 'dart:io';

import 'package:collection/collection.dart';
import 'package:path/path.dart' as path;

import 'util.dart';

class _Toolchain {
  _Toolchain(
    this.name,
    this.targets,
  );

  final String name;
  final List<String> targets;
}

class Rustup {
  List<String>? installedTargets(String toolchain) {
    final targets = _installedTargets(toolchain);
    return targets != null ? List.unmodifiable(targets) : null;
  }

  String resolveToolchain(String toolchain) {
    final installed = _installedToolchains.firstWhereOrNull(
      (e) => _matchesRequestedToolchain(
        installedName: e.name,
        requestedToolchain: toolchain,
      ),
    );
    if (installed == null) {
      return toolchain;
    }
    // QNP patch: `rustup toolchain list` names the install `1.100.1-<host>`.
    // Returning that host-qualified name makes `rustup run` hide the pin.
    // The bare version is a real toolchain name and selects the same install.
    if (RegExp(r'^\d+\.\d+\.\d+$').hasMatch(toolchain)) {
      return toolchain;
    }
    return installed.name;
  }

  void installToolchain(String toolchain) {
    log.info("Installing Rust toolchain: $toolchain");
    runCommand("rustup", ['toolchain', 'install', toolchain]);
    _installedToolchains
        .add(_Toolchain(toolchain, _getInstalledTargets(toolchain)));
  }

  void installTarget(
    String target, {
    required String toolchain,
  }) {
    log.info("Installing Rust target: $target");
    runCommand("rustup", ['target', 'add', '--toolchain', toolchain, target]);
    _installedTargets(toolchain)?.add(target);
  }

  bool _didInstallZigBuild = false;

  void installZigBuild(String toolchain) {
    if (_didInstallZigBuild) {
      return;
    }

    log.info("Installing Zig build");
    runCommand("rustup", [
      'run',
      toolchain,
      'cargo',
      'install',
      '--locked',
      'cargo-zigbuild',
    ]);
    _didInstallZigBuild = true;
  }

  final List<_Toolchain> _installedToolchains;

  Rustup() : _installedToolchains = _getInstalledToolchains();

  bool _matchesRequestedToolchain({
    required String installedName,
    required String requestedToolchain,
  }) =>
      installedName == requestedToolchain ||
      installedName.startsWith('$requestedToolchain-');

  List<String>? _installedTargets(String toolchain) => _installedToolchains
      .firstWhereOrNull(
        (e) => _matchesRequestedToolchain(
          installedName: e.name,
          requestedToolchain: toolchain,
        ),
      )
      ?.targets;

  static List<_Toolchain> _getInstalledToolchains() {
    String extractToolchainName(String line) {
      // ignore (default) after toolchain name
      final parts = line.split(' ');
      return parts[0];
    }

    final res = runCommand("rustup", ['toolchain', 'list']);

    // QNP patch: a versioned install (`1.100.1-<host>`) is not a custom
    // toolchain. Upstream kept only stable/beta/nightly, so `1.100.1` looked
    // missing and the build went on to install `stable`.
    final nonCustom = RegExp(r'^(stable|beta|nightly|\d+\.\d+\.\d+)');
    final lines = res.stdout
        .toString()
        .split('\n')
        .where((e) => e.isNotEmpty && nonCustom.hasMatch(e))
        .map(extractToolchainName)
        .toList(growable: true);

    // QNP patch: `rustup toolchain list` can name an install whose manifest
    // is gone. Querying it aborts the build before 1.100.1 is ever selected.
    final toolchains = <_Toolchain>[];
    for (final name in lines) {
      try {
        toolchains.add(_Toolchain(name, _getInstalledTargets(name)));
      } on CommandFailedException {
        log.warning(
          'Skipping toolchain $name: rustup cannot list its targets',
        );
      }
    }
    return toolchains;
  }

  static List<String> _getInstalledTargets(String toolchain) {
    final res = runCommand("rustup", [
      'target',
      'list',
      '--toolchain',
      toolchain,
      '--installed',
    ]);
    final lines = res.stdout
        .toString()
        .split('\n')
        .where((e) => e.isNotEmpty)
        .toList(growable: true);
    return lines;
  }

  bool _didInstallRustSrcForNightly = false;

  void installRustSrcForNightly({String toolchain = 'nightly'}) {
    if (_didInstallRustSrcForNightly) {
      return;
    }
    // Useful for -Z build-std
    runCommand(
      "rustup",
      ['component', 'add', 'rust-src', '--toolchain', toolchain],
    );
    _didInstallRustSrcForNightly = true;
  }

  static String? executablePath() {
    final envPath = Platform.environment['PATH'];
    final envPathSeparator = Platform.isWindows ? ';' : ':';
    final home = Platform.isWindows
        ? Platform.environment['USERPROFILE']
        : Platform.environment['HOME'];
    final paths = [
      if (home != null) path.join(home, '.cargo', 'bin'),
      if (envPath != null) ...envPath.split(envPathSeparator),
    ];
    for (final p in paths) {
      final rustup = Platform.isWindows ? 'rustup.exe' : 'rustup';
      final rustupPath = path.join(p, rustup);
      if (File(rustupPath).existsSync()) {
        return rustupPath;
      }
    }
    return null;
  }
}
