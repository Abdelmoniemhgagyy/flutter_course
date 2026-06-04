import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  Widget buildBox(Map data) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.red[400],
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      margin: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            data["title"] + data["icon"],
            style: TextStyle(color: Colors.white),
          ),

          if (data["imageUrl"] != null && data["imageUrl"].isNotEmpty)
            Image.asset(data["imageUrl"], width: 30),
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
      "imageUrl": "",
    },
    {
      "title": "مرئيات",
      "subTitle": "مقاطع دينيه",
      "url": "/videos",
      "icon": "🎥",
      "imageUrl": "",
    },
    {
      "title": "الطفل المسلم",
      "subTitle": "كلكم راعٍ",
      "url": "/boymuslim",
      "icon": "👶",
      "imageUrl": "",
    },
    {
      "title": "صوتيات",
      "subTitle": "أستمع",
      "url": "/audio",
      "icon": "🎧",
      "imageUrl": "",
    },
    {
      "title": "الأذكار",
      "subTitle": "أذكر الله",
      "url": "/adkar",
      "icon": "🌙",
      "imageUrl": "",
    },
    {
      "title": "مواقيت الصلاة",
      "subTitle": "🕋",
      "url": "/prayer-times",
      "icon": "🌟",
      "imageUrl": "",
    },
    {
      "title": "القِبلة",
      "subTitle": "🕋",
      "url": "/qibla-dir",
      "icon": "🕋",
      "imageUrl": "",
    },
    {
      "title": "خطب",
      "subTitle": "🕌",
      "url": "/hotba",
      "icon": "📢",
      "imageUrl": "",
    },
    {
      "title": "المصاحف",
      "subTitle": "📖",
      "url": "/moshaf",
      "icon": "📚",
      "imageUrl": "",
    },
    {
      "title": "القرآن صوتي",
      "subTitle": "أستمع للقران",
      "url": "/quran/audio",
      "icon": "🔊",
      "imageUrl": "",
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
      "imageUrl": "",
    },
    {
      "title": "مقاطع قران قصيرة",
      "subTitle": "▶️",
      "url": "videos/short-video-quran",
      "icon": "▶️",
      "imageUrl": "",
    },
    {
      "title": "ابني جنتك",
      "subTitle": "🌴 قصور وتسابيح",
      "url": "/build-jannah",
      "icon": "🕌",
      "imageUrl": "",
    },
    {
      "title": "الدعاء للمتوفى",
      "subTitle": "رحمة ودعاء",
      "url": "/deceased",
      "icon": "🕌",
      "imageUrl": "",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Layouts Demo")),

        body: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
          ),
          itemCount: data.length,
          itemBuilder: (context, i) {
            return buildBox(data[i]);
          },
        ),
      ),
    );
  }
}
