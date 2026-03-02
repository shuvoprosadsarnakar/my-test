import 'package:flutter/material.dart';
import 'package:tsl_flutter_template/presentation/theme/base/theme_extension.dart';
import 'package:tsl_flutter_template/presentation/theme/text/app_text.dart';

class SuccessSnackBar extends SnackBar {
  SuccessSnackBar({
    super.key,
    required BuildContext context,
    required String message,
    Duration? duration,
  }) : super(
         backgroundColor: context.colors.success,
         content: AppText.titleLarge(
           message,
           style: const TextStyle(
             color: Colors.white,
             fontWeight: FontWeight.bold,
           ),
         ),
         duration: duration ?? const Duration(seconds: 3),
       );
}
