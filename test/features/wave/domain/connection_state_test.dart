import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';

void main() {
  test('a status notice keeps the phase and the detail', () {
    const expected = ConnectionState(
      phase: ConnectionPhase.connected,
      detail: '8 streams',
    );
    final state = ConnectionState.fromNotice(const {
      'type': 'status',
      'source': 'EarthScope',
      'phase': 'connected',
      'detail': '8 streams',
    });
    expect(state, expected);
    expect(state.hashCode, expected.hashCode);
  });

  test('each engine phase name maps', () {
    const names = {
      'connecting': ConnectionPhase.connecting,
      'connected': ConnectionPhase.connected,
      'reconnecting': ConnectionPhase.reconnecting,
      'error': ConnectionPhase.error,
      'disconnected': ConnectionPhase.disconnected,
    };
    for (final entry in names.entries) {
      expect(
        ConnectionState.fromNotice({'type': 'status', 'phase': entry.key})
            .phase,
        entry.value,
        reason: entry.key,
      );
    }
  });

  test('a missing or mistyped field does not throw', () {
    expect(
      ConnectionState.fromNotice(const {
        'type': 'status',
        'phase': 1,
        'detail': 8,
      }),
      const ConnectionState(phase: ConnectionPhase.unknown, detail: ''),
    );
    expect(
      ConnectionState.fromNotice(const {'type': 'status', 'detail': 'up'}),
      const ConnectionState(phase: ConnectionPhase.unknown, detail: 'up'),
    );
    expect(
      ConnectionState.fromNotice(const {
        'type': 'status',
        'phase': 'Connected',
        'detail': 'up',
      }),
      const ConnectionState(phase: ConnectionPhase.unknown, detail: 'up'),
    );
    expect(
      ConnectionState.fromNotice(const {
        'type': 'problem',
        'detail': 'seedlink down',
      }),
      const ConnectionState(phase: ConnectionPhase.unknown, detail: ''),
    );
    expect(
      ConnectionState.fromNotice(const {}),
      const ConnectionState(phase: ConnectionPhase.unknown, detail: ''),
    );
  });
}
