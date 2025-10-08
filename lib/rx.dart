// build stream to return 10 integers

// creating stream function.
// Stream<int> foo() async* {
// yield 1;
//  }

// subscribing to stream function.
// foo().listen((data){
// handle the data..
// });

void main(List<String> args) {
  timeout();
}

Stream<int> getNumber() async* {
  for (var i = 1; i < 10; i++) {
    yield i;
    await Future.delayed(const Duration(seconds: 1));
  }
}

Stream<int> getNumberError() async* {
  for (var i = 1; i < 10; i++) {
    yield i;
    await Future.delayed(const Duration(seconds: 1));
    if (i == 2) {
      throw ("2 has been displayed.");
    }
  }
}

Stream<int> getNumberTimeOut() async* {
  for (var i = 1; i < 10; i++) {
    yield i;
    await Future.delayed(const Duration(seconds: 3));
  }
}

void listen() {
  // getNumber().listen((data) {
  //   print(data);
  // });

  int sum = 0;
  getNumber().listen((data) {
    sum += data;
    print(data);
  }).onDone(() {
    print(sum);
  });
}

void awaitFor() async {
  // use await for to out all the value and then execute something.
  int sum = 0;
  await for (var number in getNumber()) {
    sum += number;
    print(number);
  }
  print(sum);
}

void isEmpty() async {
  if (await getNumber().isEmpty) {
    print("stream is empty");
  }
  print("stream isn't empty");
}

// stream operators
// - expand
// - map (data returned has to be the same return type in the stream)
// - skip
// - skipWhile
// - take (emits the first n elements)
// - where
// - distinct (emits one value of duplicates)
// - chaining

void handleError() {
  getNumberError().handleError(
    (error) {
      print(error);
    },
  ).listen(print);
}

void timeout() {
  getNumberTimeOut().timeout(const Duration(seconds: 3)).listen(print);
}
