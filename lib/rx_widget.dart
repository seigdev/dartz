import 'dart:async';

import 'package:flutter/material.dart';
import 'package:moyo_dartz/rx.dart';

// you can initiate value to a editing controller in constructor Widget({}){controller.text = ""}

class RxWidget extends StatefulWidget {
  const RxWidget({super.key});

  @override
  State<RxWidget> createState() => _RxWidgetState();
}

class _RxWidgetState extends State<RxWidget> {
  RxController controller = RxController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: StreamBuilder<int>(
            stream: getNumber(), // you can use the stream operators.
            builder: (_, snapshot) {
              return Text(snapshot.hasData ? "${snapshot.data}" : "no data");
            }),
      ),
    );
  }
}

// do not pass controller down a widget tree, use a dependency injection instead
class RxController {
  StreamController<int> controller = StreamController<int>.broadcast();

  Stream<int> get stream => controller.stream;

  Sink<int> get inStream => controller.sink;

  void dispose() {
    controller.close();
  }
}
