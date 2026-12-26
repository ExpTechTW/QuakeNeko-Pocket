/// Where a list was scrolled to, kept while the list is gone.
///
/// Flutter keeps a position under the storage keys above a scroll view, so
/// every scroll view under one key shares one position: a table in a kept
/// column would open scrolled as far as the column. Hence two widgets, one for
/// the list and one for what is in it.
library;

import 'package:flutter/widgets.dart';

/// Lets the scroll view in [child] come back to where it was, under [id] in its
/// page.
class QnKeepScroll extends StatelessWidget {
  /// Keeps the position of [child] under [id].
  const QnKeepScroll({required this.id, required this.child, super.key});

  /// Unlike every other in the page.
  final Object id;

  /// The scroll view. What it scrolls goes into a [QnOwnScroll] when that holds
  /// scroll views or menus.
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      KeyedSubtree(key: PageStorageKey(id), child: child);
}

/// Keeps the scroll views in [child], its menus' too, from sharing the position
/// of the [QnKeepScroll] around them.
class QnOwnScroll extends StatefulWidget {
  /// Parts [child] from the list around it. A sliver may be one.
  const QnOwnScroll({required this.child, super.key});

  /// What the list scrolls.
  final Widget child;

  @override
  State<QnOwnScroll> createState() => _QnOwnScrollState();
}

class _QnOwnScrollState extends State<QnOwnScroll> {
  final PageStorageBucket _bucket = PageStorageBucket();

  @override
  Widget build(BuildContext context) =>
      PageStorage(bucket: _bucket, child: widget.child);
}
