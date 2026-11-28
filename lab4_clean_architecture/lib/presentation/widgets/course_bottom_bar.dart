import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/course_style.dart';

class CourseBottomBar extends StatelessWidget {
  final double bottomInset;
  final String priceLabel;
  final String enrollLabel;
  final bool enabled;

  const CourseBottomBar({
    super.key,
    required this.bottomInset,
    required this.priceLabel,
    required this.enrollLabel,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(36, 60, 36, 24 + bottomInset),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.background.withOpacity(0),
            AppColors.background,
          ],
          stops: const [0, 0.5],
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 69,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14132C4A),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Text(priceLabel,
                style: CourseStyle.text(
                    16, FontWeight.w600, CourseStyle.orange)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: enabled ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: CourseStyle.orange,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(enrollLabel,
                    style: CourseStyle.text(
                        16, FontWeight.w600, Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}