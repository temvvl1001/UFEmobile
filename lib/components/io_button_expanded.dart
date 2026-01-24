import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:ufe/theme/io_color.dart';

class IOButtonExpanded extends StatefulWidget {
  final bool? initialOpen;
  final double distance;
  final List<ActionButton> children;

  IOButtonExpanded({
    this.initialOpen,
    required this.distance,
    required this.children,
  });

  @override
  State<StatefulWidget> createState() => _IOButtonExpandedState();
}

class _IOButtonExpandedState extends State<IOButtonExpanded>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  bool _open = false;
  bool _tapped = false;

  @override
  void initState() {
    super.initState();
    _tapped = false;
    _open = widget.initialOpen ?? false;
    _controller = AnimationController(
      value: _open ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      curve: Curves.fastOutSlowIn,
      reverseCurve: Curves.easeOutQuad,
      parent: _controller,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggle() {
    setState(() {
      _tapped = true;
      _open = !_open;
      if (_open) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  void close() {
    setState(() {
      _tapped = true;
      _open = false;
      if (_open) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        alignment: Alignment.topLeft,
        clipBehavior: Clip.none,
        children: [
          if (_tapped)
            _ExpandingActionBackground(
              open: _open,
              progress: _expandAnimation,
              onPressed: toggle,
            ),
          ..._buildExpandingActionButtons(),
          _buildTapToFab(),
        ],
      ),
    );
  }

  Widget _buildTapToFab() {
    return Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top,
          left: 0,
        ),
        child: ElevatedButton(
          onPressed: toggle,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(16),
            shape: CircleBorder(),
            shadowColor: Colors.transparent,
            elevation: 0,
            backgroundColor: _open ? IOColor.white : Colors.transparent,
          ),
          child: Icon(
            _open ? Icons.close : Icons.menu,
            color: IOColor.iconActive,
            size: 24,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildExpandingActionButtons() {
    final children = <Widget>[];
    final count = widget.children.length;
    final step = 90.0 / (count - 1);
    for (var i = 0, angleInDegrees = 0.0;
        i < count;
        i++, angleInDegrees += step) {
      widget.children[i].close = close;
      children.add(
        _ExpandingActionButton(
          directionInDegrees: angleInDegrees,
          maxDistance: widget.distance,
          progress: _expandAnimation,
          child: widget.children[i],
        ),
      );
    }
    return children;
  }
}

class _ExpandingActionButton extends StatelessWidget {
  _ExpandingActionButton({
    required this.directionInDegrees,
    required this.maxDistance,
    required this.progress,
    required this.child,
  });

  final double directionInDegrees;
  final double maxDistance;
  final Animation<double> progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, child) {
        final offset = Offset.fromDirection(
          directionInDegrees * (math.pi / 180.0),
          progress.value * maxDistance,
        );
        return Positioned(
          left: 4.0 + offset.dx,
          top: 4.0 + offset.dy + MediaQuery.of(context).padding.top,
          child: Transform.rotate(
            angle: (1.0 - progress.value) * math.pi / 2,
            child: child,
          ),
        );
      },
      child: FadeTransition(
        opacity: progress,
        child: child,
      ),
    );
  }
}

// ignore: must_be_immutable
class ActionButton extends StatelessWidget {
  ActionButton({
    required this.color,
    required this.icon,
    required this.onPressed,
  });

  final Color color;
  final VoidCallback onPressed;
  Function close = () {};
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: CircleBorder(),
      clipBehavior: Clip.antiAlias,
      color: color,
      elevation: 4.0,
      child: IconButton(
        onPressed: () {
          close();
          onPressed();
        },
        icon: Icon(icon),
        color: IOColor.white,
      ),
    );
  }
}

class _ExpandingActionBackground extends StatelessWidget {
  _ExpandingActionBackground({
    required this.open,
    required this.progress,
    required this.onPressed,
  });
  final bool open;
  final Animation<double> progress;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: progress,
      child: IgnorePointer(
        ignoring: !open,
        child: GestureDetector(
          onTap: onPressed,
          child: Container(
            color: Colors.black.withOpacity(0.7),
          ),
        ),
      ),
    );
  }
}
