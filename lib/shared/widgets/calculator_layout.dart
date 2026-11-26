import 'package:flutter/material.dart';

import '../../app/app_theme.dart';

class CalculatorLayout extends StatelessWidget {
  const CalculatorLayout({
    super.key,
    required this.formKey,
    required this.title,
    required this.imageAsset,
    required this.imageSize,
    required this.fields,
    required this.metric,
    required this.result,
    required this.resultCaption,
    required this.onCalculate,
    required this.onReset,
    this.errorText,
  });

  final GlobalKey<FormState> formKey;
  final String title;
  final String imageAsset;
  final double imageSize;
  final List<Widget> fields;
  final String metric;
  final double? result;
  final String resultCaption;
  final VoidCallback onCalculate;
  final VoidCallback onReset;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final value = (result ?? 0).toStringAsFixed(2);
    return SingleChildScrollView(
      primary: false,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(40, 24, 40, 20),
            child: Form(
              key: formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: Image.asset(
                      imageAsset,
                      width: imageSize,
                      height: imageSize,
                    ),
                  ),
                  const SizedBox(height: 13),
                  ...fields,
                  const SizedBox(height: 3),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: actionOrange,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 48),
                    ),
                    onPressed: onCalculate,
                    child: Text('คำนวณ $metric'),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: resetGray,
                      foregroundColor: const Color(0xFF202020),
                      minimumSize: const Size(0, 48),
                    ),
                    onPressed: onReset,
                    child: const Text('ล้างข้อมูล'),
                  ),
                  if (errorText case final error?)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        error,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  const SizedBox(height: 13),
                  Semantics(
                    liveRegion: true,
                    child: ColoredBox(
                      color: resultGreen,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 12,
                        ),
                        child: Column(
                          children: [
                            Text(
                              metric,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              value,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFFD83721),
                                fontSize: 37,
                                fontWeight: FontWeight.w600,
                                height: 1.15,
                              ),
                            ),
                            Text(
                              resultCaption,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
