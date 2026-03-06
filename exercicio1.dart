void main() {
  print('Buscando usuário...');
  buscarUsuario().then((usuario) {
    print('Usuário encontrado: $usuario');
  });
}

Future<String> buscarUsuario() {
  return Future.delayed(
    Duration(seconds: 2),
    () => 'Maria Silva',
  );
}