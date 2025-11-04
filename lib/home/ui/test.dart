import 'package:flutter/material.dart';

class Test extends StatelessWidget {
  Color co;
  Test({required this.co});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: co,
    );
  }
}
