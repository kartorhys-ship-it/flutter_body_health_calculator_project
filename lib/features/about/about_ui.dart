import 'package:flutter/material.dart';

import '../../app/app_theme.dart';

class AboutUI extends StatelessWidget {
  const AboutUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: CustomScrollView(
          primary: false,
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
                child: Column(
                  children: [
                    const Spacer(flex: 4),
                    const Text(
                      'Body Health Calculator',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: brandOrange,
                        fontSize: 27,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Image.asset(
                      'assets/images/calculate.png',
                      width: 112,
                      height: 112,
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'คำนวณหาค่าดัชนีมวลกาย (BMI)\n'
                      'คำนวณหาแคลอรี่ที่ร่างกายต้องการ (BMR)',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: brandOrange,
                        fontWeight: FontWeight.w500,
                        fontSize: 17,
                      ),
                    ),
                    const Spacer(flex: 3),
                    const SizedBox(height: 24),
                    Image.asset(
                      'assets/images/saulogo.png',
                      width: 57,
                      height: 57,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '© 2026 SAU. All rights reserved.\n'
                      'Created by Chadil Bumrungpong , Student ID : 6819110013',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
