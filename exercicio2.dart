
import 'dart:math';

void main() async {
  print('Buscando usuário...');
  
  try {
    final usuario = await buscarUsuario();
    print('Usuário encontrado: $usuario');
  } catch (e) {
    print('Erro ao buscar usuário: $e');
  }
}

Future<String> buscarUsuario() {
  return Future.delayed(
    Duration(seconds: 2),
    () {
      final random = Random();
      if (random.nextBool()) {
        return 'Maria Silva';
      } else {
        throw Exception('Falha na conexão com o servidor');
      }
    },
  );
}