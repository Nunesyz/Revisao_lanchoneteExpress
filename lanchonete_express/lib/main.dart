import 'package:flutter/material.dart';
import 'card_produto.dart';
import 'detalhes_screen.dart';
import 'pedido_screen.dart';

void main() {
  runApp(const LanchoneteExpressApp());
}

class LanchoneteExpressApp extends StatelessWidget {
  const LanchoneteExpressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lanchonete Express',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> produtos = const [
    {
      'nome': 'X-Burguer',
      'preco': 'R\$ 18,00',
      'descricao': 'Pão, carne, queijo e molho especial',
    },
    {
      'nome': 'Batata Frita',
      'preco': 'R\$ 12,00',
      'descricao': 'Porção individual crocante',
    },
    {
      'nome': 'Suco Natural',
      'preco': 'R\$ 8,00',
      'descricao': 'Suco gelado da fruta',
    },
    {
      'nome': 'Combo Especial',
      'preco': 'R\$ 28,00',
      'descricao': 'X-Burguer, batata e suco',
    },
  ];

  void _abrirDetalhes(BuildContext context, Map<String, String> produto){
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalhesScreen(
          nome: produto['nome']!,
          preco: produto['preco']!,
          descricao: produto['descricao']!,
        ),
      ),
    );
  }

  void _abrirPedido(BuildContext context){
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PedidoScreen()),
    );
  }

  void _verPromocao(BuildContext context){
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Promoção do dia',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'Na compra de um X-Burguer, o suco sai pela metade do preço',
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Lanchonete Express')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            const Text(
              'Bem-vindo à Lanchonete Express!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...produtos.map(
              (produto) => CardProduto(
                nome: produto['nome']!,
                preco: produto['preco']!,
                descricao: produto['descricao']!,
                aoClicar: () => _abrirDetalhes(context, produto),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children:[
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _abrirPedido(context),
                    child: const Text('Fazer Pedido'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _verPromocao(context),
                    child: const Text('Ver promoção'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
