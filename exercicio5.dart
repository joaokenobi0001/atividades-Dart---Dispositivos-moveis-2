import 'dart:async';

void main() async {
  print('Buscando dados da API lenta...');
  
  try {
    final resultado = await buscarDadosLentos().timeout(
      Duration(seconds: 3),
      onTimeout: () {
        throw TimeoutException('A operação excedeu o tempo limite de 3 segundos');
      },
    );
    print('Resultado: $resultado');
  } on TimeoutException catch (e) {
    print('⚠️  Tempo limite excedido: ${e.message}');
    print('Por favor, verifique sua conexão e tente novamente.');
  } catch (e) {
    print('Erro inesperado: $e');
  }
}

Future<String> buscarDadosLentos() async {
  await Future.delayed(Duration(seconds: 5));
  return 'Dados carregados com sucesso!';
}