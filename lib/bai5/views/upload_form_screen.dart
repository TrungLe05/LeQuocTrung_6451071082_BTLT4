import 'package:btlt6/bai5/widgets/upload_form.dart';
import 'package:flutter/material.dart';

class UploadFormScreen extends StatelessWidget {
  const UploadFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bài 5: Form upload hồ sơ',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: const Icon(Icons.menu, color: Colors.white),
        centerTitle: true,
        backgroundColor: const Color(0xFF242263),
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          child: UploadForm(),
        ),
      ),
    );
  }
}
