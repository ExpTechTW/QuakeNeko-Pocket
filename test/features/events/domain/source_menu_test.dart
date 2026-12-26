import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/session/config_state.dart';
import 'package:quakeneko_pocket/features/events/domain/source_menu.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';

DataSourceConfig _config(String id, [Map<String, Object?> over = const {}]) =>
    DataSourceConfig.fromJson({
      'id': id,
      'name': 'Source $id',
      'protocol': 'seedlink',
      'enabled': true,
      'endpoint': 'example.org:18000',
      ...over,
    });

SourceStatusView _link(String id, [Map<String, Object?> over = const {}]) =>
    SourceStatusView.fromJson({
      'id': id,
      'name': 'Link $id',
      'protocol': 'seedlink',
      'endpoint': 'example.org:18000',
      'phase': 'connected',
      'detail': '',
      'channels': 0,
      ...over,
    });

List<SourceMenuRow> _rows(
  List<DataSourceConfig> sources,
  List<SourceStatusView> links,
) => sourceMenuRows(sourceRowsOf(sources, links));

void main() {
  final AppLocalizations l10n = AppLocalizationsEn();

  test('lists what is enabled, and what still runs without being', () {
    final rows = _rows(
      [
        _config('a'),
        _config('off', {'enabled': false}),
        _config('stale', {'enabled': false}),
      ],
      [
        _link('stale'),
        _link('gone', {'phase': 'disconnected'}),
      ],
    );
    expect(
      [for (final row in rows) (row.id, row.name, row.configured, row.active)],
      [('a', 'Source a', true, false), ('stale', 'Link stale', false, true)],
    );
  });

  test('a SeedLink source that only polls its web service is an FDSN one', () {
    SourceProtocol of(Map<String, Object?> over) =>
        _rows([_config('a', over)], const []).single.protocol;
    const paired = {'fdsn': 'https://example.org', 'use_fdsn': true};
    expect(of({...paired, 'use_seedlink': false}), SourceProtocol.fdsn);
    expect(of({...paired, 'use_seedlink': true}), SourceProtocol.seedlink);
    expect(
      of({'fdsn': ' ', 'use_fdsn': true, 'use_seedlink': false}),
      SourceProtocol.seedlink,
    );
  });

  test('says what a link delivers, else how it stands', () {
    String of(Map<String, Object?> link) =>
        sourceRowStatus(l10n, _rows([_config('a')], [_link('a', link)]).single);
    expect(
      of({
        'channels': 4,
        'streams': [
          'TW.NACB..BHZ',
          'TW.NACB..BHN',
          'TW.SSLB..BHZ',
          'IU.TATO.00.BHZ',
        ],
      }),
      l10n.sourcesSubscribedSummary(stations: 3, channels: 4),
    );
    expect(of({'channels': 4}), l10n.sourcesChannelCount(n: 4));
    expect(of({}), l10n.sourceConnected);
    expect(of({'phase': 'reconnecting'}), l10n.sourceReconnecting);
    expect(of({'phase': 'error'}), l10n.monitorStateError);
    expect(of({'phase': 'disconnected'}), l10n.sourceDisconnected);
  });

  test('the detail goes once data comes', () {
    String of(Map<String, Object?> link) =>
        _rows([_config('a')], [_link('a', link)]).single.detail;
    expect(of({'phase': 'error', 'detail': ' refused '}), 'refused');
    expect(of({'channels': 2, 'detail': 'refused'}), '');
    expect(of({'phase': 'disconnected', 'detail': 'bye'}), '');
  });

  test('a failure is told with its reason', () {
    expect(
      linkPhaseText(l10n, LinkPhase.error, detail: 'refused'),
      l10n.sourceError(detail: 'refused'),
    );
    expect(linkPhaseText(l10n, LinkPhase.error), l10n.sourceError(detail: '—'));
  });
}
