import 'dart:convert';

class Produto {
  final String id;
  final String nome;
  final double preco;

  //construtor da classe que recer cada um de seus atributos
  Produto({required this.id, required this.nome, required this.preco});

  // Converte o objeto para um Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'preco': preco,
    };
  }

  // Cria um objeto a partir de un Map
  factory Produto.fromMap(Map<String, dynamic> map) {
    return Produto(
      id: map['id'] ?? '',
      nome: map['nome'] ?? '',
      preco: (map['preco'] ?? 0.0).toDouble(),
    );
  }

  // Facilita a conversão de uma lista de objetos para uma String JSON
  static String encode(List<Produto> produtos) => json.encode(
    produtos.map<Map<String, dynamic>>((p) => p.toMap()).toList(),
  );

  // Facilita a conversão de uma String JSON para uma lista de objetos
  static List<Produto> decode(String produtosJson) =>
      (json.decode(produtosJson) as List<dynamic>)
          .map<Produto>((item) => Produto.fromMap(item))
          .toList();
}
