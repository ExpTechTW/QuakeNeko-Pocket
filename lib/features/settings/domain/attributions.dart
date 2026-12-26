/// Whose data, models and fonts are in the app, and under which terms.
///
/// The velocity models' entries are the `licence` and `citation` of the
/// engine's own list (`assets/traveltime/catalog.toml` in QuakeNeko), the
/// others those of the README beside the file, and the notice inside a font; a model added there needs an
/// entry here. Names, terms and citations are quoted, so they are the same in
/// every language.
library;

/// What an [Attribution] is for.
enum AttributionGroup {
  /// The base maps.
  maps,

  /// Velocity models and travel times.
  velocity,

  /// The automatic picker and the default depths.
  picking,

  /// The fonts of the report image.
  fonts,
}

/// One work the app uses.
final class Attribution {
  /// The work [name].
  const Attribution({
    required this.group,
    required this.name,
    required this.citation,
    this.models = const [],
    this.terms,
    this.link,
  });

  /// Where it is listed.
  final AttributionGroup group;

  /// What it is called.
  final String name;

  /// The engine's ids of the velocity models it covers.
  final List<String> models;

  /// Who made it, as they ask to be named.
  final String citation;

  /// The licence or the terms of use; null where the source states none.
  final String? terms;

  /// Where it is published.
  final String? link;
}

const String _computed =
    'The model is published in the citation. The table is computed by '
    'QuakeNeko, AGPL-3.0-only.';

const String _obspy =
    'Node values as distributed with ObsPy (LGPL-3.0). The table is computed '
    'by QuakeNeko, AGPL-3.0-only.';

const String _usgs =
    'Public domain in the United States (USGS), CC0 1.0 elsewhere. The table '
    'is computed by QuakeNeko, AGPL-3.0-only.';

const String _facts =
    'Factual values from the publications cited; the source states no licence.';

const String _jmaPage =
    'https://www.data.jma.go.jp/eqev/data/bulletin/catalog/appendix/trtime/'
    'trt_j.html';

/// Every work, in the order the About page lists them.
const List<Attribution> attributions = [
  Attribution(
    group: AttributionGroup.maps,
    name: 'OpenStreetMap',
    citation: '\u00a9 OpenStreetMap contributors',
    terms: 'Open Database License (ODbL) 1.0. The base map "streets".',
    link: 'https://www.openstreetmap.org/copyright',
  ),
  Attribution(
    group: AttributionGroup.maps,
    name: 'OpenMapTiles',
    citation: '\u00a9 OpenMapTiles',
    terms: 'The tile schema of the base map "streets".',
    link: 'https://openmaptiles.org',
  ),
  Attribution(
    group: AttributionGroup.maps,
    name: 'ExpTech',
    citation: '\u00a9 ExpTech Studio',
    terms: 'The base maps, and the map of the report image.',
    link: 'https://exptech.dev',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'IASP91',
    models: ['iasp91'],
    citation:
        'Kennett, B. L. N. & Engdahl, E. R. (1991). Traveltimes for global '
        'earthquake location and phase identification. Geophys. J. Int. 105, '
        '429-465.',
    terms: _computed,
    link: 'https://doi.org/10.1111/j.1365-246X.1991.tb06724.x',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'AK135',
    models: ['ak135'],
    citation:
        'Kennett, B. L. N., Engdahl, E. R. & Buland, R. (1995). Constraints on '
        'seismic velocities in the Earth from traveltimes. Geophys. J. Int. '
        '122, 108-124.',
    terms: _obspy,
    link: 'https://doi.org/10.1111/j.1365-246X.1995.tb03540.x',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'AK135 depth phases',
    models: ['ak135_depth_phases'],
    citation:
        'Engdahl, E. R., van der Hilst, R. & Buland, R. (1998). Global '
        'teleseismic earthquake relocation with improved travel times and '
        'procedures for depth determination. Bull. Seismol. Soc. Am. 88, '
        '722-743.',
    terms: _obspy,
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'Taiwan 1-D',
    models: ['taiwan_1d'],
    citation: 'gdms-eq (ExpTech), resource/taiwan_1d.vel',
    terms: 'AGPL-3.0-only',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'TW-PS-H14 3-D, Taiwan H14 1-D',
    models: ['tw_ps_h14', 'taiwan_h14_1d'],
    citation:
        'Huang, H.-H., Wu, Y.-M., Song, X., Chang, C.-H., Lee, S.-J., Chang, '
        'T.-M. & Hsieh, H.-H. (2014). Joint Vp and Vs tomography of Taiwan: '
        'implications for subduction-collision orogeny. Earth Planet. Sci. '
        'Lett. 392, 177-191.',
    terms:
        'As distributed by IRIS EMC (Earth Model Collaboration). The 1-D model '
        'is derived from it, AGPL-3.0-only.',
    link: 'https://doi.org/10.1016/j.epsl.2014.02.026',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'JMA2001, JMA2020A, JMA2020B, JMA2020C',
    models: ['jma2001', 'jma2020a', 'jma2020b', 'jma2020c'],
    citation:
        '出典：気象庁ホームページ（$_jmaPage）. Ueno, H., Hatakeyama, S., '
        'Aketagawa, T., Funasaki, J. & Hamada, N. (2002). Improvement of '
        'hypocenter determination procedures in the Japan Meteorological '
        'Agency. Quarterly Journal of Seismology 65, 123-134 (in Japanese).',
    terms:
        'Public Data License 1.0 of the Government of Japan '
        '(公共データ利用規約 第1.0版, PDL1.0). The tables are used processed '
        '(加工して使用): interpolated between their nodes, with station-height '
        'terms and a layered 1-D model cut from the velocity structure.',
    link: _jmaPage,
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'NEIC WUS, CUS, OGS, CIA',
    models: ['neic_wus', 'neic_cus', 'neic_ogs', 'neic_cia'],
    citation:
        'U.S. Geological Survey, National Earthquake Information Center, '
        'neic-traveltime earth models wus, cus, ogs and cia.',
    terms: _usgs,
    link: 'https://code.usgs.gov/ghsc/neic/algorithms/neic-traveltime',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'SCSN Hadley-Kanamori',
    models: ['scsn_hk'],
    citation:
        'Hadley, D. & Kanamori, H. (1977). Seismic structure of the Transverse '
        'Ranges, California. Geol. Soc. Am. Bull. 88, 1469-1478; Hutton, K., '
        'Woessner, J. & Hauksson, E. (2010). Earthquake monitoring in southern '
        'California for seventy-seven years (1932-2008). Bull. Seismol. Soc. '
        'Am. 100, 423-446.',
    terms: _facts,
    link: 'https://strike.scec.org/scecpedia/Hadley-Kanamori',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'NCS India, Delhi, Chamoli',
    models: ['ncs_india', 'ncs_delhi', 'ncs_chamoli'],
    citation:
        'National Center for Seismology, Ministry of Earth Sciences, '
        'Government of India, monthly seismological bulletin (July 2024).',
    terms: _facts,
    link:
        'https://seismo.gov.in/sites/default/files/documents/'
        'bulletin_July_2024.pdf',
  ),
  Attribution(
    group: AttributionGroup.velocity,
    name: 'Swarm default',
    models: ['swarm_default'],
    citation: 'USGS Swarm, DefaultVelocityModel.txt',
    terms: 'Public domain (U.S. Geological Survey software)',
  ),
  Attribution(
    group: AttributionGroup.picking,
    name: 'PhaseNet (ETHZ)',
    citation:
        'Zhu, W. & Beroza, G. C. (2019). PhaseNet: a deep-neural-network-based '
        'seismic arrival-time picking method. Geophys. J. Int. 216, 261-273. '
        'The "ethz" weights of SeisBench: Woollam, J. et al. (2022). '
        'SeisBench - a toolbox for machine learning in seismology. Seismol. '
        'Res. Lett. 93, 1695-1709.',
    link: 'https://github.com/seisbench/seisbench',
  ),
  Attribution(
    group: AttributionGroup.picking,
    name: 'Default depths',
    citation:
        'USGS ANSS Comprehensive Catalog (ComCat), 1973-2025. Method: '
        'Bond\u00e1r, I. & Storchak, D. (2011). Improved location procedures at '
        'the International Seismological Centre. Geophys. J. Int. 186, '
        '1220-1244.',
    terms: 'Public domain (U.S. Government work)',
    link: 'https://doi.org/10.1111/j.1365-246X.2011.05107.x',
  ),
  Attribution(
    group: AttributionGroup.fonts,
    name: 'Noto Sans CJK TC, Noto Sans TC',
    citation: '\u00a9 2014-2021 Adobe (http://www.adobe.com/)',
    terms: 'SIL Open Font License 1.1',
    link: 'https://scripts.sil.org/OFL',
  ),
  Attribution(
    group: AttributionGroup.fonts,
    name: 'M+ 2p',
    citation: 'Copyright(c) 2019 M+ FONTS PROJECT',
    terms:
        'This font is free software. Unlimited permission is granted to use, '
        'copy, and distribute it, with or without modification, either '
        'commercially or noncommercially. THIS FONT IS PROVIDED "AS IS" '
        'WITHOUT WARRANTY.',
  ),
];
