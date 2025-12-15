import 'package:flutter/material.dart';

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return ListView(
      //thay the cho column
      scrollDirection: Axis.vertical,
      children: List.generate(20, (index) => iTem()),
    );
  }

  Widget iTem() {
    return Container(
      height: 120,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(top: 0, left: 10, right: 10, bottom: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: Colors.amber,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Lap trinh ung dung di dong"),
                  const Text("Giang vien: Nguyen Dung"),
                ],
              ),
              const Text("50 children"),
            ],
          ),
          IconButton(
            onPressed: () {
              print("Hello");
            },
            icon: const Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }
}
