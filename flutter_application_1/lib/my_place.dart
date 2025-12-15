import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // ✅ cho phép cuộn
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [block1(), block2(), block3(), block4()],
        ),
      ),
    );
  }

  Widget block1() {
    var src =
        "https://media.istockphoto.com/id/1224021113/vi/anh/ng%C6%B0%E1%BB%9Di-l%C3%A1i-l%E1%BA%A1c-%C4%91%C3%A0-%E1%BA%A5n-%C4%91%E1%BB%99-v%E1%BB%9Bi-h%C3%ACnh-b%C3%B3ng-l%E1%BA%A1c-%C4%91%C3%A0-trong-c%E1%BB%93n-c%C3%A1t-v%C3%A0o-l%C3%BAc-ho%C3%A0ng-h%C3%B4n-jaisalmer-rajasthan.jpg?s=2048x2048&w=is&k=20&c=O_aszvxoSJBV5l6jI--Bn2ekqQ0TfWUzaRFNHZ6tyYE=";
    return Image.network(src, fit: BoxFit.cover, width: double.infinity);
  }

  Widget block2() {
    var title = "Oeschinen Lake Campground";
    var subtitle = "Kandersteg, Switzerland";
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(subtitle, style: TextStyle(color: Colors.grey[600])),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.star, color: Colors.red),
              SizedBox(width: 5),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(children: [buildButtonColumn(Icons.call, "CALL")]),
          Column(children: [buildButtonColumn(Icons.near_me, "ROUTE")]),
          Column(children: [buildButtonColumn(Icons.share, "SHARE")]),
        ],
      ),
    );
  }

  buildButtonColumn(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.blue)),
      ],
    );
  }

  Widget block4() {
    var content =
        "Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. A gondola ride from Kandersteg, followed by a half-hour walk through pastures and pine forest, leads you to the lake, which warms to 20 degrees Celsius in the summer. Activities enjoyed here include rowing, and riding the summer toboggan run.";
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Text(
        content,
        style: const TextStyle(fontSize: 16, height: 1.5),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
