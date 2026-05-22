#  Swords And Books - Atividade avaliativa 
- Luiza Pincitori Souza de FIlippi Costa

---

## OBJETIVO
Uma livraria digital desenvolvida com o framework **Flutter** e integrado ao **Firebase**, focado em oferecer uma biblioteca extensa de livros fantasiosos ou medievais.

---

##  RESULTADOS ATINGIDOS

* **Interface Consolidada:** Implementação visual imersiva utilizando técnicas de *Glassmorphism*, paleta de cores em ouro velho e aço escurecido, e um brasão heráldico integrado perfeitamente ao cabeçalho.
* **Busca e Filtragem em Tempo Real:** Mecanismo de pesquisa funcional que filtra o acervo dinamicamente à medida que o usuário digita.
* **Gerenciamento de Inventário Dinâmico:** Sistema de carrinho de compras reativo utilizando serviços isolados que atualizam a interface instantaneamente sem perda de desempenho.
* **Arquitetura Escalável:** Organização modular do código separando regras de autenticação, fluxos de visualização do acervo e serviços essenciais.
* **Sistema de login e cadastro usando o Firebase.**

---

## COMO RODAR 
Execute os comandos abaixo no terminal do projeto para iniciar a aplicação:

### 1. Limpar cache de compilações anteriores
flutter clean

### 2. Obter as dependências do pubspec.yaml
flutter pub get

### 3. Baixar os assets de capas (Opcional)
python baixar_capas.py

### 4. Compilar e rodar no dispositivo conectado
flutter run

---

## ESTRUTURA

A organização do repositório segue estritamente a árvore de diretórios do ambiente:

```text
APP_SWORDSANDBOOKS/
├── assets/                       # Artefatos visuais e mídias
│   ├── capas/                    # Imagens de capa dos pergaminhos
│   ├── background.jpg            # Fundo medieval principal
│   └── background2.jpg           # Fundo medieval secundário
├── lib/                          # Código fonte em Dart
│   ├── core/                     # Base global do sistema
│   │   ├── constants.dart        # Chaves e constantes universais
│   │   └── theme.dart            # Identidade visual (Cores e tipografia)
│   ├── features/                 # Módulos de funcionalidades
│   │   ├── auth/                 # Módulo de Autenticação
│   │   │   ├── screens/          # Telas de login e registro
│   │   │   │   ├── login_screen.dart
│   │   │   │   └── register_screen.dart
│   │   │   └── services/         # Lógica de negócio e estados
│   │   │       ├── auth_service.dart
│   │   │       └── carrinho_service.dart
│   │   └── home/                 # Módulo Principal 
│   │       └── screens/          # Interfaces do painel do usuário
│   │           ├── carrinho_screen.dart
│   │           ├── details_screen.dart
│   │           ├── home_screen.dart
│   │           ├── perfil_screen.dart
│   │           └── sobre_screen.dart
│   ├── carga_livros.dart         # Script para seeding do banco Firestore
│   ├── firebase_options.dart     # Configuração nativa de integração do Firebase
│   └── main.dart                 # Ponto de entrada da aplicação
├── baixar_capas.py               # Utilitário em Python para download de assets
├── firebase.json                 # Configurações do Firebase CLI
├── pubspec.yaml                  # Manifesto de dependências do Flutter
└── README.md                     
