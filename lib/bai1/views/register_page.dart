import 'package:btlt6/bai1/widgets/register_form.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Đăng ký tài khoản',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: RegisterForm()
    );
  }
}
