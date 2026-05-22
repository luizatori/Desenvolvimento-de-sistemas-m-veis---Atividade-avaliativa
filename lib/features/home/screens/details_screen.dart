import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:app_swordsandbooks/core/theme.dart';
import 'package:app_swordsandbooks/features/auth/services/carrinho_service.dart';

class DetalhesLivroScreen extends StatelessWidget {
  final Map<String, dynamic> livro;

  const DetalhesLivroScreen({Key? key, required this.livro}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final carrinhoService = CarrinhoService();

    final double preco = (livro['preco'] as num).toDouble();
    final String precoFormatado = 'R\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}';

    final String genero = livro['genero'] ?? 'Geral';
    final String edicao = livro['edicao'] ?? 'Edição Padrão';

    final String capaPath = livro['imagemUrl'] ?? '';
    final bool isNetworkImage = capaPath.startsWith('http');

    return Scaffold(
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
          Container(color: Colors.black.withOpacity(0.5)),

          SafeArea(
            top: false, 
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.46,
                        width: double.infinity,
                      ),
                      
                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 80.0, bottom: 20.0),
                            child: Center(
                              child: _buildBookFrame(
                                context: context,
                                capaPath: capaPath,
                                isNetworkImage: isNetworkImage,
                              ),
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        top: MediaQuery.of(context).padding.top + 12,
                        left: 16,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                            child: Container(
                              color: Colors.white.withOpacity(0.05),
                              child: IconButton(
                                icon: const Icon(Icons.arrow_back, color: MedievalTheme.goldAccent),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: _buildGlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: MedievalTheme.goldAccent.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: MedievalTheme.goldAccent.withOpacity(0.4), width: 1),
                                ),
                                child: Text(
                                  genero.toUpperCase(),
                                  style: const TextStyle(
                                    color: MedievalTheme.goldAccent,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ),
                              Text(
                                edicao,
                                style: const TextStyle(
                                  color: Colors.white60,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          Text(
                            livro['titulo'] ?? 'Grimório Sem Nome',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 6),

                          // Autor
                          Text(
                            'Por: ${livro['autor'] ?? 'Autor Desconhecido'}',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.white70,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.0),
                            child: Divider(color: Colors.white24, thickness: 1),
                          ),

                          Text(
                            precoFormatado,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: MedievalTheme.goldAccent,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Disponível para troca imediata',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white60,
                            ),
                          ),

                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.0),
                            child: Divider(color: Colors.white24, thickness: 1),
                          ),

                          const Row(
                            children: [
                              Icon(Icons.description, color: MedievalTheme.goldAccent, size: 20),
                              SizedBox(width: 8),
                              Text(
                                'Crônicas & Segredos',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: MedievalTheme.goldAccent,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            livro['sinopse'] ?? 'Este livro não possui descrição registrada em nosso acervo.',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
          border: Border(
            top: BorderSide(color: MedievalTheme.goldAccent.withOpacity(0.2), width: 1),
          ),
        ),
        child: SafeArea(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
              child: ElevatedButton(
                onPressed: () {
                  carrinhoService.adicionar(livro);
                  
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.black.withOpacity(0.9),
                      duration: const Duration(seconds: 2),
                      content: Text(
                        '${livro['titulo']} foi adicionado ao seu carrinho!',
                        style: const TextStyle(
                          color: MedievalTheme.goldAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: MedievalTheme.goldAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_shopping_cart, fontWeight: FontWeight.bold),
                    SizedBox(width: 10),
                    Text(
                      'Adicionar ao Carrinho',
                      style: TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookFrame({
    required BuildContext context,
    required String capaPath,
    required bool isNetworkImage,
  }) {
    final double alturaDisponivel = MediaQuery.of(context).size.height * 0.34;
    final double larguraLivro = alturaDisponivel * 0.68; 

    return Container(
      width: larguraLivro,
      height: alturaDisponivel,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(4),
          bottomLeft: Radius.circular(4),
          topRight: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.7), 
            blurRadius: 22,
            offset: const Offset(10, 12),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 3,
            offset: const Offset(3, 0),
          ),
        ],
        border: Border.all(
          color: MedievalTheme.goldAccent.withOpacity(0.5),
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(3),
          bottomLeft: Radius.circular(3),
          topRight: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: capaPath.isNotEmpty
                  ? Image(
                      image: isNetworkImage
                          ? NetworkImage(capaPath) as ImageProvider
                          : AssetImage(capaPath) as ImageProvider,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      color: Colors.black87,
                      child: const Center(
                        child: Icon(Icons.book, color: MedievalTheme.goldAccent, size: 48),
                      ),
                    ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withOpacity(0.75),
                      Colors.black.withOpacity(0.1),
                      Colors.transparent,
                      Colors.black.withOpacity(0.05),
                      Colors.black.withOpacity(0.4),
                    ],
                    stops: const [0.0, 0.04, 0.15, 0.94, 1.0],
                  ),
                ),
              ),
            ),
          ],
        ),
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