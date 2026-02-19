import 'package:flutter/material.dart';

class CarouselWidget extends StatelessWidget {
  final String? img;
  final String? title;
  final String? subtitle;
  final Color? boxColor;
  final bool? thin;
  const CarouselWidget(
      {super.key,
      this.img,
      this.title,
      this.subtitle,
      this.boxColor,
      this.thin = false});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Container(
            height: 200,
            width: thin == true ? 600 : 200,
            decoration: BoxDecoration(
              color: boxColor,
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(img!
                    // height: 100,
                    // width: double.infinity,
                    // fit: BoxFit.fitHeight,
                    ),
                colorFilter: new ColorFilter.mode(
                    Colors.black.withOpacity(0.19), BlendMode.dstATop),
              ),
            ),
          ),
          Positioned(
            child: Container(
              padding: EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title ?? "",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    subtitle ?? '',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
