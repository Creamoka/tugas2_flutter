import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<String> gambarPajangan = [
    'assets/resources/images/h1.jpg',
    'assets/resources/images/h2.jpg',
    'assets/resources/images/h3.jpg',
  ];

  final List<String> weekly = [
    'assets/resources/images/v1.jpg',
    'assets/resources/images/v2.jpg',
    'assets/resources/images/v3.jpg',
  ];

    final List<String> daily = [
    'assets/resources/images/v1.jpg',
    'assets/resources/images/v2.jpg',
    'assets/resources/images/v3.jpg',
  ];

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(200, 200, 200, 1),
      body: ListView(
        children: [
          // Carousel
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'New Release',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
            ),
          ),
          CarouselSlider(
            options: CarouselOptions(
              height: 200,
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 0.8,
            ),
            items: gambarPajangan.map((url) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(url, fit: BoxFit.cover, width: 1000),
              );
            }).toList(),
          ),

          // Kategori
          Pajangan("Weekly", weekly),
          Pajangan("Daily", daily),
        ],
      ),
    );
  }

  Widget Pajangan(String title, List<String> gambarUrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
            ],
          ),
        ),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: gambarUrl.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    gambarUrl[index],
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
