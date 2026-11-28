import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/course_style.dart';
import 'network_picture.dart';

class CourseBanner extends StatelessWidget {
  final String imageUrl;
  final String label;
  final int videoCount;
  final int classCount;

  const CourseBanner({
    super.key,
    required this.imageUrl,
    required this.label,
    required this.videoCount,
    required this.classCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 207,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A132C4A),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            NetworkPicture(imageUrl, fit: BoxFit.cover),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.45),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.25),
                  ],
                  stops: const [0, 0.5, 1],
                ),
              ),
            ),
            Positioned(
              top: 14,
              left: 0,
              right: 0,
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: CourseStyle.text(20, FontWeight.w700, Colors.white),
              ),
            ),
            Center(
              child: SvgPicture.asset(
                'images/play_white.svg',
                width: 80,
                height: 80,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 7,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _Badge(
                      icon: Icons.video_library_outlined,
                      text: '$videoCount Videos'),
                  const SizedBox(width: 4),
                  _Badge(
                      icon: Icons.groups_outlined, text: '$classCount Class'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Badge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 27,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF5B34E5)),
          const SizedBox(width: 6),
          Text(text,
              style:
              CourseStyle.text(12, FontWeight.w500, CourseStyle.textDark)),
        ],
      ),
    );
  }
}