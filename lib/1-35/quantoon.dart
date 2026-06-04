import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  Widget buildBox(Map data) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F38), // Dark blue background for card
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Circular Icon Container
          Container(
            width: 75,
            height: 75,
            decoration: const BoxDecoration(
              color: Color(0xFF262D4A), // Slightly lighter circle
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: (data["imageUrl"] != null && data["imageUrl"].isNotEmpty)
                ? Image.asset(
                    data["imageUrl"],
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                  )
                : Text(data["icon"], style: const TextStyle(fontSize: 32)),
          ),
          const SizedBox(height: 16),
          // Title Text
          Text(
            data["title"],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily:
                  'Cairo', // Usually preferred for Arabic, falls back natively
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  final List data = [
    {
      "title": "القرآن الكريم",
      "subTitle": "مكتوب",
      "url": "/quran",
      "icon": "📖",
      "imageUrl": "images/listImg/quran.png",
    },
    {
      "title": "تحميل القرآن",
      "subTitle": "صوتي",
      "url": "/quran/download",
      "icon": "⬇️",
      "imageUrl": "images/listImg/downloadquran.png",
    },
    {
      "title": "مرئيات",
      "subTitle": "مقاطع دينيه",
      "url": "/videos",
      "icon": "🎥",
      "imageUrl": "images/listImg/video.png",
    },
    {
      "title": "الطفل المسلم",
      "subTitle": "كلكم راعٍ",
      "url": "/boymuslim",
      "icon": "👶",
      "imageUrl": "images/listImg/boy.png",
    },
    {
      "title": "صوتيات",
      "subTitle": "أستمع",
      "url": "/audio",
      "icon": "🎧",
      "imageUrl": "images/listImg/headphones.png",
    },
    {
      "title": "الأذكار",
      "subTitle": "أذكر الله",
      "url": "/adkar",
      "icon": "🌙",
      "imageUrl": "images/listImg/zaker.png",
    },
    {
      "title": "مواقيت الصلاة",
      "subTitle": "🕋",
      "url": "/prayer-times",
      "icon": "🌟",
      "imageUrl": "images/listImg/mosque.png",
    },
    {
      "title": "القِبلة",
      "subTitle": "🕋",
      "url": "/qibla-dir",
      "icon": "🕋",
      "imageUrl": "images/listImg/qabaImg.png",
    },
    {
      "title": "خطب",
      "subTitle": "🕌",
      "url": "/hotba",
      "icon": "📢",
      "imageUrl": "images/listImg/hotba.png",
    },
    {
      "title": "المصاحف",
      "subTitle": "📖",
      "url": "/moshaf",
      "icon": "📚",
      "imageUrl": "images/listImg/koran.png",
    },
    {
      "title": "القرآن صوتي",
      "subTitle": "أستمع للقران",
      "url": "/quran/audio",
      "icon": "🔊",
      "imageUrl": "images/listImg/audio-quran.png",
    },
    {
      "title": "الأحاديث",
      "subTitle": "ﷺ",
      "url": "/hadith",
      "icon": "📜",
      "imageUrl": "",
    },
    {
      "title": "أسماء الله الحسنى",
      "subTitle": "🕋",
      "url": "/namesofallah",
      "icon": "🌟",
      "imageUrl": "images/listImg/allah.png",
    },
    {
      "title": "السبحة",
      "subTitle": "وَاذْكُرُوا اللَّهَ كَثِيرًا",
      "url": "/rosary",
      "icon": "🔵",
      "imageUrl": "images/listImg/beads.png",
    },
    {
      "title": "مقاطع قران قصيرة",
      "subTitle": "▶️",
      "url": "videos/short-video-quran",
      "icon": "▶️",
      "imageUrl": "images/listImg/quran_short_video.png",
    },
    {
      "title": "ابني جنتك",
      "subTitle": "🌴 قصور وتسابيح",
      "url": "/build-jannah",
      "icon": "🕌",
      "imageUrl": "images/listImg/home.png",
    },
    {
      "title": "الدعاء للمتوفى",
      "subTitle": "رحمة ودعاء",
      "url": "/deceased",
      "icon": "🕌",
      "imageUrl": "images/listImg/prayer.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF0F1223), // Deep dark premium blue
        body: SafeArea(
          child: Stack(
            children: [
              // Optionally add a faint Islamic pattern background here if available using Image.asset

              // App Content
              Column(
                children: [
                  const SizedBox(height: 20), // Spacing for top items
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount:
                                  2, // Matches the 2-column layout in image
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.85, // Slightly taller cards
                            ),
                        itemCount: data.length,
                        itemBuilder: (context, i) {
                          return buildBox(data[i]);
                        },
                      ),
                    ),
                  ),
                ],
              ),

              // Top-left floating moon icon badge as seen in the top left corner of the image
            ],
          ),
        ),
      ),
    );
  }
}
