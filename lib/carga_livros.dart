import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> injetarLivrosMedievais() async {
  final CollectionReference livrosRef = FirebaseFirestore.instance.collection('livros');

  final List<Map<String, dynamic>> listaDeLivros = [
    {
      "titulo": "Malleus Maleficarum (O Martelo das Bruxas)", 
      "autor": "Heinrich Kramer", 
      "preco": 85.00,
      "imagemUrl": "assets/capas/malleus_maleficarum.jpg",
      "genero": "Ocultismo",
      "edicao": "Manuscrito de 1486",
      "sinopse": "O mais infame tratado medieval sobre a caça às bruxas. Um registro histórico detalhado sobre os tribunals inquisitoriais e as crenças da Baixa Idade Média."
    },
    {
      "titulo": "Ars Notoria (A Arte Notória)", 
      "autor": "Rei Salomão (Atribuído)", 
      "preco": 120.00,
      "imagemUrl": "assets/capas/ars_notoria.jpg",
      "genero": "Ocultismo",
      "edicao": "Tomo de Luxo",
      "sinopse": "Parte do famoso Lemegeton, este grimório medieval foca no desenvolvimento da memória, eloquência e sabedoria através de preces e diagramas místicos."
    },
    {
      "titulo": "Compêndio de Alquimia Física", 
      "autor": "Nicolas Flamel", 
      "preco": 95.00,
      "imagemUrl": "assets/capas/compendio_alquimia.jpg",
      "genero": "Ocultismo",
      "edicao": "Edição de Colecionador",
      "sinopse": "Textos e estudos atribuídos ao mais famoso alquimista da história sobre a transmutação de metais e a busca pela lendária Pedra Filosofal."
    },
    {
      "titulo": "O Livro Jurado de Honório", 
      "autor": "Honório de Tebas", 
      "preco": 110.00,
      "imagemUrl": "assets/capas/livro_jurado_honorio.jpg",
      "genero": "Ocultismo",
      "edicao": "Pergaminho Raro",
      "sinopse": "Um dos grimórios medievais mais antigos e influentes, contendo rituais de alta magia ritualística e a mística da tradição salomônica."
    },
    {
      "titulo": "Picatrix (O Objetivo do Sábio)", 
      "autor": "Maslama al-Mayriti", 
      "preco": 130.00,
      "imagemUrl": "assets/capas/picatrix.jpg",
      "genero": "Ocultismo",
      "edicao": "Tradução Ibérica",
      "sinopse": "Traduzido para o latim no século XIII, este manuscrito árabe é a maior obra medieval de magia astrológica e talismânica."
    },
    {
      "titulo": "Pseudomonarchia Daemonum", 
      "autor": "Johann Weyer", 
      "preco": 90.00,
      "imagemUrl": "assets/capas/pseudomonarchia_daemonum.jpg",
      "genero": "Ocultismo",
      "edicao": "Primeira Impressão",
      "sinopse": "Um compêndio do século XVI que cataloga a hierarquia infernal, usado como estudo histórico de demonologia e psicologia da Renascença."
    },
    {
      "titulo": "O Grimório Secreto de Turiel", 
      "autor": "Mestre Antigo", 
      "preco": 75.00,
      "imagemUrl": "assets/capas/grimorio_turiel.jpg",
      "genero": "Ocultismo",
      "edicao": "Acervo Restrito",
      "sinopse": "Um guia prático de magia cerimonial focado na evocação de espíritos olímpicos, mantido oculto por séculos em bibliotecas secretas."
    },
    {
      "titulo": "Tratado da Pedra Filosofal", 
      "autor": "Albertus Magnus", 
      "preco": 105.00,
      "imagemUrl": "assets/capas/tratado_pedra_filosofal.jpg",
      "genero": "Ocultismo",
      "edicao": "Edição Acadêmica",
      "sinopse": "Reflexões e fórmulas químicas do grande teólogo e cientista medieval Alberto Magno sobre as propriedades ocultas da matéria."
    },
    {
      "titulo": "Liber Ignium (O Livro dos Fogos)", 
      "autor": "Marcus Graecus", 
      "preco": 80.00,
      "imagemUrl": "assets/capas/liber_ignium.jpg",
      "genero": "Ocultismo",
      "edicao": "Manual Secreto",
      "sinopse": "A receita secreta do Fogo Grego e as primeiras utilizações da pólvora no ocidente medieval para engenharia de guerra e pirotecnia."
    },
    {
      "titulo": "De Nigromancia", 
      "autor": "Roger Bacon (Atribuído)", 
      "preco": 115.00,
      "imagemUrl": "assets/capas/de_nigromancia.jpg",
      "genero": "Ocultismo",
      "edicao": "Cópia Proibida",
      "sinopse": "O controverso tratado sobre as artes escuras atribuído ao frade franciscano e pioneiro do método científico, Roger Bacon."
    },

    // --- TÁTICAS DE COMBATE E ARMAS (COMBATE) ---
    {
      "titulo": "Flos Duellatorum (A Flor da Batalha)", 
      "autor": "Fiore dei Liberi", 
      "preco": 70.00,
      "imagemUrl": "assets/capas/flos_duellatorum.jpg",
      "genero": "Combate",
      "edicao": "Manual de Esgrima HEMA",
      "sinopse": "O mais completo manual de combate italiano do século XIV. Inclui técnicas detalhadas de adaga, espada longa, combate com armadura e combate a cavalo."
    },
    {
      "titulo": "De Re Militari (Sobre Assuntos Militares)", 
      "autor": "Vegetius", 
      "preco": 65.00,
      "imagemUrl": "assets/capas/de_re_militari.jpg",
      "genero": "Combate",
      "edicao": "Estratégia Militar",
      "sinopse": "A bíblia da estratégia militar que moldou os exércitos medievais, desde a organização de tropas até táticas de cerco a castelos."
    },
    {
      "titulo": "O Livro da Espada Longa", 
      "autor": "Sigmund Ringeck", 
      "preco": 55.00,
      "imagemUrl": "assets/capas/livro_espada_longa.jpg",
      "genero": "Combate",
      "edicao": "Tradição de Liechtenauer",
      "sinopse": "Comentários práticos sobre o sistema secreto de esgrima alemã de Johannes Liechtenauer. Essencial para praticantes de HEMA."
    },
    {
      "titulo": "Tratado de Combate com Armaduras", 
      "autor": "Hans Talhoffer", 
      "preco": 75.00,
      "imagemUrl": "assets/capas/tratado_combate_armaduras.jpg",
      "genero": "Combate",
      "edicao": "Ilustrado Século XV",
      "sinopse": "Ilustrações e técnicas cruas de duelos judiciais do século XV, cobrindo o uso de maças, machados de guerra e técnicas de imobilização."
    },
    {
      "titulo": "O Codex Wallerstein", 
      "autor": "Mestre de Armas Anônimo", 
      "preco": 60.00,
      "imagemUrl": "assets/capas/codex_wallerstein.jpg",
      "genero": "Combate",
      "edicao": "Guia de Autodefesa Civil",
      "sinopse": "Manuscrito alemão focado em autodefesa civil, cobrindo o uso da espada, adaga e técnicas avançadas de luta agarrada medieval."
    },
    {
      "titulo": "Manuscrito I.33 (Combate de Broquel)", 
      "autor": "Monges de Franconia", 
      "preco": 80.00,
      "imagemUrl": "assets/capas/manuscrito_i33.jpg",
      "genero": "Combate",
      "edicao": "Cópia do Royal Armouries",
      "sinopse": "O manual de esgrima mais antigo da Europa. Detalha o sistema dinâmico e veloz de combate usando espada de uma mão e o pequeno escudo broquel."
    },
    {
      "titulo": "Ars Dimicatoria (A Arte de Esgrimir)", 
      "autor": "Danzig", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/ars_dimicatoria.jpg",
      "genero": "Combate",
      "edicao": "Geometria do Aço",
      "sinopse": "Guia de esgrima da tradição alemã focado na precisão geométrica dos golpes e contra-ataques com a espada longa."
    },
    {
      "titulo": "A Arte da Guerra a Cavalo", 
      "autor": "Duarte I de Portugal", 
      "preco": 45.00,
      "imagemUrl": "assets/capas/arte_guerra_cavalo.jpg",
      "genero": "Combate",
      "edicao": "Crônica Real Portuguesa",
      "sinopse": "Escrito por um rei, este tratado ensina a equitação de combate, justas e como o cavaleiro deve se portar com estabilidade no campo de batalha."
    },
    {
      "titulo": "Manual do Arqueiro de Elite", 
      "autor": "Guerreiro de Gales", 
      "preco": 40.00,
      "imagemUrl": "assets/capas/manual_arqueiro_elite.jpg",
      "genero": "Combate",
      "edicao": "Táticas do Arco Longo",
      "sinopse": "Os segredos do arco longo galês que dizimou exércitos na Guerra dos Cem Anos, focado em postura, força física e manutenção de arcos."
    },
    {
      "titulo": "Estratégias de Cerco e Catapultas", 
      "autor": "Engenheiro Real", 
      "preco": 85.00,
      "imagemUrl": "assets/capas/estrategias_cerco_catapultas.jpg",
      "genero": "Combate",
      "edicao": "Plantas Técnicas Castrejas",
      "sinopse": "Plantas técnicas e cálculos medievais para a construção de trabucos, aríetes e defesas de muralhas contra invasões de larga escala."
    },

    // --- CRÔNICAS E ROMANCES DE CAVALARIA (CRÔNICAS) ---
    {
      "titulo": "Le Morte d'Arthur (A Morte de Arthur)", 
      "autor": "Sir Thomas Malory", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/le_morte_darthur.jpg",
      "genero": "Crônicas",
      "edicao": "Matéria de Bretanha",
      "sinopse": "A obra definitiva que reúne as lendas do Rei Arthur, os Cavaleiros da Távola Redonda, a busca do Santo Graal e o romance de Lancelot."
    },
    {
      "titulo": "A Divina Comédia", 
      "autor": "Dante Alighieri", 
      "preco": 60.00,
      "imagemUrl": "assets/capas/divina_comedia.jpg",
      "genero": "Crônicas",
      "edicao": "Clássico Florentino",
      "sinopse": "A jornada teológica e literária mais famosa do mundo medieval através do Inferno, Purgatório e Paraíso."
    },
    {
      "titulo": "Beowulf (O Poema Épico)", 
      "autor": "Bardo Anônimo", 
      "preco": 45.00,
      "imagemUrl": "assets/capas/beowulf.jpg",
      "genero": "Crônicas",
      "edicao": "Versão Anglo-Saxã",
      "sinopse": "O épico anglo-saxão que narra as glórias e batalhas do herói Beowulf contra o monstro Grendel e um dragão cuspidor de fogo."
    },
    {
      "titulo": "O Cantar de Roldão", 
      "autor": "Turoldo", 
      "preco": 35.00,
      "imagemUrl": "assets/capas/cantar_de_roldao.jpg",
      "genero": "Crônicas",
      "edicao": "Canção de Gesta",
      "sinopse": "A principal canção de gesta da França medieval, celebrando os feitos heróicos do paladino Roldão nas batalhas do imperador Carlos Magno."
    },
    {
      "titulo": "Parsifal e o Santo Graal", 
      "autor": "Wolfram von Eschenbach", 
      "preco": 55.00,
      "imagemUrl": "assets/capas/parsifal_santo_graal.jpg",
      "genero": "Crônicas",
      "edicao": "Romance de Cavalaria",
      "sinopse": "A busca mística e cavalheiresca do jovem Parsifal pelo castelo do Rei Pescador e pelo segredo que cura o Santo Graal."
    },
    {
      "titulo": "Lancelot, o Cavaleiro da Carreta", 
      "autor": "Chrétien de Troyes", 
      "preco": 40.00,
      "imagemUrl": "assets/capas/lancelot_cavaleiro_carreta.jpg",
      "genero": "Crônicas",
      "edicao": "Tradição do Amor Cortês",
      "sinopse": "A obra que introduziu o amor cortês e as maiores aventuras do cavaleiro Lancelot para resgatar a Rainha Guinevere."
    },
    {
      "titulo": "O Livro da Ordem de Cavalaria", 
      "autor": "Ramon Llull", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/livro_ordem_cavalaria.jpg",
      "genero": "Crônicas",
      "edicao": "Filosofia Cavalheiresca",
      "sinopse": "O manual filosófico oficial que dita os deveres morais, religiosos e militares que um escudeiro deve cumprir para ser digno da cavalaria."
    },
    {
      "titulo": "Tristão e Isolda", 
      "autor": "Béroul", 
      "preco": 35.00,
      "imagemUrl": "assets/capas/tristao_e_isolda.jpg",
      "genero": "Crônicas",
      "edicao": "Tragédia Celta",
      "sinopse": "A tragédia celta medieval sobre o amor proibido entre um cavaleiro da Cornualha e uma princesa irlandesa sob o efeito de uma poção mágica."
    },
    {
      "titulo": "Orlando Furioso", 
      "autor": "Ludovico Ariosto", 
      "preco": 65.00,
      "imagemUrl": "assets/capas/orlando_furioso.jpg",
      "genero": "Crônicas",
      "edicao": "Fantasia Renascentista",
      "sinopse": "Um épico de fantasia repleto de cavaleiros, magos, hipogrifos e batalhas colossais ambientadas nas guerras de Carlos Magno."
    },
    {
      "titulo": "A Canção dos Nibelungos", 
      "autor": "Poeta Austríaco", 
      "preco": 45.00,
      "imagemUrl": "assets/capas/cancao_dos_nibelungos.jpg",
      "genero": "Crônicas",
      "edicao": "Saga Germânica",
      "sinopse": "O grande épico germânico que narra a saga do matador de dragões Siegfried, conspirações da corte e vinganças implacáveis."
    },

    // --- HISTÓRIA, REINOS E MITOS (HISTÓRIA) ---
    {
      "titulo": "Historia Regum Britanniae", 
      "autor": "Geoffrey de Monmouth", 
      "preco": 45.00,
      "imagemUrl": "assets/capas/historia_regum_britanniae.jpg",
      "genero": "História",
      "edicao": "Crônica do Século XII",
      "sinopse": "A crônica do século XII que popularizou a história da Grã-Bretanha, desde a sua fundação mítica até as histórias do Rei Arthur e do mago Merlin."
    },
    {
      "titulo": "A Edda em Prosa", 
      "autor": "Snorri Sturluson", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/edda_em_prosa.jpg",
      "genero": "História",
      "edicao": "Mitologia Nórdica",
      "sinopse": "A fonte mais rica sobre a mitologia nórdica, detalhando a criação do cosmos, os feitos de Odin, Thor, Loki e o cataclismo do Ragnarok."
    },
    {
      "titulo": "A Edda em Verso", 
      "autor": "Skalds Escandinavos", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/edda_em_verso.jpg",
      "genero": "História",
      "edicao": "Codex Regius Viking",
      "sinopse": "Poemas heróicos e mitológicos da era viking preservados no Codex Regius, contendo conselhos de sabedoria antiga e profecias seculares."
    },
    {
      "titulo": "A Saga de Ragnar Lodbrok", 
      "autor": "Cronista Islândes", 
      "preco": 40.00,
      "imagemUrl": "assets/capas/saga_ragnar_lodbrok.jpg",
      "genero": "História",
      "edicao": "Saga Islandesa",
      "sinopse": "As lendas e registros históricos do rei viking Ragnar, suas invasões pela Europa e o legado sangrento deixado por seus filhos."
    },
    {
      "titulo": "Crônicas de Froissart", 
      "autor": "Jean Froissart", 
      "preco": 70.00,
      "imagemUrl": "assets/capas/cronicas_froissart.jpg",
      "genero": "História",
      "edicao": "Registros da Guerra dos 100 Anos",
      "sinopse": "O diário visual e escrito em tempo real sobre a primeira metade da Guerra dos Cem Anos, cavalaria tardia e disputas feudais europeias."
    },

    // --- GRANDES CLÁSSICOS DE ESPADA E FANTASIA (ALTA FANTASIA) ---
    {
      "titulo": "O Senhor dos Anéis: A Sociedade do Anel", 
      "autor": "J.R.R. Tolkien", 
      "preco": 45.00,
      "imagemUrl": "assets/capas/sociedade_do_anel.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Edição Especial Definitiva",
      "sinopse": "O início da maior saga de alta fantasia de todos os tempos. O jovem Frodo Bolseiro recebe a missão de carregar o Anel Único rumo à sua destruição."
    },
    {
      "titulo": "O Senhor dos Anéis: As Duas Torres", 
      "autor": "J.R.R. Tolkien", 
      "preco": 45.00,
      "imagemUrl": "assets/capas/as_duas_torres.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Edição Especial Definitiva",
      "sinopse": "A Sociedade está dividida. Enquanto Frodo e Sam cruzam terras perigosas com Gollum, Rohan se prepara para a guerra massiva no Abismo de Helm."
    },
    {
      "titulo": "O Senhor dos Anéis: O Retorno do Rei", 
      "autor": "J.R.R. Tolkien", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/o_retorno_do_rei.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Edição Especial Definitiva",
      "sinopse": "O confronto final entre as forças da luz e da escuridão. Aragorn assume o seu destino real enquanto os Hobbits alcançam a Montanha da Perdição."
    },
    {
      "titulo": "O Silmarillion", 
      "autor": "J.R.R. Tolkien", 
      "preco": 55.00,
      "imagemUrl": "assets/capas/o_silmarillion.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Tomo dos Mitos Antigos",
      "sinopse": "O livro dos mitos antigos da Terra-Média, narrando a criação do mundo, a revolta de Melkor e as guerras épicas pelas Joias Silmarils."
    },
    {
      "titulo": "O Hobbit", 
      "autor": "J.R.R. Tolkien", 
      "preco": 35.00,
      "imagemUrl": "assets/capas/o_hobbit.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Texto Original de 1937",
      "sinopse": "A clássica aventura de Bilbo Bolseiro acompanhado por anões e o mago Gandalf para recuperar a Montanha Solitária das garras do dragão Smaug."
    },
    {
      "titulo": "A Guerra dos Tronos", 
      "autor": "George R.R. Martin", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/guerra_dos_tronos.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Crônicas de Gelo e Fogo",
      "sinopse": "Intrigas políticas, traições imperdoáveis e dinastias em colisão pelo Trono de Ferro de Westeros, enquanto o inverno real se aproxima no Norte."
    },
    {
      "titulo": "A Fúria dos Reis", 
      "autor": "George R.R. Martin", 
      "preco": 50.00,
      "imagemUrl": "assets/capas/furia_dos_reis.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Crônicas de Gelo e Fogo",
      "sinopse": "O continente de Westeros é rasgado ao meio pela Guerra dos Cinco Reis. Alianças frágeis são feitas enquanto a magia antiga desperta lentamente."
    },
    {
      "titulo": "A Tormenta de Espadas", 
      "autor": "George R.R. Martin", 
      "preco": 55.00,
      "imagemUrl": "assets/capas/tormenta_de_espadas.jpg",
      "genero": "Alta Fantasia",
      "edicao": "Crônicas de Gelo e Fogo",
      "sinopse": "O capítulo mais sangrento da saga. O Casamento Vermelho abala as estruturas dos Sete Reinos enquanto batalhas brutais definem o destino da coroa."
    },
    {
      "titulo": "O Nome do Vento", 
      "autor": "Patrick Rothfuss", 
      "preco": 45.00,
      "imagemUrl": "assets/capas/o_nome_do_vento.jpg",
      "genero": "Alta Fantasia",
      "edicao": "A Crônica do Matador do Rei",
      "sinopse": "Conheça a história de Kvothe: o artista, mago, ladrão e herói lendário, narrada por ele mesmo em uma das obras de fantasia mais poéticas do século."
    },
    {
      "titulo": "O Temor do Sábio", 
      "autor": "Patrick Rothfuss", 
      "preco": 55.00,
      "imagemUrl": "assets/capas/o_temor_do_sabio.jpg",
      "genero": "Alta Fantasia",
      "edicao": "A Crônica do Matador do Rei",
      "sinopse": "Kvothe continua sua busca por respostas sobre os misteriosos Chandrian, deixando a Universidade para desbravar reinos distantes e segredos arcanos."
    },
  ];

  print("iniciando carga de livros ampliados no Firestore...");

  for (var livro in listaDeLivros) {
    try {
      await livrosRef.add(livro);
      print(" sucesso: '${livro['titulo']}' injetado com sucesso.");
    } catch (e) {
      print(" falha ao adicionar '${livro['titulo']}': $e");
    }
  }

  print(" carga de dados finalizada com sucesso!");
}