/// Link phase of the waveform source, from a `status` notice.
library;

/// Phases the engine names, plus [unknown] for anything else.
enum ConnectionPhase {
  /// Socket is opening.
  connecting,

  /// Samples can arrive.
  connected,

  /// The link dropped and is trying again.
  reconnecting,

  /// The engine reported an error.
  error,

  /// No source is connected.
  disconnected,

  /// Not a `status` notice, or the phase string is not one of the five above.
  unknown,
}

/// [phase] plus the engine's [detail] text.
final class ConnectionState {
  /// [detail] is empty when the notice omitted it or it was not a string.
  const ConnectionState({required this.phase, required this.detail});

  /// Link phase.
  final ConnectionPhase phase;

  /// Engine detail, such as `8 streams`. Empty when there is none.
  final String detail;

  /// Reads a notice object. [notice] is the JSON object, `type` included.
  ///
  /// A missing field or a wrong JSON type does not throw. Anything other than
  /// `type: status` is [ConnectionPhase.unknown] with an empty detail.
  factory ConnectionState.fromNotice(Map<String, Object?> notice) {
    if (notice['type'] != 'status') {
      return const ConnectionState(phase: ConnectionPhase.unknown, detail: '');
    }
    final detail = notice['detail'];
    return ConnectionState(
      phase: _phase(notice['phase']),
      detail: detail is String ? detail : '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ConnectionState &&
      other.phase == phase &&
      other.detail == detail;

  @override
  int get hashCode => Object.hash(ConnectionState, phase, detail);
}

ConnectionPhase _phase(Object? raw) {
  if (raw is! String) return ConnectionPhase.unknown;
  return switch (raw) {
    'connecting' => ConnectionPhase.connecting,
    'connected' => ConnectionPhase.connected,
    'reconnecting' => ConnectionPhase.reconnecting,
    'error' => ConnectionPhase.error,
    'disconnected' => ConnectionPhase.disconnected,
    _ => ConnectionPhase.unknown,
  };
}
