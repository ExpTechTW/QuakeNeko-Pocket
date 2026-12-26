/// What the engine says went wrong, fit to be shown.
library;

import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';

/// The words of [error], without the class name in front of an engine refusal
/// and without the passwords an address in it may carry.
String engineText(Object error) =>
    maskSecrets(error is EngineCommandException ? error.message : '$error');
