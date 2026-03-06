// ignore_for_file: unused_local_variable

void main() async {
  print('=== Execução Sequencial ===');
  var inicio = DateTime.now();
  
  final produtos = await buscarProdutos();
  final categorias = await buscarCategorias();
  final promocoes = await buscarPromocoes();
  final destaques = await buscarDestaques();
  
  var fim = DateTime.now();
  print('Tempo sequencial: ${fim.difference(inicio).inSeconds} segundos');
  
  print('\n=== Execução Paralela ===');
  inicio = DateTime.now();
  
  final resultados = await Future.wait([
    buscarProdutos(),
    buscarCategorias(),
    buscarPromocoes(),
    buscarDestaques(),
  ]);
  
  fim = DateTime.now();
  print('Tempo paralelo: ${fim.difference(inicio).inSeconds} segundos');
  
  print('\n=== Resultados ===');
  print('Produtos: ${resultados[0].length} itens');
  print('Categorias: ${resultados[1].length} itens');
  print('Promoções: ${resultados[2].length} itens');
  print('Destaques: ${resultados[3].length} itens');
}

Future<List<String>> buscarProdutos() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Notebook', 'Smartphone', 'Tablet', 'Monitor'];
}

Future<List<String>> buscarCategorias() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Eletrônicos', 'Móveis', 'Roupas', 'Livros'];
}

Future<List<String>> buscarPromocoes() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Desconto de 20%', 'Leve 3 pague 2', 'Frete grátis'];
}

Future<List<String>> buscarDestaques() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Produto A', 'Produto B', 'Produto C'];
}