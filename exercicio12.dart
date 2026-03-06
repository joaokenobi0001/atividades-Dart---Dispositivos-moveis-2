import 'dart:async';
import 'dart:math';

void main() async {
  print('🚀 Iniciando Dashboard Assíncrono\n');
  
  final dashboard = DashboardAssincrono();
  await dashboard.iniciar();
}

class DashboardAssincrono {
  String? _token;
  List<dynamic>? _dadosConsolidados;
  final _atualizacoesController = StreamController<String>.broadcast();
  Timer? _timerAtualizacoes;
  
  Future<void> iniciar() async {
    try {

      print(' Passo 1: Autenticando usuário...');
      _token = await _autenticar('usuario@email.com', 'senha123');
      print(' Token obtido: ${_token?.substring(0, 15)}...\n');
      
      print(' Passo 2: Buscando dados em paralelo...');
      _dadosConsolidados = await _buscarDadosMultiplasFontes();
      print(' Dados consolidados carregados!\n');
    
      print(' Passo 3: Iniciando atualizações em tempo real...');
      _iniciarAtualizacoesRealtime();

      _atualizacoesController.stream.listen(
        (atualizacao) {
          print(' Atualização: $atualizacao');
        },
        onError: (erro) {
          print(' Erro na stream: $erro');
        },
      );
      print('\n === DASHBOARD INICIADO ===');
      _exibirDashboard();

      await Future.delayed(Duration(seconds: 15));
      
    
      await _encerrar();
      
    } catch (e) {
      print(' Erro fatal no dashboard: $e');
      await _encerrar();
    }
  }
  
  Future<String> _autenticar(String email, String senha) async {
    await Future.delayed(Duration(seconds: 2));
    
    if (email.isEmpty || senha.isEmpty) {
      throw Exception('Credenciais inválidas');
    }
    
    return 'token_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(1000)}';
  }
  
  Future<List<dynamic>> _buscarDadosMultiplasFontes() async {
    try {
      final resultados = await Future.wait([
        _buscarVendas(),
        _buscarProdutos(),
        _buscarUsuariosAtivos(),
        _buscarMetricas(),
      ]).timeout(
        Duration(seconds: 5),
        onTimeout: () {
          throw TimeoutException('Tempo limite excedido na busca de dados');
        },
      );
      
      return resultados;
    } catch (e) {
      print(' Erro na busca paralela: $e');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> _buscarVendas() async {
    await Future.delayed(Duration(seconds: 2));
    return {
      'total': Random().nextInt(50000) + 10000,
      'quantidade': Random().nextInt(500) + 100,
      'ticketMedio': Random().nextInt(200) + 50,
    };
  }
  
  Future<List<String>> _buscarProdutos() async {
    await Future.delayed(Duration(seconds: 1));
    return ['Produto A', 'Produto B', 'Produto C', 'Produto D'];
  }
  
  Future<int> _buscarUsuariosAtivos() async {
    await Future.delayed(Duration(seconds: 2));
    return Random().nextInt(1000) + 500;
  }
  
  Future<Map<String, double>> _buscarMetricas() async {
    await Future.delayed(Duration(seconds: 3));
    return {
      'conversao': Random().nextDouble() * 0.3 + 0.1,
      'churn': Random().nextDouble() * 0.1,
      'crescimento': Random().nextDouble() * 0.2,
    };
  }
  
  void _iniciarAtualizacoesRealtime() {
    _timerAtualizacoes = Timer.periodic(Duration(seconds: 3), (timer) {
      try {
        final tipoAtualizacao = ['nova_venda', 'novo_usuario', 'alerta'][
            Random().nextInt(3)];
        final valor = Random().nextInt(1000);
        
        _atualizacoesController.sink.add(
          '$tipoAtualizacao: R\$$valor,00'
        );
      } catch (e) {
        _atualizacoesController.sink.addError('Falha na atualização: $e');
      }
    });
  }
  
  void _exibirDashboard() {
    if (_dadosConsolidados == null || _dadosConsolidados!.length < 4) {
      print('Dados insuficientes para exibir dashboard');
      return;
    }
    
    final vendas = _dadosConsolidados![0] as Map<String, dynamic>;
    final produtos = _dadosConsolidados![1] as List<String>;
    final usuariosAtivos = _dadosConsolidados![2] as int;
    final metricas = _dadosConsolidados![3] as Map<String, double>;
    
    print('''
┌─────────────────────────────────┐
│        DASHBOARD                │
├─────────────────────────────────┤
│ VENDAS                          │
│   Total: R\$${vendas['total']},00
│   Quantidade: ${vendas['quantidade']}
│   Ticket Médio: R\$${vendas['ticketMedio']},00
├─────────────────────────────────┤
│ PRODUTOS (${produtos.length})                   │
│   ${produtos.take(3).join(', ')}...
├─────────────────────────────────┤
│ USUÁRIOS ATIVOS: $usuariosAtivos
├─────────────────────────────────┤
│ MÉTRICAS                        │
│   Conversão: ${(metricas['conversao']! * 100).toStringAsFixed(1)}%
│   Churn: ${(metricas['churn']! * 100).toStringAsFixed(1)}%
│   Crescimento: ${(metricas['crescimento']! * 100).toStringAsFixed(1)}%
└─────────────────────────────────┘
''');
  }
  
  Future<void> _encerrar() async {
    print('\n Encerrando dashboard...');
    _timerAtualizacoes?.cancel();
    await _atualizacoesController.close();
    print(' Dashboard encerrado com sucesso!');
  }
}