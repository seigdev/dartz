import 'dart:async';

// StreamController<String> _controller = StreamController<String>();
// to listen to stream multiple times.

StreamController<String> _controller = StreamController<String>.broadcast();

Stream<String> get _stream => _controller.stream;

void main() {
  _stream.listen((data) {
    print(data);
  });

  _stream.listen((data) {
    print(data.replaceAll('a', 'b'));
  });

  addData();
}

void addData() {
  _controller.sink.add("somedata"); // send data to a stream.
}
