import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:app_swordsandbooks/core/theme.dart';
import 'package:app_swordsandbooks/features/auth/services/auth_service.dart';
import 'package:app_swordsandbooks/features/auth/screens/login_screen.dart';
import 'package:app_swordsandbooks/features/auth/services/carrinho_service.dart';
import '../screens/carrinho_screen.dart'; 
import '../screens/sobre_screen.dart';
import 'perfil_screen.dart';
import '../screens/details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final authService = AuthService();
  final carrinhoService = CarrinhoService();
  final CollectionReference livrosRef = FirebaseFirestore.instance.collection('livros');
  
  final _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    carrinhoService.addListener(_atualizarTela);
  }

  @override
  void dispose() {
    carrinhoService.removeListener(_atualizarTela);
    _searchController.dispose();
    super.dispose();
  }

  void _atualizarTela() {
    if (mounted) setState(() {});
  }

  Widget _buildBrandLogo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: MedievalTheme.goldAccent.withOpacity(0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: MedievalTheme.goldAccent.withOpacity(0.1),
            blurRadius: 8,
            spreadRadius: 1,
          )
        ],
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 8),
          Text(
            'SWORDS AND BOOKS',
            style: TextStyle(
              color: MedievalTheme.goldAccent,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              letterSpacing: 2.0,
              fontFamily: 'Cinzel', 
            ),
          ),
          SizedBox(width: 8),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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

          // 2. Conteúdo Rolável
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: Colors.transparent,
                  floating: true,
                  elevation: 0,
                  centerTitle: true, 
                  title: _buildBrandLogo(),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.white),
                      onPressed: () async {
                        await authService.signOut();
                        if (context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          );
                        }
                      },
                    ),
                  ],
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildGlassCard(
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Bem-vindo, Nobre Guerreiro!',
                                style: TextStyle(color: MedievalTheme.goldAccent, fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Equipe-se com os mais antigos grimórios de feitiçaria, táticas de batalha e crônicas do reino.',
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                            child: TextField(
                              controller: _searchController,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                hintText: 'Buscar livro pelo nome...',
                                hintStyle: const TextStyle(color: Colors.white60),
                                prefixIcon: const Icon(Icons.search, color: MedievalTheme.goldAccent),
                                suffixIcon: _searchQuery.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear, color: Colors.white60),
                                        onPressed: () {
                                          _searchController.clear();
                                          setState(() => _searchQuery = "");
                                        },
                                      )
                                    : null,
                                filled: true,
                                fillColor: Colors.black.withOpacity(0.3),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(color: MedievalTheme.goldAccent.withOpacity(0.4)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(color: MedievalTheme.goldAccent, width: 1.5),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  _searchQuery = value.trim().toLowerCase();
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildNavIcon(Icons.menu_book, 'Sobre Nós', () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const SobreScreen()),
                              );
                            }),
                            _buildNavIcon(
                              Icons.shopping_cart, 
                              carrinhoService.itens.isEmpty 
                                  ? 'Carrinho' 
                                  : 'Carrinho (${carrinhoService.itens.length})', 
                              () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const CarrinhoScreen()),
                                );
                              }
                            ),
                            _buildNavIcon(Icons.person, 'Perfil', () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const PerfilScreen()),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 28),

                        const Text(
                          'Livros Disponíveis',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: MedievalTheme.goldAccent,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                StreamBuilder<QuerySnapshot>(
                  stream: livrosRef.snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return const SliverToBoxAdapter(
                        child: Center(child: Text('Erro ao carregar acervo.', style: TextStyle(color: Colors.red))),
                      );
                    }

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SliverToBoxAdapter(
                        child: Center(child: CircularProgressIndicator(color: MedievalTheme.goldAccent)),
                      );
                    }

                    final docs = snapshot.data?.docs ?? [];

                    final dados = docs.where((doc) {
                      final livroData = doc.data() as Map<String, dynamic>;
                      final titulo = (livroData['titulo'] ?? '').toString().toLowerCase();
                      return titulo.contains(_searchQuery);
                    }).toList();

                    if (dados.isEmpty) {
                      return const SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.all(24.0),
                            child: Text(
                              'Nenhum livro encontrado com esse nome.',
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      );
                    }

                    return SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            var livro = dados[index].data() as Map<String, dynamic>;
                            
                            String titulo = livro['titulo'] ?? 'Grimório Sem Nome';
                            String autor = livro['autor'] ?? 'Autor Desconhecido';
                            String imagemUrl = livro['imagemUrl'] ?? '';
                            
                            double preco = (livro['preco'] as num).toDouble();
                            String precoFormatado = 'R\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}';

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => DetalhesLivroScreen(livro: livro),
                                    ),
                                  );
                                },
                                child: _buildGlassCard(
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 60,
                                        height: 85,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                            color: MedievalTheme.goldAccent.withOpacity(0.4),
                                            width: 1.5,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(6),
                                          child: imagemUrl.isNotEmpty
                                              ? Image.network(
                                                  imagemUrl,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.auto_stories, size: 35, color: MedievalTheme.goldAccent),
                                                  loadingBuilder: (context, child, loadingProgress) {
                                                    if (loadingProgress == null) return child;
                                                    return const Center(child: CircularProgressIndicator(strokeWidth: 2, color: MedievalTheme.goldAccent));
                                                  },
                                                )
                                              : const Icon(Icons.auto_stories, size: 35, color: MedievalTheme.goldAccent),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              titulo, 
                                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)
                                            ),
                                            Text('Por: $autor', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                                            const SizedBox(height: 4),
                                            Text(precoFormatado, style: const TextStyle(color: MedievalTheme.goldAccent, fontWeight: FontWeight.bold)),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
                                        onPressed: () {
                                          carrinhoService.adicionar(livro);
                                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              backgroundColor: Colors.black.withOpacity(0.85),
                                              duration: const Duration(seconds: 2),
                                              content: Text(
                                                '$titulo guardado no seu carrinho!',
                                                style: const TextStyle(color: MedievalTheme.goldAccent, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          childCount: dados.length,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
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

  Widget _buildNavIcon(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.12)),
                ),
                child: Icon(icon, color: MedievalTheme.goldAccent, size: 28),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label, 
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)
          ),
        ],
      ),
    );
  }
}