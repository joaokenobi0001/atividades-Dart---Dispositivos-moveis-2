void main() {
  print('=== Números originais ===');
  numerosStream().listen((n) => print(n));
  
  Future.delayed(Duration(seconds: 3), () {
    print('\n=== Números transformados (pares × 2, 5 primeiros) ===');
    numerosStream()
        .where((n) => n % 2 == 0)      
        .map((n) => n * 2)              
        .take(5)                         
        .listen((n) => print('Resultado: $n'));
  });
}

Stream<int> numerosStream() async* {
  for (int i = 1; i <= 20; i++) {
    await Future.delayed(Duration(milliseconds: 500));
    yield i;
  }
}