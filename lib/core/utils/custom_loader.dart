import 'package:flutter/material.dart';

class CustomLoader extends StatelessWidget {
  const CustomLoader({super.key});

  Widget loading() {
    return Center(child: CircularProgressIndicator(color: Colors.grey[400]));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: loading());
  }
}
