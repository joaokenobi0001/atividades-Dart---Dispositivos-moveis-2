import 'dart:async';

void main() {
  print('=== Simulador de Eventos do Usuário com Debounce ===\n');
  
  final eventStream = gerarEventosUsuario();

  print('--- Sem debounce (processa todos) ---');
  eventStream.listen((evento) {
    print('Evento processado: $evento');
  });

  Future.delayed(Duration(seconds: 3), () {
    print('\n--- Com debounce (aguarda 1s de inatividade) ---');
    aplicarDebounce(eventStream, Duration(seconds: 1))
        .listen((evento) {
      print(' Evento final processado: $evento');
    });
  });
}

Stream<String> gerarEventosUsuario() async* {
  final eventos = [
    'clique_botao',
    'scroll_pagina',
    'input_texto',
    'clique_botao',
    'scroll_pagina',
    'clique_botao',
    'input_texto',
    'scroll_pagina',
  ];
  
  for (var evento in eventos) {
    await Future.delayed(Duration(milliseconds: 600));
    yield evento;
  }
}

Stream<T> aplicarDebounce<T>(Stream<T> stream, Duration duration) {
  var timer;
  var controller = StreamController<T>();
  
  stream.listen(
    (evento) {
      timer?.cancel();
      timer = Timer(duration, () {
        controller.sink.add(evento);
      });
    },
    onError: controller.addError,
    onDone: controller.close,
  );
  
  return controller.stream;
}