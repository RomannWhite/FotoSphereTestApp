import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ScaffoldWithBackButton extends StatelessWidget {
  Widget body;

  ScaffoldWithBackButton(this.body);

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Stack(children: [body, getBackButton(context)]));
  }

  Widget getBackButton(context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        5,
        5 + MediaQuery.of(context).padding.top,
        5,
        5,
      ),
      child: IconButton(
        highlightColor: Theme.of(
          context,
        ).colorScheme.primaryFixed.withValues(alpha: 0.25),
        color: Theme.of(context).colorScheme.inverseSurface,
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(Icons.arrow_back_ios_new_rounded, size: 50),
      ),
    );
  }
}
