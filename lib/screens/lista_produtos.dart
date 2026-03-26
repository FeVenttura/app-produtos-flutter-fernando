import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../routes/app_routes.dart';

class ListaProdutosScreen extends StatefulWidget {
  const ListaProdutosScreen({super.key});

  @override
  State<ListaProdutosScreen> createState() => _ListaProdutosScreenState();
}

class _ListaProdutosScreenState extends State<ListaProdutosScreen> {
  List<Produto> produtos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Produtos')),
      body: produtos.isEmpty
          ? const Center(child: Text('Nenhum produto cadastrado.'))
          : ListView.builder(
              itemCount: produtos.length,
              itemBuilder: (context, index) {
                final produto = produtos[index];

                String precoFormatado =
                    'R\$ ${produto.preco.toStringAsFixed(2).replaceAll('.', ',')}';

                return ListTile(
                  leading:
                      produto.imagemUrl != null && produto.imagemUrl!.isNotEmpty
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            produto.imagemUrl!,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.image_not_supported, size: 50),
                          ),
                        )
                      : const Icon(Icons.image, size: 50),
                  title: Text(produto.nome),
                  subtitle: Text(precoFormatado),
                  onTap: () async {
                    final resultado = await Navigator.pushNamed(
                      context,
                      AppRoutes.detalhes,
                      arguments: produto,
                    );

                    if (resultado == 'deletar') {
                      setState(() {
                        produtos.removeWhere((p) => p.id == produto.id);
                      });
                    } else {
                      setState(() {});
                    }
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final novoProduto =
              await Navigator.pushNamed(context, AppRoutes.cadastro)
                  as Produto?;

          if (novoProduto != null) {
            setState(() {
              produtos.add(novoProduto);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
