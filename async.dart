Future<String> fetchData() async {
  print("Affect 1");
  String result = "1";
  Future.delayed(Duration(seconds: 5), () {
    print("In Future.delayed");
    result = "After 2 seconds";
  });

  print("Affect 3");
  result = "3";
  return result;
}

void main() {
  print("Instancier la methode");
  final myResult = fetchData();
  print(myResult);
  myResult.then((value) {
    print("After then :  $value");
  });
}
