import 'package:flutter/material.dart';

class AvatarHeader extends StatelessWidget {
  const AvatarHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 100), 
        Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade200,
                border: Border.all(color: Colors.grey.shade300, width: 2),
              ),
              child: const Icon(
                Icons.account_circle,
                size: 70,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Account Circle',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'Đã có tài khoản?',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            GestureDetector(
              onTap: (){},
              child: const Text(
                'Đăng nhập',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}