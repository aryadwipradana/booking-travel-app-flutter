import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String judul;
  const PrimaryButton({super.key, required this.judul});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blueAccent,
      child: ListTile(
        title: Center(
          child: Text(
            judul,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: const Color.fromRGBO(255, 255, 255, 1),
            ),
          ),
        ),
      ),
    );
  }
}
