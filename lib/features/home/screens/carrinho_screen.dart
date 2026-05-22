import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:app_swordsandbooks/core/theme.dart';
import 'package:app_swordsandbooks/features/auth/services/carrinho_service.dart';

class CarrinhoScreen extends StatefulWidget {
  const CarrinhoScreen({super.key});

  @override
  State<CarrinhoScreen> createState() => _CarrinhoScreenState();
}

class _CarrinhoScreenState extends State<CarrinhoScreen> {
  final carrinhoService = CarrinhoService();

  @override
  void initState() {
    super.initState();
    carrinhoService.addListener(_atualizarTela);
  }

  @override
  void dispose() {
    carrinhoService.removeListener(_atualizarTela);
    super.dispose();
  }

  void _atualizarTela() {
    if (mounted) setState(() {});
  }

  String _formatarPreco(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  @override
  Widget build(BuildContext context) {
    final itens = carrinhoService.itens;

    return Scaffold(
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: MedievalTheme.goldAccent),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Seu Inventário',
          style: TextStyle(
            color: MedievalTheme.goldAccent,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/background.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.55)),

          SafeArea(
            child: itens.isEmpty
                ? _buildCarrinhoVazio()
                : Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16.0),
                          itemCount: itens.length,
                          itemBuilder: (context, index) {
                            final livro = itens[index];
                            String titulo = livro['titulo'] ?? 'Grimório Sem Nome';
                            String autor = livro['autor'] ?? 'Autor Desconhecido';
                            String imagemUrl = livro['imagemUrl'] ?? '';
                            
                            // Ajuste de tipagem para ler double com segurança
                            double preco = (livro['preco'] as num?)?.toDouble() ?? 0.0;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: _buildGlassCard(
                                child: Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 70,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(color: MedievalTheme.goldAccent.withOpacity(0.3), width: 1),
                                        image: DecorationImage(
                                          image: NetworkImage(imagemUrl),
                                          fit: BoxFit.cover,
                                          onError: (exception, stackTrace) {},
                                        ),
                                      ),
                                      child: imagemUrl.isEmpty 
                                          ? const Icon(Icons.book, color: MedievalTheme.goldAccent, size: 24)
                                          : null,
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            titulo,
                                            style: const TextStyle(
                                              color: Colors.white, 
                                              fontWeight: FontWeight.bold, 
                                              fontSize: 15,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          Text(
                                            'Por: $autor', 
                                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            _formatarPreco(preco), 
                                            style: const TextStyle(color: MedievalTheme.goldAccent, fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                                      onPressed: () {
                                        carrinhoService.remover(index);
                                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            backgroundColor: Colors.black.withOpacity(0.9),
                                            duration: const Duration(seconds: 2),
                                            content: Text(
                                              'Item removido do seu carrinho.', 
                                              style: TextStyle(color: Colors.white.withOpacity(0.8)),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      _buildPainelTotal(context),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarrinhoVazio() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: _buildGlassCard(
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 16),
              Text(
                'Carrinho Vazio',
                style: TextStyle(color: MedievalTheme.goldAccent, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                'Você ainda não escolheu um livro para sua jornada!',
                style: TextStyle(color: Colors.white70, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPainelTotal(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        border: Border(top: BorderSide(color: MedievalTheme.goldAccent.withOpacity(0.3), width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Investimento Total:', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),
              Text(
                _formatarPreco(carrinhoService.precoTotal),
                style: const TextStyle(color: MedievalTheme.goldAccent, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: MedievalTheme.goldAccent,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              onPressed: () {
                carrinhoService.limpar();
                _mostrarDialogoSucesso(context);
              },
              child: const Text(
                'CONCLUIR COMPRA',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoSucesso(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900]?.withOpacity(0.95),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16), 
          side: const BorderSide(color: MedievalTheme.goldAccent, width: 1.5),
        ),
        title: const Text('Compra Concluída!', style: TextStyle(color: MedievalTheme.goldAccent, fontWeight: FontWeight.bold)),
        content: const Text(
          'FUNCIONALIDADE FUTURA!    estamos trabalhando para implementar um sistema de pagamento seguro e eficiente.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); 
              Navigator.pop(context);
            },
            child: const Text('Entendi', style: TextStyle(color: MedievalTheme.goldAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.25),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: MedievalTheme.goldAccent.withOpacity(0.3), width: 1),
          ),
          child: child,
        ),
      ),
    );
  }
}