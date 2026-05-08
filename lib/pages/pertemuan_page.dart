import 'package:flutter/material.dart';

class PertemuanPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pertemuan")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/list');
          },
          child: Text("Lihat List Pertemuan"),
        ),
      ),
    );
  }
}