import 'package:flutter/material.dart';

class CustomLoadingIndicator extends StatefulWidget {
  final double size;
  final Color color;

  const CustomLoadingIndicator({
    Key? key,
    this.size = 24.0,
    this.color = Colors.blue,
  }) : super(key: key);

  @override
  State<CustomLoadingIndicator> createState() => _CustomLoadingIndicatorState();
}

class _CustomLoadingIndicatorState extends State<CustomLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _currentIconIndex = 0;

  final List<IconData> _serviceIcons = [
    Icons.handyman,
    Icons.local_shipping,
    Icons.business_center_rounded,
    Icons.medical_services_rounded,
    Icons.cleaning_services_rounded,
    Icons.desktop_mac_rounded,
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() {
            _currentIconIndex = (_currentIconIndex + 1) % _serviceIcons.length;
          });
          _controller.reset();
          _controller.forward();
        }
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      )),
      child: Icon(
        _serviceIcons[_currentIconIndex],
        size: widget.size,
        color: widget.color,
      ),
    );
  }
}
