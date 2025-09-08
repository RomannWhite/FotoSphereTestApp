import 'package:flutter/cupertino.dart';

class ScaleWidget extends StatefulWidget {
  Widget content;
  ScaleWidget(this.content);
  @override
  State<ScaleWidget> createState() => _ScaleWidgetState();
}

class _ScaleWidgetState extends State<ScaleWidget> with SingleTickerProviderStateMixin {
  late AnimationController _animation;
  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      lowerBound: 1,
      upperBound: 10.0,
      value: 1.0,
    );
  }
  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleUpdate: (details) {
        _animation.value = details.scale;
      },
      onScaleEnd: (details) {
        _animation.animateTo(
          1,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
        ); // = details.scale;
      },
      child: ScaleTransition(
        scale: _animation,
        //scale: _animation,
        child: widget.content,
      ),
    );
  }
}
