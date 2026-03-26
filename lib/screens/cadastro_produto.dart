import 'package:flutter/material.dart';
import '../models/produto.dart';

class CadastroProdutoScreen extends StatefulWidget {
  const CadastroProdutoScreen({super.key});

  @override
  State<CadastroProdutoScreen> createState() => _CadastroProdutoScreenState();
}

class _CadastroProdutoScreenState extends State<CadastroProdutoScreen> {
  final _nomeController = TextEditingController();
  final _precoController = TextEditingController();
  final _descricaoController = TextEditingController();
  final _imagemController = TextEditingController();

  Produto? _produtoEdicao;
  bool _isInit = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInit) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args != null && args is Produto) {
        _produtoEdicao = args;
        _nomeController.text = args.nome;
        _precoController.text = args.preco.toStringAsFixed(2);
        _descricaoController.text = args.descricao ?? '';
        _imagemController.text = args.imagemUrl ?? '';
      }
      _isInit = false;
    }
  }

  void _salvarProduto() {
    final nome = _nomeController.text;
    final precoTexto = _precoController.text;

    if (nome.isEmpty || precoTexto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nome e preço são obrigatórios!')),
      );
      return;
    }

    final preco = double.tryParse(precoTexto.replaceAll(',', '.'));
    if (preco == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Preço inválido!')));
      return;
    }

    if (_produtoEdicao != null) {
      _produtoEdicao!.nome = nome;
      _produtoEdicao!.preco = preco;
      _produtoEdicao!.descricao = _descricaoController.text;
      _produtoEdicao!.imagemUrl = _imagemController.text.isNotEmpty
          ? _imagemController.text
          : null;
      Navigator.pop(context, _produtoEdicao);
    } else {
      final novoProduto = Produto(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        nome: nome,
        preco: preco,
        descricao: _descricaoController.text,
        imagemUrl: _imagemController.text.isNotEmpty
            ? _imagemController.text
            : null,
      );
      Navigator.pop(context, novoProduto);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdicao = _produtoEdicao != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdicao ? 'Editar Produto' : 'Novo Produto')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nomeController,
              decoration: const InputDecoration(labelText: 'Nome do Produto'),
            ),
            TextField(
              controller: _precoController,
              decoration: const InputDecoration(labelText: 'Preço'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            TextField(
              controller: _descricaoController,
              decoration: const InputDecoration(
                labelText: 'Descrição (Opcional)',
              ),
            ),
            TextField(
              controller: _imagemController,
              decoration: const InputDecoration(
                labelText: 'URL da Imagem (Opcional)',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _salvarProduto,
              child: const Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
