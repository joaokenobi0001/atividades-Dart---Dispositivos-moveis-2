import 'dart:async';

void main() {
  print('=== Chat Simulado ===\n');
  
  final controller = StreamController<String>();

  controller.stream.listen(
    (mensagem) {
      print('[CHAT] $mensagem');
    },
    onDone: () {
      print('\n Chat encerrado');
    },
  );
  
  // Simular envio de mensagens
  adicionarMensagens(controller);
}

Future<void> adicionarMensagens(StreamController<String> controller) async {
  final mensagens = [
    'João: Olá pessoal!',
    'Maria: Oi João, tudo bem?',
    'Pedro: Boa noite!',
    'João: Vamos estudar Dart?',
    'Maria: Boa ideia! Vamos sim!'
  ];
  
  for (var i = 0; i < mensagens.length; i++) {
    await Future.delayed(Duration(seconds: 1));
    controller.sink.add(mensagens[i]);
  }
  
  await Future.delayed(Duration(seconds: 1));
  await controller.close();
}