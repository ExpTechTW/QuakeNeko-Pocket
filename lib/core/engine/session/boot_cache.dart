/// What the first frame is drawn with, before the engine's first settings view.
///
/// A cache and never an owner: the engine's view wins whatever this held, and
/// losing it costs one frame in the default theme and density.
library;

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

part 'boot_cache.freezed.dart';

/// Where the cache lives. The app gives one over its own store, whose reads
/// are synchronous; the first frame cannot wait.
abstract interface class BootStorage {
  /// The text last written, null before any.
  String? read();

  /// Replaces it.
  void write(String text);
}

/// The cached parts of the settings.
@wireModel
abstract class BootCache with _$BootCache {
  /// [revision] is the view's these came from. [workspace] is the monitor
  /// wall's layout document, null until its window stored one.
  const factory BootCache({
    @Default(0) int revision,
    @Default(LocaleSetting.zhTw) LocaleSetting locale,
    @Default(TimezoneSetting.taipei) TimezoneSetting timezone,
    @Default(ThemeSetting.dark) ThemeSetting theme,
    @Default(Density.compact) Density density,
    JsonMap? workspace,
  }) = _BootCache;

  const BootCache._();

  /// The parts of [view], with the layout of [old] kept.
  factory BootCache.of(ConfigView view, {BootCache? old}) {
    return BootCache(
      revision: view.revision,
      locale: view.general.locale,
      timezone: view.general.timezone,
      theme: view.general.theme,
      density: view.display.density,
      workspace: old?.workspace,
    );
  }

  /// Reads the cache, null when it is missing or broken. A field that is not
  /// valid is the store's default.
  static BootCache? read(BootStorage? storage) {
    final Object? raw;
    try {
      raw = jsonDecode(storage?.read() ?? 'null');
    } catch (error) {
      Log.warning('boot cache is not readable: $error');
      return null;
    }
    if (raw is! Map) return null;
    const fallback = BootCache();
    final wire = Wire(raw);
    final general = Wire(wire['general']);
    return BootCache(
      revision: wire.integer('revision'),
      locale: general.choice('locale', LocaleSetting.values, fallback.locale),
      timezone: general.choice(
        'timezone',
        TimezoneSetting.values,
        fallback.timezone,
      ),
      theme: general.choice('theme', ThemeSetting.values, fallback.theme),
      density: Wire(wire['display'])
          .choice('density', Density.values, fallback.density),
      workspace: jsonMapOrNull(wire['workspace']),
    );
  }

  /// `general` for the first frame: the cached look over the defaults.
  GeneralSettings get general =>
      GeneralSettings(locale: locale, timezone: timezone, theme: theme);

  /// The object as stored, in the desktop's shape.
  JsonMap toJson() => {
    'revision': revision,
    'general': {
      'locale': locale.wire,
      'timezone': timezone.wire,
      'theme': theme.wire,
    },
    'display': {'density': density.wire},
    'workspace': ?workspace,
  };
}
