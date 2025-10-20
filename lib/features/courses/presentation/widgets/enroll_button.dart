import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// زر التسجيل في الكورس
class EnrollButton extends StatelessWidget {
  final bool isEnrolled;
  final bool isLoading;
  final VoidCallback onPressed;

  const EnrollButton({
    super.key,
    required this.isEnrolled,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isEnrolled || isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnrolled ? AppColors.success : AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          elevation: isEnrolled ? 0 : 2,
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isEnrolled ? Icons.check_circle : Icons.school_outlined,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isEnrolled ? 'مسجل بالفعل' : 'سجّل الآن',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
