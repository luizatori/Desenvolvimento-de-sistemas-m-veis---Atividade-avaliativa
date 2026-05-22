import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:app_swordsandbooks/core/theme.dart';
import 'package:app_swordsandbooks/features/auth/services/auth_service.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final usuario = authService.currentUser; 

    String emailGuerreiro = usuario?.email ?? "guerreiro@guilda.com";
    String nomeGuerreiro = emailGuerreiro.split('@')[0].toUpperCase();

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
          'Ficha do Guerreiro',
          style: TextStyle(color: MedievalTheme.goldAccent, fontWeight: FontWeight.bold, letterSpacing: 1.2),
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
          Container(color: Colors.black.withOpacity(0.6)),

          // Conteúdo
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Avatar Épico
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: MedievalTheme.goldAccent, width: 2),
                            boxShadow: [
                              BoxShadow(color: MedievalTheme.goldAccent.withOpacity(0.2), blurRadius: 15, spreadRadius: 2)
                            ],
                          ),
                        ),
                        const CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.black54,
                          child: Icon(Icons.shield, size: 50, color: MedievalTheme.goldAccent),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    nomeGuerreiro,
                    style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
            
                  const SizedBox(height: 30),

                  _buildGlassCard(
                    child: Column(
                      children: [
                        _buildProfileRow(Icons.email, 'Email', emailGuerreiro),
                        const Divider(color: Colors.white12, height: 24),
                        _buildProfileRow(Icons.workspace_premium_rounded, 'Patente', 'Mestre de Armas Nível 4'),
                        const Divider(color: Colors.white12, height: 24),
                        _buildProfileRow(Icons.castle_rounded, 'Aliança', 'UNIFEOB'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  _buildGlassCard(
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Conquistas Alcançadas',
                          style: TextStyle(color: MedievalTheme.goldAccent, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Icon(Icons.military_tech, color: MedievalTheme.goldAccent, size: 36),
                            Icon(Icons.gavel, color: MedievalTheme.goldAccent, size: 36),
                            Icon(Icons.auto_stories, color: MedievalTheme.goldAccent, size: 36),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: MedievalTheme.goldAccent, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white60, fontSize: 12)),
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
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
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: MedievalTheme.goldAccent.withOpacity(0.25), width: 1),
          ),
          child: child,
        ),
      ),
    );
  }
}