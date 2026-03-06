import 'dart:async';

void main() {
  print('=== Broadcast Stream - Múltiplos Listeners ===\n');
  
  final controller = StreamController<int>.broadcast();
  

  controller.stream.listen(
    (numero) => print('[Listener 1] Número: $numero'),
  );
  
  int contador = 0;
  controller.stream.listen(
    (numero) {
      contador++;
      print('[Listener 2] Total de números recebidos: $contador');
    },
  );
  
  int soma = 0;
  controller.stream.listen(
    (numero) {
      soma += numero;
      print('[Listener 3] Soma atual: $soma');
    },
  );
  
  emitirNumeros(controller);
}

Future<void> emitirNumeros(StreamController<int> controller) async {
  for (int i = 1; i <= 10; i++) {
    await Future.delayed(Duration(milliseconds: 800));
    print('\n--- Emitindo: $i ---');
    controller.sink.add(i);
  }
  
  await Future.delayed(Duration(seconds: 1));
  await controller.close();
}