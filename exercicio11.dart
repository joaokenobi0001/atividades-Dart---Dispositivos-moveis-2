import 'dart:math';

void main() async {
  print('=== Busca de Configurações com Null Safety ===\n');
  
  final config1 = await buscarConfiguracao('tema');
  print('Configuração "tema": ${config1 ?? 'não encontrada (valor padrão)'}');
  
  final config2 = await buscarConfiguracao('idioma');
  print('Configuração "idioma": ${config2 ?? 'não encontrada (valor padrão)'}');
  
  final config3 = await buscarConfiguracao('notificacoes');
  print('Configuração "notificações": ${config3 ?? 'não encontrada (valor padrão)'}');

  if (config1 != null) {
    print('Tamanho da string: ${config1.length}'); 
  }

  print('\nCache atual: $cache');
}

Map<String, String> cache = {
  'tema': 'escuro',
};

Future<String?> buscarConfiguracao(String chave) async {
  print('Buscando configuração: $chave');

  return cache[chave] ?? await buscarDaAPI(chave);
}

Future<String?> buscarDaAPI(String chave) async {
  await Future.delayed(Duration(seconds: 1));
  
  final random = Random();
  if (random.nextBool()) {
    final valor = 'valor_$chave';
    cache[chave] = valor; 
    return valor;
  }
  
  return null;
}