void main() async {
  print('Iniciando processo de login...');
  
  try {
    final token = await autenticar('joao@email.com', '123456');
    print('Token obtido: $token');
    
    final perfil = await buscarPerfil(token);
    print('Perfil carregado: ${perfil['nome']}');
    
    final pedidos = await buscarPedidos(perfil['id']);
    print('Pedidos encontrados: ${pedidos.length}');
    for (var pedido in pedidos) {
      print(' - Pedido: ${pedido['produto']} - R\$${pedido['valor']}');
    }
  } catch (e) {
    print('Erro no processo: $e');
  }
}

Future<String> autenticar(String email, String senha) async {
  await Future.delayed(Duration(seconds: 1));
  return 'token_${DateTime.now().millisecondsSinceEpoch}';
}

Future<Map<String, dynamic>> buscarPerfil(String token) async {
  await Future.delayed(Duration(seconds: 1));
  return {
    'id': 'user_123',
    'nome': 'João Pedro',
    'email': 'joao@email.com'
  };
}

Future<List<Map<String, dynamic>>> buscarPedidos(String userId) async {
  await Future.delayed(Duration(seconds: 1));
  return [
    {'produto': 'Notebook', 'valor': 4500.0},
    {'produto': 'Mouse', 'valor': 150.0},
    {'produto': 'Teclado', 'valor': 250.0},
  ];
}