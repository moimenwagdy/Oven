import 'package:flutter/material.dart';

class ScrollResetBranchContainer extends StatefulWidget {
  const ScrollResetBranchContainer({
    super.key,
    required this.currentIndex,
    required this.children,
  });

  final int currentIndex;
  final List<Widget> children;

  @override
  State<ScrollResetBranchContainer> createState() =>
      _ScrollResetBranchContainerState();
}

class _ScrollResetBranchContainerState
    extends State<ScrollResetBranchContainer> {
  late final List<GlobalKey> _keys = List.generate(
    widget.children.length,
    (_) => GlobalKey(),
  );

  @override
  void didUpdateWidget(covariant ScrollResetBranchContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      final leftIndex = oldWidget.currentIndex;
      // Post-frame: jumping during build can trigger setState-during-build errors.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _resetScroll(leftIndex);
      });
    }
  }

  void _resetScroll(int index) {
    final ctx = _keys[index].currentContext;
    if (ctx == null) return;

    void visit(Element element) {
      if (element is StatefulElement && element.state is ScrollableState) {
        final position = (element.state as ScrollableState).position;
        if (position.axis == Axis.vertical && position.pixels != 0) {
          position.jumpTo(0);
        }
      }
      element.visitChildren(visit);
    }

    (ctx as Element).visitChildren(visit);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (int i = 0; i < widget.children.length; i++)
          Offstage(
            offstage: i != widget.currentIndex,
            child: TickerMode(
              enabled: i == widget.currentIndex,
              child: KeyedSubtree(key: _keys[i], child: widget.children[i]),
            ),
          ),
      ],
    );
  }
}
