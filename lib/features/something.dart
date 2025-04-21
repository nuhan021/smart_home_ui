import 'package:flutter/material.dart';

class Something extends StatelessWidget {
  const Something({super.key});

  static const routeName = '/something';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Something'),
      ),
      body: Container(
        child: Text('THis is home'),
      ),
    );
  }
}
