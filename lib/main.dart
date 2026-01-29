import 'package:flutter/material.dart';

void main() {
  runApp(const LayoutApp());
}

class LayoutApp extends StatelessWidget {
  const LayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          centerTitle: true,
          title: const Text("This is an App Bar"),
        ),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.orange,
                    margin: const EdgeInsets.all(5),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 100,
                    color: Colors.orange,
                    margin: const EdgeInsets.all(5),
                  ),
                ),
              ],
            ),
            Container(
              height: 100,
              width: double.infinity,
              color: Colors.green,
              margin: const EdgeInsets.all(5),
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 130,
                    color: Colors.blue,
                    margin: const EdgeInsets.all(5),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 130,
                    color: Colors.orange,
                    margin: const EdgeInsets.all(5),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 130,
                    color: Colors.pink,
                    margin: const EdgeInsets.all(5),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    color: Colors.red,
                    margin: const EdgeInsets.all(5),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: FloatingActionButton.extended(
                        onPressed: () {
                          debugPrint("Clicked!");
                        },
                        backgroundColor: Colors.yellow,
                        label: const Text(
                          "Click Me!",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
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
