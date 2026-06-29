import 'package:flutter/material.dart';

class PedidoScreen extends StatefulWidget {
  const PedidoScreen({super.key});

  @override
  State<PedidoScreen> createState() => _PedidoScreenState();
}

class _PedidoScreenState extends State<PedidoScreen> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _produtoController = TextEditingController();
  final TextEditingController _observacaoController = TextEditingController();

  int _pedidosEnviados = 0;

  void _enviarPedido() {
    final nome = _nomeController.text.trim();
    final produto = _produtoController.text.trim();

    if (nome.isEmpty || produto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha o nome e o produto antes de enviar.'),
        ),
      );
      return;
    }

    setState(() {
      _pedidosEnviados++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pedido enviado com sucesso!')),
    );

    _nomeController.clear();
    _produtoController.clear();
    _observacaoController.clear();
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _produtoController.dispose();
    _observacaoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fazer Pedido')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome do cliente',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _produtoController,
              decoration: const InputDecoration(
                labelText: 'Produto desejado',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _observacaoController,
              decoration: const InputDecoration(
                labelText: 'Observação',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _enviarPedido,
              child: const Text('Enviar Pedido'),
            ),
            const SizedBox(height: 16),
            Text(
              'Pedidos enviados: $_pedidosEnviados',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
