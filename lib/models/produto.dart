class Produto {
  final String id;
  String nome;
  double preco;
  String? descricao;
  String? imagemUrl;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    this.descricao,
    this.imagemUrl,
  });
}
