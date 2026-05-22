import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:app_swordsandbooks/core/theme.dart';

class SobreScreen extends StatelessWidget {
  const SobreScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Sobre a Empresa',
          style: TextStyle(
            color: MedievalTheme.goldAccent, 
            fontWeight: FontWeight.bold, 
            letterSpacing: 1.2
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
          Container(color: Colors.black.withOpacity(0.65)),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  
                  _buildGlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.business, color: MedievalTheme.goldAccent, size: 28),
                            const SizedBox(width: 12),
                            Text(
                              'Codex Innovations',
                              style: TextStyle(
                                color: MedievalTheme.goldAccent,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    color: MedievalTheme.goldAccent.withValues(alpha: 0.3),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Fundada com o propósito de revolucionar a experiência de leitura digital, a Codex Innovations combina tecnologia de ponta com interfaces imersivas e temáticas. Nós acreditamos que adquirir conhecimento não precisa ser uma tarefa monótona, mas sim uma grande jornada épica.',
                          style: TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Nossos Pilares',
                    style: TextStyle(color: MedievalTheme.goldAccent, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                  const SizedBox(height: 12),

                  _buildGlassCard(
                    child: Column(
                      children: [
                        _buildPilarRow(Icons.auto_awesome, 'Missão', 'Transformar aplicativos comuns em ecossistemas imersivos, gerando engajamento real.'),
                        const Divider(color: Colors.white12, height: 24),
                        _buildPilarRow(Icons.visibility, 'Visão', 'Ser a principal referência em desenvolvimento mobile criativo e arquitetura escalável de software.'),
                        const Divider(color: Colors.white12, height: 24),
                        _buildPilarRow(Icons.favorite, 'Valores', 'Inovação contínua, excelência técnica, transparência com o cliente e paixão por boas histórias.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Sede e Contato',
                    style: TextStyle(color: MedievalTheme.goldAccent, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
                  ),
                  const SizedBox(height: 12),

                  _buildGlassCard(
                    child: const Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.location_on, color: MedievalTheme.goldAccent),
                          title: Text('Endereço Corporativo', style: TextStyle(color: Colors.white60, fontSize: 12)),
                          subtitle: Text('Distrito Tecnológico, São João da Boa Vista - SP', style: TextStyle(color: Colors.white, fontSize: 14)),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.email, color: MedievalTheme.goldAccent),
                          title: Text('E-mail de Suporte', style: TextStyle(color: Colors.white60, fontSize: 12)),
                          subtitle: Text('contato@codexinnovations.com.br', style: TextStyle(color: Colors.white, fontSize: 14)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  const Center(
                    child: Text(
                      '© 2026 Codex Innovations S.A.\nTodos os direitos reservados.',
                      style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.5),
                      textAlign: TextAlign.center,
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

  Widget _buildPilarRow(IconData icon, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: MedievalTheme.goldAccent, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title, 
                style: const TextStyle(color: MedievalTheme.goldAccent, fontSize: 15, fontWeight: FontWeight.bold)
              ),
              const SizedBox(height: 4),
              Text(
                description, 
                style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.3)
              ),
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