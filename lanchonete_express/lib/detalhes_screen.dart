import 'package:flutter/material.dart';

class DetalhesScreen extends StatefulWidget {
  final String nome;
  final String preco;
  final String descricao;

  const DetalhesScreen({
    super.key,
    required this.nome,
    required this.preco,
    required this.descricao,
  });

  @override
  State<DetalhesScreen> createState() => _DetalhesScreenState();
}

class _DetalhesScreenState extends State<DetalhesScreen> {
  bool _destaque = false;

  void _adicionarDestaque() {
    setState(() {
      _destaque = !_destaque;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.nome)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: _destaque ? Colors.orange[100] : Colors.grey[200],
                borderRadius: BorderRadius.circular(_destaque ? 24 : 8),
                border: Border.all(
                  color: _destaque ? Colors.orange : Colors.grey,
                  width: _destaque ? 3 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.nome,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.preco,
                    style: const TextStyle(fontSize: 18, color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Text(widget.descricao),
                  if (_destaque) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Produto mais pedido da semana!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _adicionarDestaque,
              child: const Text('Adicionar destaque'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}
