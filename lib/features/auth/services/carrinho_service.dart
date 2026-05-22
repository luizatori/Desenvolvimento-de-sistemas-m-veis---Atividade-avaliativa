import 'package:flutter/material.dart';

class CarrinhoService extends ChangeNotifier {
  static final CarrinhoService _instance = CarrinhoService._internal();
  factory CarrinhoService() => _instance;
  CarrinhoService._internal();

  final List<Map<String, dynamic>> _itens = [];

  List<Map<String, dynamic>> get itens => _itens;

  void adicionar(Map<String, dynamic> livro) {
    _itens.add(livro);
    notifyListeners();
  }

  // Remove um pergaminho do carrinho
  void remover(int index) {
    _itens.removeAt(index);
    notifyListeners();
  }

  // Limpa a sacola após a compra
  void limpar() {
    _itens.clear();
    notifyListeners();
  }

  double get precoTotal {
    return _itens.fold(0.0, (total, livro) {
      final preco = (livro['preco'] as num?)?.toDouble() ?? 0.0;
      return total + preco;
    });
  }
}