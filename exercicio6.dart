void main() {
  print('Iniciando contador...');
  
  final stream = contadorStream();
  
  stream.listen(
    (numero) {
      print('Número recebido: $numero');
    },
    onDone: () {
      print('✅ Contador finalizado!');
    },
    onError: (erro) {
      print('Erro: $erro');
    },
  );
}

Stream<int> contadorStream() async* {
  for (int i = 1; i <= 10; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}