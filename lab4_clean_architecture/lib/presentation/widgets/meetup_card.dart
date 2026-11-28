import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'network_picture.dart';

class MeetupCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;

  const MeetupCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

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
              right: 20,
              top: 37,
              child: ClipOval(
                child: NetworkPicture(
                  imageUrl,
                  width: 81,
                  height: 81,
                  fit: BoxFit.cover,
                ),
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
          ],
        ),
      ),
    );
  }
}