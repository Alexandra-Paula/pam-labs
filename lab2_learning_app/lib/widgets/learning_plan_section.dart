import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../screens/course_overview_screen.dart';

class LearningPlanSection extends StatelessWidget {
  const LearningPlanSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Learning Plan',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            height: 133,
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CourseOverviewScreen(),
                      ),
                    );
                  },
                  child: _buildPlanItem(
                    svgAsset: 'images/Ellipse 19.svg',
                    title: 'Packaging Design',
                    progress: '40/48',
                  ),
                ),

                const Divider(
                  height: 1,
                  color: Color(0xFFF0F0F0),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CourseOverviewScreen(),
                      ),
                    );
                  },
                  child: _buildPlanItem(
                    svgAsset: 'images/progress.svg',
                    title: 'Product Design',
                    progress: '6/24',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanItem({
    required String svgAsset,
    required String title,
    required String progress,
  }) {
    final parts = progress.split('/');

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        //icon+title
        Row(
          children: [
            SvgPicture.asset(
              svgAsset,
              width: 18,
              height: 18,
              fit: BoxFit.contain,
            ),

            const SizedBox(width: 12),

            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),

        //progress
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: parts[0],
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                ),
              ),

              TextSpan(
                text: '/${parts[1]}',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFBDBDBD),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}