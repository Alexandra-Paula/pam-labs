import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MeetupCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const MeetupCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        height: 150,
        decoration: BoxDecoration(
          color: const Color(0xFFEFE0FF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              right: 8,
              top: 25,
              child: SvgPicture.asset(
                'images/Ellipse 75.svg',
                width: 105,
                height: 105,
              ),
            ),

            Positioned(
              right: 25,
              top: 45,
              child: SvgPicture.asset(
                'images/Ellipse 76.svg',
                width: 70,
                height: 70,
              ),
            ),

            Positioned(
              left: 20,
              top: 45,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3D5CFF),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              right: 32,
              top: 62,
              child: SizedBox(
                width: 60,
                height: 30,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: SvgPicture.asset(
                        'images/Group 136.svg',
                        width: 28,
                        height: 28,
                      ),
                    ),

                    Positioned(
                      left: 16,
                      top: 0,
                      child: SvgPicture.asset(
                        'images/Avatar 03.svg',
                        width: 28,
                        height: 28,
                      ),
                    ),

                    Positioned(
                      left: 32,
                      top: 0,
                      child: SvgPicture.asset(
                        'images/Group 137.svg',
                        width: 28,
                        height: 28,
                      ),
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