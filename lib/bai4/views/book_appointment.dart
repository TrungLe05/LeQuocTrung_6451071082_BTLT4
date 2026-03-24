import 'package:btlt6/bai4/widgets/book_appointment_body.dart';
import 'package:flutter/material.dart';

class BookAppointment extends StatelessWidget {
  const BookAppointment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ĐẶT LỊCH HẸN',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 36, 34, 99),
      ),
      body: AppointmentBody()
    );
  }
}
