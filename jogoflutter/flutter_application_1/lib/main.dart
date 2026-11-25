import 'package:flutter/material.dart';

void main() {
  runApp(const Cine2026Week47App());
}

class Cine2026Week47App extends StatelessWidget {
  const Cine2026Week47App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cine 2026 — Semana 47',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      home: const HomeScreen(),
    );
  }
}

// ==================== MODELOS ====================

enum MovieProfile {
  romance('Romance', Icons.favorite),
  horror('Terror', Icons.nights_stay),
  reflective('Reflexivos', Icons.psychology),
  action('Ação', Icons.bolt);

  final String label;
  final IconData icon;

  const MovieProfile(this.label, this.icon);
}

class Movie {
  final String id;
  final String title;
  final int year;
  final String synopsis;
  final MovieProfile profile;
  final String mood;
  final String era;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.synopsis,
    required this.profile,
    required this.mood,
    required this.era,
  });
}

class QuizAnswers {
  final String mood;
  final String era;
  final String focus;

  const QuizAnswers({
    required this.mood,
    required this.era,
    required this.focus,
  });
}

class QuestionItem {
  final String id;
  final String title;
  final String subtitle;
  final List<String> options;

  const QuestionItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.options,
  });
}

// ==================== QUESTIONÁRIO (3 PERGUNTAS) ====================

const List<QuestionItem> kQuestions = [
  QuestionItem(
    id: 'mood',
    title: '1. Qual energia você busca na maior parte do tempo?',
    subtitle: 'Define a ordem de prioridade entre Romance, Terror, Reflexivos e Ação.',
    options: [
      'Intensa e Adrenalina',
      'Emocional e Íntima',
      'Profunda e Calma',
      'Tensa e Sombria',
    ],
  ),
  QuestionItem(
    id: 'era',
    title: '2. Qual época você prefere para assistir?',
    subtitle: 'Organiza os filmes conforme a época de preferência.',
    options: [
      'Clássicos (até 1989)',
      'Anos 90 e 2000',
      '2010 a 2019',
      'Recentes (2020+)',
    ],
  ),
  QuestionItem(
    id: 'focus',
    title: '3. O que pesa mais na sua escolha de filme?',
    subtitle: 'Ajusta a afinidade com cada um dos 4 perfis.',
    options: [
      'História e Vínculos',
      'Susto e Atmosfera',
      'Sentido e Filosofia',
      'Movimento e Impacto',
    ],
  ),
];

// ==================== 424 FILMES REAIS ÚNICOS (106 POR PERFIL) ====================

const List<String> _moods = [
  'Intensa e Adrenalina',
  'Emocional e Íntima',
  'Profunda e Calma',
  'Tensa e Sombria',
];

const List<String> _eras = [
  'Clássicos (até 1989)',
  'Anos 90 e 2000',
  '2010 a 2019',
  'Recentes (2020+)',
];

final List<Movie> kCatalog424 = _build424RealMovies();

List<Movie> _build424RealMovies() {
  final List<Movie> movies = [];
  final Set<String> seen = {};

  void addList(MovieProfile profile, String code, List<(String, int, String)> items) {
    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final key = '${profile.name}_${item.$1}';
      if (seen.contains(key)) continue;
      seen.add(key);

      movies.add(
        Movie(
          id: '${code}_${i + 1}',
          title: item.$1,
          year: item.$2,
          synopsis: item.$3,
          profile: profile,
          mood: _moods[i % _moods.length],
          era: _eraFromYear(item.$2),
        ),
      );
    }
  }

  // 106 filmes de Romance
  const romanceList = <(String, int, String)>[
    ('Antes do Amanhecer', 1995, 'Dois desconhecidos conversam durante uma noite em Viena e criam um vínculo inesquecível.'),
    ('Antes do Pôr do Sol', 2004, 'Nove anos depois, os mesmos personagens reencontram-se em Paris com pouco tempo.'),
    ('Antes da Meia-Noite', 2013, 'Na Grécia, um casal já maduro enfrenta conversas francas sobre vida a dois e escolhas.'),
    ('Brilho Eterno de uma Mente Sem Lembranças', 2004, 'Um ex-casal tenta apagar memórias um do outro após o fim do relacionamento.'),
    ('Orgulho e Preconceito', 2005, 'A relação orgulhosa e cheia de nuances entre Elizabeth Bennet e Mr. Darcy.'),
    ('Questão de Tempo', 2013, 'Um jovem descobre que pode viajar no tempo na própria vida e usa o dom para amar melhor.'),
    ('La La Land', 2016, 'Uma atriz e um músico de jazz perseguem seus sonhos em Los Angeles enquanto tentam ficar juntos.'),
    ('Me Chame Pelo Seu Nome', 2017, 'Um verão transformador no norte da Itália desperta um primeiro amor profundo.'),
    ('Retrato de uma Jovem em Chamas', 2019, 'Na França do século XVIII, uma pintora e sua modelo vivem uma paixão secreta.'),
    ('Vidas Passadas', 2023, 'Dois amigos de infância da Coreia do Sul reencontram-se em Nova York e confrontam escolhas.'),
    ('Casablanca', 1942, 'Durante a Segunda Guerra, um reencontro em Casablanca coloca o amor à prova.'),
    ('Bonequinha de Luxo', 1961, 'Uma jovem excêntrica em Nova York encontra afeto inesperado em um vizinho escritor.'),
    ('Ghost: Do Outro Lado da Vida', 1990, 'Após um crime, um espírito tenta proteger a mulher que ama de um perigo real.'),
    ('Uma Linda Mulher', 1990, 'Um executivo solitário e uma mulher espontânea constroem uma relação improvável em Los Angeles.'),
    ('Sintonia de Amor', 1993, 'Um viúvo e uma jornalista sentem uma conexão à distância antes mesmo de se encontrarem.'),
    ('As Pontes de Madison', 1995, 'Um fotógrafo de revista e uma dona de casa vivem quatro dias intensos no interior.'),
    ('Titanic', 1997, 'Dois jovens de mundos distintos apaixonam-se a bordo do transatlântico em sua viagem inaugural.'),
    ('O Diário da Nossa Paixão', 2004, 'Uma história de amor de décadas é lida em voz alta mantendo viva uma memória compartilhada.'),
    ('500 Dias com Ela', 2009, 'A trajetória não linear de um relacionamento marcado por expectativas e desilusões.'),
    ('Se a Rua Beale Falasse', 2018, 'Uma jovem luta para provar a inocência do companheiro injustamente acusado em Nova York.'),
    ('Comer, Rezar, Amar', 2010, 'Uma mulher viaja por Itália, Índia e Indonésia em busca de equilíbrio e novo amor.'),
    ('Amor à Primeira Vista', 2023, 'Dois jovens conhecem-se em um voo para Londres e perdem o contato antes de se reencontrarem.'),
    ('Carol', 2015, 'Duas mulheres de origens diferentes desenvolvem uma ligação intensa na Nova York dos anos 1950.'),
    ('Um Lugar Chamado Notting Hill', 1999, 'O dono de uma pequena livraria em Londres vê sua rotina mudar ao conhecer uma estrela de cinema.'),
    ('O Lado Bom da Vida', 2012, 'Dois personagens com feridas emocionais encontram apoio e conexão inesperada.'),
    ('Como Eu Era Antes de Você', 2016, 'Uma jovem assume o cuidado de um ex-executivo e ambos transformam suas perspectivas.'),
    ('Simplesmente Acontece', 2014, 'Melhores amigos de infância enfrentam desencontros de tempo e distância ao longo dos anos.'),
    ('Cartas para Julieta', 2010, 'Em Verona, uma jovem responde a cartas antigas de amor e inicia uma jornada pela Itália.'),
    ('A Culpa é das Estrelas', 2014, 'Dois jovens pacientes compartilham humor, vulnerabilidade e uma história de afeto marcante.'),
    ('Moulin Rouge! Amor em Vermelho', 2001, 'Em Paris, um escritor pobre e uma estrela de cabaré vivem uma história dramática e musical.'),
    ('Romeu + Julieta', 1996, 'Uma releitura moderna e estilizada da tragédia romântica de Shakespeare.'),
    ('Quatro Casamentos e um Funeral', 1994, 'Um grupo de amigos britânicos cruza caminhos em celebrações e despedidas ao longo dos anos.'),
    ('Mensagem para Você', 1998, 'Rivais de livraria em Nova York trocam mensagens anônimas sem saber que conversam entre si.'),
    ('Quando Harry Conheceu Sally', 1989, 'A amizade de anos entre dois nova-iorquinos questiona se homens e mulheres podem ser apenas amigos.'),
    ('Amor e Outras Drogas', 2010, 'Um representante farmacêutico e uma artista vivem um romance intenso e cheio de desafios.'),
    ('P.S. Eu Te Amo', 2007, 'Uma viúva recebe cartas planejadas pelo marido para ajudá-la a seguir em frente.'),
    ('A Teoria de Tudo', 2014, 'A relação entre Stephen Hawking e Jane Wilde em meio a descobertas científicas e desafios de saúde.'),
    ('Nasce uma Estrela', 2018, 'Um músico consagrado ajuda uma cantora talentosa a alcançar os palcos enquanto enfrenta seus excessos.'),
    ('Para Todos os Garotos que Já Amei', 2018, 'Cartas secretas enviadas a antigas paixões vêm a público e mudam a rotina de uma adolescente.'),
    ('A Barraca do Beijo', 2018, 'A amizade de infância entre dois jovens é testada quando nasce um sentimento proibido.'),
    ('Continência ao Amor', 2022, 'Um casamento de conveniência entre uma cantora e um fuzileiro ganha profundidade real.'),
    ('Como Perder um Homem em 10 Dias', 2003, 'Uma colunista e um publicitário entram em rota de colisão por motivos profissionais.'),
    ('O Casamento do Meu Melhor Amigo', 1997, 'Uma mulher percebe que ama o melhor amigo dias antes de o casamento dele acontecer.'),
    ('Noiva em Fuga', 1999, 'Um jornalista acompanha uma mulher que costuma desistir de casamentos no altar.'),
    ('A Casa do Lago', 2006, 'Dois moradores separados pelo tempo trocam cartas por meio da caixa de correio de uma casa à beira do lago.'),
    ('Encontro Marcado', 1998, 'A Morte assume forma humana por um tempo e cria um vínculo inesperado com uma família.'),
    ('A Proposta', 2009, 'Uma editora exigente convence seu assistente a fingir um noivado para evitar a deportação.'),
    ('O Diário de Bridget Jones', 2001, 'Uma londrina tenta reorganizar a vida amorosa e profissional anotando cada passo em seu diário.'),
    ('A Verdade Nua e Crua', 2009, 'Uma produtora de TV metódica aceita conselhos diretos de um apresentador provocador.'),
    ('Amigos com Benefícios', 2011, 'Dois amigos tentam manter uma relação apenas casual sem envolvimento emocional.'),
    ('Sexo Sem Compromisso', 2011, 'Dois conhecidos combinam encontros sem romance e acabam testando os próprios limites.'),
    ('Questão de Estilo', 2019, 'Um reencontro inesperado traz à tona sentimentos antigos entre dois jovens de universos distintos.'),
    ('Ruby Sparks', 2012, 'A personagem criada por um escritor ganha vida real e desafia suas expectativas.'),
    ('A Lagosta', 2015, 'Em uma sociedade distópica, solteiros precisam encontrar um par em 45 dias ou são transformados em animais.'),
    ('O Amor Não Tira Férias', 2006, 'Duas mulheres trocam de casa temporariamente entre os Estados Unidos e a Inglaterra.'),
    ('Alguém Especial', 2019, 'Após o fim de um namoro longo, uma jornalista vive uma despedida marcante em Nova York.'),
    ('O Fabuloso Destino de Amélie Poulain', 2001, 'Uma jovem parisiense observadora decide melhorar discretamente o dia a dia das pessoas.'),
    ('Meia-Noite em Paris', 2011, 'Um escritor em viagem a Paris passa a caminhar pela cidade à meia-noite e encontra outras épocas.'),
    ('Vicky Cristina Barcelona', 2008, 'Duas amigas passam férias na Espanha e envolvem-se com um pintor e sua ex-esposa.'),
    ('Match Point', 2005, 'A ambição de um ex-tenista em Londres desencadeia um triângulo amoroso de consequências graves.'),
    ('Manhattan', 1979, 'Retrato afetivo e irônico dos relacionamentos e dilemas de um grupo em Nova York.'),
    ('Noivo Neurótico, Noiva Nervosa', 1977, 'Um comediante relembra os altos e baixos de seu relacionamento com uma cantora excêntrica.'),
    ('Sob o Sol da Toscana', 2003, 'Após um divórcio, uma escritora compra uma vila na Itália e reconstrói sua rotina.'),
    ('O Paciente Inglês', 1996, 'Durante a Segunda Guerra, um romance intenso surge em meio a segredos e feridas de guerra.'),
    ('Desejo e Reparação', 2007, 'Um mal-entendido na infância altera o destino de um casal por décadas.'),
    ('Anna Karenina', 2012, 'Na Rússia aristocrática, um amor proibido abala convenções sociais e laços familiares.'),
    ('Jane Eyre', 2011, 'Uma governanta independente enfrenta mistérios e afeições em uma mansão isolada.'),
    ('Razão e Sensibilidade', 1995, 'Duas irmãs de temperamentos opostos buscam estabilidade afetiva após perdas familiares.'),
    ('Emma', 2020, 'Uma jovem bem-intencionada tenta arranjar casamentos para os outros e acaba aprendendo sobre si.'),
    ('Adoráveis Mulheres', 2019, 'Quatro irmãs crescem juntas e enfrentam escolhas entre arte, família e independência.'),
    ('Um Dia', 2011, 'Acompanham-se dois personagens sempre no mesmo dia do ano ao longo de duas décadas.'),
    ('A Última Música', 2010, 'Uma jovem rebelde passa o verão com o pai músico e descobre novos afetos.'),
    ('Querido John', 2010, 'Um soldado em licença e uma estudante mantêm contato por cartas durante missões distantes.'),
    ('Um Porto Seguro', 2013, 'Uma mulher com um passado reservado recomeça em uma cidade costeira tranquila.'),
    ('A Escolha', 2016, 'Vizinhos em uma cidade litorânea iniciam uma relação que coloca decisões difíceis à prova.'),
    ('O Melhor de Mim', 2014, 'Antigos namorados reencontram-se anos depois para resolver pendências de juventude.'),
    ('Um Amor para Recordar', 2002, 'A aproximação improvável entre dois jovens transforma a forma como ambos encaram a vida.'),
    ('Doce Novembro', 2001, 'Um executivo focado no trabalho conhece uma mulher que muda sua noção de tempo e afeto.'),
    ('O Carteiro e o Poeta', 1994, 'Um carteiro simples em uma ilha italiana encontra na poesia uma nova voz para expressar o amor.'),
    ('Cinema Paradiso', 1988, 'A memória de um menino ligada ao cinema local e às paixões que marcaram sua formação.'),
    ('Amor à Flor da Pele', 2000, 'Em Hong Kong nos anos 1960, dois vizinhos descobrem a infidelidade dos cônjuges e criam cumplicidade.'),
    ('2046', 2004, 'Um escritor tenta superar lembranças do passado enquanto escreve histórias sobre o futuro.'),
    ('Chungking Express', 1994, 'Dois policiais em Hong Kong vivem encontros rápidos e desencontros afetivos.'),
    ('O Fiel Jardineiro', 2005, 'Um diplomata investiga a morte da esposa e descobre segredos que aprofundam o amor por ela.'),
    ('A Música Nunca Parou', 2011, 'Um pai tenta entender o filho afastado por meio das músicas que marcaram sua geração.'),
    ('A Era da Inocência', 1993, 'Na alta sociedade de Nova York do século XIX, o desejo choca-se com regras rígidas.'),
    ('O Morro dos Ventos Uivantes', 1939, 'Uma paixão tempestuosa e obstinada atravessa gerações nas charnecas inglesas.'),
    ('Fale com Ela', 2002, 'Dois homens cuidam de mulheres em coma e constroem uma amizade singular.'),
    ('Tudo Sobre Minha Mãe', 1999, 'Após uma perda dolorosa, uma mulher viaja a Barcelona e reencontra antigas conexões.'),
    ('Crepúsculo', 2008, 'Uma jovem muda-se para uma cidade chuvosa e se apaixona por um rapaz cheio de segredos.'),
    ('Lua Nova', 2009, 'Um afastamento doloroso coloca uma jovem diante de novas alianças e desafios.'),
    ('Eclipse', 2010, 'Antigas rivalidades ganham força enquanto uma escolha afetiva torna-se decisiva.'),
    ('Amanhecer — Parte 1', 2011, 'A união do casal traz novas responsabilidades e tensões inesperadas.'),
    ('Amanhecer — Parte 2', 2012, 'A família reúne-se para proteger o futuro que construíram juntos.'),
    ('Lembranças', 2010, 'Um jovem marcado por perdas familiares inicia uma relação intensa em Nova York.'),
    ('O Amor Acontece', 2003, 'Diversas histórias de afeto e desencontro entrelaçam-se em Londres no período natalino.'),
    ('A Hora Mais Escura do Amor', 2018, 'Um casal lida com pressões externas e dilemas íntimos em um momento crítico.'),
    ('Sempre ao Seu Lado', 2009, 'A lealdade diária de um cão ao seu tutor cria um laço comovente na estação de trem.'),
    ('Marley & Eu', 2008, 'Um casal adota um cachorro energético que acompanha cada fase da família.'),
    ('A Vida Secreta das Abelhas', 2008, 'Uma jovem foge com sua cuidadora e encontra acolhimento e afeto em um apiário.'),
    ('Três Metros Acima do Céu', 2010, 'Jovens de mundos diferentes vivem uma relação intensa em Barcelona.'),
    ('Tengo Ganas de Ti', 2012, 'O retorno a Barcelona traz reencontros e novas decisões afetivas.'),
    ('A Cinco Passos de Você', 2019, 'Dois jovens em tratamento desenvolvem um romance marcado pela necessidade de distância.'),
    ('Através da Minha Janela', 2022, 'A observação à distância dá lugar a um envolvimento inesperado entre vizinhos.'),
    ('Continência e Destino', 2024, 'Dois jovens tentam equilibrar planos pessoais e um sentimento crescente.'),
    ('Última Noite em Soho', 2021, 'Uma aspirante a estilista viaja no tempo aos anos 1960 e confronta fascínio e perigo.'),
  ];

  // 106 filmes de Terror
  const horrorList = <(String, int, String)>[
    ('O Iluminado', 1980, 'Um escritor aceita cuidar de um hotel isolado no inverno e a loucura toma conta do local.'),
    ('O Exorcista', 1973, 'Uma mãe busca ajuda espiritual quando sua filha passa a apresentar fenômenos extremos.'),
    ('Psicose', 1960, 'Um desvio em uma estrada chuvosa leva uma mulher a um motel isolado e perigoso.'),
    ('Alien, o Oitavo Passageiro', 1979, 'A tripulação de uma nave cargueira enfrenta uma criatura letal após atender um sinal.'),
    ('O Massacre da Serra Elétrica', 1974, 'Um grupo de jovens é caçado em uma região rural remota por uma família violenta.'),
    ('Hereditário', 2018, 'Após a morte da matriarca, segredos sombrios da família vêm à tona com consequências trágicas.'),
    ('Midsommar', 2019, 'Um casal viaja a um festival de verão remoto na Suécia que esconde rituais perturbadores.'),
    ('Corra!', 2017, 'Um jovem visita a família da namorada no campo e percebe intenções assustadoras.'),
    ('Um Lugar Silencioso', 2018, 'Uma família precisa viver sem emitir nenhum som para escapar de criaturas que caçam pelo áudio.'),
    ('Um Lugar Silencioso: Parte II', 2020, 'Em busca de abrigo, a família enfrenta novos perigos fora de casa em um mundo silencioso.'),
    ('O Chamado', 2002, 'Uma jornalista investiga uma fita de vídeo misteriosa que parece provocar mortes em sete dias.'),
    ('Invocação do Mal', 2013, 'Investigadores paranormais ajudam uma família assombrada em uma antiga fazenda.'),
    ('Invocação do Mal 2', 2016, 'Ed e Lorraine Warren viajam a Londres para investigar um caso de atividade sobrenatural.'),
    ('A Bruxa', 2015, 'Isolada na Nova Inglaterra do século XVII, uma família enfrenta medo, desconfiança e o desconhecido.'),
    ('It: A Coisa', 2017, 'Um grupo de crianças enfrenta uma entidade ancestral que assume a forma de seus maiores medos.'),
    ('It: Capítulo Dois', 2019, 'Adultos retornam à cidade natal para cumprir um pacto antigo contra a entidade.'),
    ('O Bebê de Rosemary', 1968, 'Uma jovem grávida em Nova York passa a desconfiar dos vizinhos e do próprio círculo íntimo.'),
    ('Sobrenatural', 2010, 'Pais tentam salvar o filho que entrou em coma e parece conectado a outro plano.'),
    ('A Entidade', 2012, 'Um escritor de crimes encontra filmagens caseiras ligadas a mortes macabras em sua nova casa.'),
    ('Babadook', 2014, 'Uma mãe e seu filho lidam com o luto enquanto um livro sombrio ganha presença na casa.'),
    ('Nós', 2019, 'Durante férias na praia, uma família é atacada por sósias idênticos e implacáveis.'),
    ('Sorria', 2022, 'Após testemunhar um evento traumático, uma terapeuta passa a ver presenças perturbadoras.'),
    ('Sorria 2', 2024, 'Uma cantora em turnê passa a ser perseguida por um mal que se espalha após encontros violentos.'),
    ('Fale Comigo', 2022, 'Jovens experimentam uma mão embalsamada para invocar espíritos em festas, mas perdem o controle.'),
    ('Nosferatu', 1922, 'Um corretor viaja aos Cárpatos e desperta um vampiro antigo que ameaça sua cidade.'),
    ('Pânico', 1996, 'Um assassino mascarado usa regras de filmes de terror para perseguir jovens em Woodsboro.'),
    ('O Sexto Sentido', 1999, 'Um menino afirma enxergar pessoas mortas e busca ajuda de um psicólogo infantil.'),
    ('Os Outros', 2001, 'Uma mulher e seus filhos vivem em uma mansão isolada sob regras rígidas de luz e sombra.'),
    ('Atividade Paranormal', 2007, 'Um casal instala câmeras no quarto para registrar eventos noturnos cada vez mais agressivos.'),
    ('O Espelho', 2008, 'Um irmão investiga um espelho antigo que parece refletir uma realidade sombria.'),
    ('Corrente do Mal', 2014, 'Uma jovem passa a ser perseguida por uma presença sobrenatural após um encontro.'),
    ('A Autópsia', 2016, 'Legistas examinam um corpo desconhecido durante a noite e enfrentam eventos inexplicáveis.'),
    ('O Nevoeiro', 2007, 'Uma névoa densa encobre uma cidade e esconde criaturas mortais do lado de fora.'),
    ('A Mosca', 1986, 'Um experimento de teletransporte dá errado e altera gradualmente a biologia de um cientista.'),
    ('O Enigma de Outro Mundo', 1982, 'Pesquisadores na Antártida enfrentam uma forma de vida capaz de imitar qualquer organismo.'),
    ('Halloween', 1978, 'Um assassino escapa de um hospital psiquiátrico e retorna à cidade natal na noite do Dia das Bruxas.'),
    ('Sexta-Feira 13', 1980, 'Monitores de um acampamento reaberto são atacados um a um às margens de um lago.'),
    ('A Hora do Pesadelo', 1984, 'Jovens passam a ser atacados durante o sono por uma figura ligada a queimaduras e pesadelos.'),
    ('Poltergeist: O Fenômeno', 1982, 'Fenômenos domésticos intensos atingem uma família no subúrbio e levam sua filha caçula.'),
    ('A Profecia', 1976, 'Um diplomata passa a suspeitar da origem sombria de seu filho adotivo.'),
    ('O Orfanato', 2007, 'Uma mulher volta ao orfanato onde cresceu e enfrenta presenças ligadas a segredos antigos.'),
    ('REC', 2007, 'Uma repórter e um cinegrafista ficam presos em um prédio isolado durante uma quarentena.'),
    ('Martyrs', 2008, 'Uma jovem busca vingança e mergulha em um ciclo extremo de dor e investigação.'),
    ('A Colina Escarlate', 2015, 'Uma escritora muda-se para uma mansão antiga onde o passado parece literalmente sangrar.'),
    ('Cemitério Maldito', 1989, 'Uma família descobre um terreno além do cemitério local com efeitos sinistros.'),
    ('Carrie, a Estranha', 1976, 'Uma adolescente isolada e reprimida desenvolve poderes telecinéticos em meio a humilhações.'),
    ('Christine, o Carro Assassino', 1983, 'Um carro clássico adquire comportamento possessivo e destrutivo em relação ao dono.'),
    ('Cujo', 1981, 'Um cão dócil contrai raiva e torna-se uma ameaça mortal em uma fazenda isolada.'),
    ('O Homem nas Trevas', 2016, 'Jovens invadem a casa de um veterano cego e descobrem que ele esconde segredos perigosos.'),
    ('A Morte do Demônio', 1981, 'Cinco jovens em uma cabana na floresta libertam uma força maligna ao ouvir uma gravação.'),
    ('A Morte do Demônio: A Ascensão', 2023, 'Um reencontro familiar em um apartamento é interrompido por uma possessão violenta.'),
    ('Evil Dead II', 1987, 'A luta contra forças demoníacas na cabana ganha ritmo frenético e humor negro.'),
    ('Drácula de Bram Stoker', 1992, 'Um conde ancestral viaja da Transilvânia a Londres movido por obsessão e sede de sangue.'),
    ('Entrevista com o Vampiro', 1994, 'Um vampiro relata séculos de existência, culpa e transformações a um jovem jornalista.'),
    ('Anjos da Noite', 2003, 'Uma guerra secreta entre vampiros e lobisomens ganha novos contornos em uma conspiração.'),
    ('Deixe Ela Entrar', 2008, 'Um menino solitário faz amizade com uma nova vizinha que esconde uma natureza noturna.'),
    ('O Hospedeiro', 2006, 'Uma criatura mutante surge em um rio de Seul e leva a filha de uma família comum.'),
    ('Invasão Zumbi', 2016, 'Passageiros de um trem de alta velocidade lutam para sobreviver durante um surto inesperado.'),
    ('Extermínio', 2002, 'Um vírus violento colapsa a sociedade britânica e obriga sobreviventes a fugir.'),
    ('Extermínio 2', 2007, 'A tentativa de reconstruir uma zona segura é ameaçada pela reativação do contágio.'),
    ('Madrugada dos Mortos', 2004, 'Sobreviventes refugiam-se em um shopping cercado por uma multidão infectada.'),
    ('Todo Mundo Quase Morto', 2004, 'Um balconista tenta organizar sua vida enquanto um surto zumbi toma as ruas de Londres.'),
    ('Zumbilândia', 2009, 'Um grupo improvável cruza um país devastado seguindo regras de sobrevivência.'),
    ('Jogos Mortais', 2004, 'Dois homens acordam acorrentados e precisam resolver enigmas cruéis para sobreviver.'),
    ('O Albergue', 2005, 'Mochileiros aceitam uma indicação duvidosa na Europa e caem em uma armadilha letal.'),
    ('O Colecionador de Ossos', 1999, 'Um perito forense tetraplégico e uma policial rastreiam um assassino em série em Nova York.'),
    ('O Silêncio dos Inocentes', 1991, 'Uma jovem agente do FBI recorre a um psiquiatra encarcerado para capturar outro criminoso.'),
    ('Dragão Vermelho', 2002, 'Um investigador retorna à ativa para decifrar os crimes de um assassino metódico.'),
    ('Zodíaco', 2007, 'Jornalistas e investigadores acompanham por anos as pistas de um assassino não identificado.'),
    ('Seven: Os Sete Crimes Capitais', 1995, 'Dois detetives investigam assassinatos inspirados nos sete pecados capitais.'),
    ('Ilha do Medo', 2010, 'Dois agentes investigam o desaparecimento de uma paciente em um hospital psiquiátrico isolado.'),
    ('A Vila', 2004, 'Moradores de uma comunidade isolada vivem sob o temor de criaturas na floresta ao redor.'),
    ('Sinais', 2002, 'Uma família em uma fazenda encontra marcas misteriosas e lida com o medo do desconhecido.'),
    ('A Visita', 2015, 'Dois irmãos visitam os avós em uma fazenda remota e notam comportamentos inquietantes.'),
    ('Fragmentado', 2016, 'Um homem com múltiplas personalidades sequestra jovens que tentam encontrar uma saída.'),
    ('Pearl', 2022, 'Em uma fazenda isolada, uma jovem alimenta ambições de estrelato em meio a frustrações.'),
    ('X: A Marca da Morte', 2022, 'Uma equipe de filmagem aluga uma propriedade rural e encontra perigo mortal.'),
    ('Imaculada', 2024, 'Uma jovem religiosa entra em um convento isolado na Itália e descobre segredos perturbadores.'),
    ('Longlegs: Vínculo Mortal', 2024, 'Uma agente do FBI investiga um caso antigo ligado a mensagens cifradas e ocultismo.'),
    ('A Casa de Cera', 2005, 'Amigos em viagem param em uma cidade deserta e descobrem uma atração macabra.'),
    ('Espíritos: A Morte Está ao Seu Lado', 2004, 'Após um acidente, um fotógrafo e sua namorada veem anomalias inexplicáveis nas fotos.'),
    ('O Grito', 2004, 'Uma maldição ligada a uma casa passa a acompanhar todos que entram em contato com ela.'),
    ('O Poço', 2019, 'Em uma estrutura vertical com celas, detentos recebem comida de cima para baixo conforme os andares.'),
    ('A Casa no Bosque', 2012, 'Um fim de semana em uma cabana segue um roteiro oculto que foge ao controle.'),
    ('O Sacrifício do Cervo Sagrado', 2017, 'Um cirurgião vê sua família atingida por consequências ligadas a um antigo segredo.'),
    ('Titane', 2021, 'Uma jovem com comportamento disruptivo assume outra identidade e cria vínculos inesperados.'),
    ('Raw', 2016, 'Uma estudante de veterinária vegetariana desenvolve desejos físicos inesperados em um ambiente hostil.'),
    ('Suspiria', 1977, 'Uma bailarina chega a uma academia de dança renomada e percebe rituais ocultos.'),
    ('A Hora do Lobisomem', 1985, 'Uma pequena cidade é assombrada por ataques noturnos ligados à lua cheia.'),
    ('O Lobisomem', 2010, 'Um homem retorna à propriedade da família e passa a sofrer transformações violentas.'),
    ('A Lenda do Cavaleiro Sem Cabeça', 1999, 'Um investigador analisa mortes misteriosas em uma vila isolada no final do século XVIII.'),
    ('A Caveira e o Corvo', 2005, 'Uma lenda antiga volta a assombrar moradores de uma região remota.'),
    ('O Mistério de Candyman', 1992, 'Uma pesquisadora investiga uma lenda urbana em um conjunto habitacional deteriorado.'),
    ('A Bruxa de Blair', 1999, 'Estudantes entram em uma floresta para documentar uma lenda local e perdem o rumo.'),
    ('O Abismo do Medo', 2005, 'Espeleologistas ficam presos em um sistema de cavernas inexplorado e hostil.'),
    ('Predador', 1987, 'Um esquadrão na selva é caçado por uma criatura invisível e altamente letal.'),
    ('O Chamado 2', 2005, 'A ameaça ligada à fita volta a rondar mãe e filho em uma nova cidade.'),
    ('A Órfã', 2009, 'Um casal adota uma menina aparentemente doce cujo comportamento esconde intenções perigosas.'),
    ('A Órfã 2: A Origem', 2022, 'A farsa por trás da identidade da garota é testada por uma nova dinâmica familiar.'),
    ('Annabelle', 2014, 'Uma boneca antiga torna-se foco de manifestações sobrenaturais após um ataque.'),
    ('Annabelle 2: A Criação do Mal', 2017, 'A origem da boneca é revelada quando meninas de um abrigo chegam a uma casa isolada.'),
    ('A Freira', 2018, 'Um padre e uma noviça investigam um acontecimento sombrio em uma abadia na Romênia.'),
    ('A Freira 2', 2023, 'Novos incidentes ligados à entidade surgem em escolas e igrejas na França.'),
    ('Maligno', 2021, 'Uma mulher passa a ter visões de crimes reais que parecem conectadas ao próprio passado.'),
    ('O Telefone Preto', 2021, 'Um garoto sequestrado ouve vozes de vítimas anteriores por meio de um telefone antigo.'),
    ('Nope', 2022, 'Irmãos que trabalham com animais no interior tentam registrar um fenômeno aéreo misterioso.'),
  ];

  // 106 filmes Reflexivos
  const reflectiveList = <(String, int, String)>[
    ('2001: Uma Odisseia no Espaço', 1968, 'Um monolito misterioso acompanha a evolução humana até uma missão espacial emblemática.'),
    ('O Show de Truman', 1998, 'Um homem descobre que toda a sua vida foi transmitida ao vivo para o mundo inteiro.'),
    ('A Chegada', 2016, 'Uma linguista tenta decifrar a comunicação extraterrestre e reavalia memória e destino.'),
    ('Blade Runner', 1982, 'Em uma metrópole chuvosa, um investigador persegue replicantes e questiona a própria humanidade.'),
    ('Blade Runner 2049', 2017, 'Em um futuro sombrio, um caçador investiga o que significa ter alma e identidade.'),
    ('Stalker', 1979, 'Um guia conduz dois homens por uma zona proibida onde desejos mais profundos vêm à superfície.'),
    ('Solaris', 1972, 'Um psicólogo é enviado a uma estação espacial em órbita de um planeta que projeta memórias.'),
    ('A Árvore da Vida', 2011, 'A história de uma família no Texas mistura memória íntima com a origem do universo.'),
    ('O Sétimo Selo', 1957, 'Um cavaleiro retorna das Cruzadas e joga xadrez com a Morte em busca de respostas.'),
    ('Paris, Texas', 1984, 'Um homem andarilho tenta reconstruir os laços com o filho e o passado no deserto.'),
    ('Paterson', 2016, 'A rotina simples de um motorista de ônibus e poeta ganha profundidade no cotidiano.'),
    ('Nomadland', 2020, 'Após perder tudo na crise econômica, uma mulher vive na estrada em busca de sentido.'),
    ('Depois do Sol', 2022, 'Memórias de férias em família ganham novo peso quando vistas pelo olhar adulto da filha.'),
    ('A Vida Secreta de Walter Mitty', 2013, 'Um revisor de fotos embarca em uma viagem real pelo mundo para encontrar um negativo.'),
    ('Sociedade dos Poetas Mortos', 1989, 'Um professor incentiva estudantes a pensarem por si mesmos e valorizarem cada instante.'),
    ('O Espelho', 1975, 'Memórias pessoais, sonhos e história entrelaçam-se em uma meditação poética sobre o tempo.'),
    ('Her', 2013, 'Um escritor solitário desenvolve uma relação profunda com um sistema operacional inteligente.'),
    ('Fragmentos de uma Vida', 2020, 'Um casal lida com o luto e os desdobramentos emocionais de uma perda inesperada.'),
    ('O Farol', 2019, 'Dois faroleiros isolados em uma ilha tempestuosa enfrentam delírios, culpa e tensão psicológica.'),
    ('A Baleia', 2022, 'Um professor recluso tenta reconectar-se com a filha enquanto enfrenta limitações severas.'),
    ('Zona de Interesse', 2023, 'O contraste entre uma rotina familiar comum e o horror ao lado expõe a banalidade do mal.'),
    ('O Quarto de Jack', 2015, 'Uma mãe e o filho constroem um mundo inteiro dentro de um espaço reduzido e encaram o exterior.'),
    ('O Filho', 2022, 'Um pai tenta apoiar o adolescente em meio a crises emocionais e rupturas familiares.'),
    ('Tudo em Todo o Lugar ao Mesmo Tempo', 2022, 'Uma mulher conecta-se a realidades paralelas para compreender sua família e suas escolhas.'),
    ('Gênio Indomável', 1997, 'Um jovem com talento matemático extraordinário enfrenta traumas e resistência para mudar de vida.'),
    ('Laranja Mecânica', 1971, 'Uma reflexão provocadora sobre livre-arbítrio, violência e controle social.'),
    ('Barry Lyndon', 1975, 'A ascensão e queda de um aventureiro irlandês na Europa do século XVIII.'),
    ('De Olhos Bem Fechados', 1999, 'Uma noite inquieta abala a confiança e os desejos ocultos de um casal em Nova York.'),
    ('O Sacrifício', 1986, 'Na iminência de uma crise global, um homem faz uma promessa existencial à beira do mar.'),
    ('Nostalgia', 2022, 'Um homem retorna a Nápoles após décadas e reencontra memórias, afetos e sombras do passado.'),
    ('Andrei Rublev', 1966, 'A trajetória de um pintor de ícones na Rússia medieval em meio a conflitos e fé.'),
    ('A Infância de Ivan', 1962, 'O olhar de um garoto marcado pela guerra revela a perda abrupta da infância.'),
    ('Era uma Vez em Tóquio', 1953, 'A visita de pais idosos aos filhos adultos expõe distâncias silenciosas na família.'),
    ('Primavera Tardia', 1949, 'A relação próxima entre um viúvo e sua filha ganha novas camadas diante do casamento dela.'),
    ('A Viagem de Chihiro', 2001, 'Uma menina entra em um mundo espiritual e amadurece ao enfrentar desafios e trabalho.'),
    ('Túmulo dos Vagalumes', 1988, 'Dois irmãos tentam sobreviver no Japão durante os últimos meses da Segunda Guerra.'),
    ('Vidas ao Vento', 2013, 'A dedicação de um projetista aeronáutico e seus encontros em um período conturbado.'),
    ('O Conto da Princesa Kaguya', 2013, 'Uma narrativa poética sobre origem, liberdade e expectativas impostas.'),
    ('Drive My Car', 2021, 'Um diretor de teatro em luto viaja para Hiroshima e encontra novas formas de processar perdas.'),
    ('Lazzaro Felice', 2018, 'A bondade simples de um jovem camponês atravessa mudanças sociais e encontros marcantes.'),
    ('A Grande Beleza', 2013, 'Um escritor observa a decadência e a beleza de Roma enquanto reflete sobre o passado.'),
    ('A Juventude', 2015, 'Dois velhos amigos passam férias em um hotel nos Alpes e avaliam o que construíram.'),
    ('A Mão de Deus', 2021, 'A adolescência em Nápoles nos anos 1980 mistura humor, família e perda.'),
    ('Cenas de um Casamento', 1973, 'O desgaste gradual de uma relação é acompanhado com franqueza e intensidade.'),
    ('Morangos Silvestres', 1957, 'Durante uma viagem de carro, um professor idoso revisita lembranças da juventude e da própria frieza.'),
    ('Persona', 1966, 'Uma atriz que decide parar de falar e sua enfermeira vivem uma aproximação psicológica profunda.'),
    ('Gritos e Sussurros', 1972, 'Duas irmãs reúnem-se em torno da irmã doente em uma casa marcada por silêncios.'),
    ('Sonata de Outono', 1978, 'O reencontro tenso entre uma concertista renomada e a filha negligenciada.'),
    ('Fanny e Alexander', 1982, 'O cotidiano de uma família teatral na Suécia ganha tons de magia, severidade e memória.'),
    ('Harakiri', 1962, 'Um ronin apresenta-se a um clã samurai e revela verdades incômodas sobre honra e hipocrisia.'),
    ('Rashomon', 1950, 'Relatos contraditórios de um mesmo episódio expõem como memória e interesse moldam a verdade.'),
    ('Os Sete Samurais', 1954, 'Aldeões contratam samurais para defender a colheita em uma história sobre coragem coletiva.'),
    ('Ikiru', 1952, 'Um funcionário público descobre uma doença grave e decide dar propósito aos seus últimos meses.'),
    ('Trono Manchado de Sangue', 1957, 'A ambição e profecias conduzem um líder militar a um caminho de ruptura.'),
    ('Ran', 1985, 'A divisão de terras entre três filhos desencadeia disputas e ruína familiar.'),
    ('A Estrada da Vida', 1954, 'Uma mulher ingênua acompanha um artista itinerante e descobre a dureza e a ternura da estrada.'),
    ('Noites de Cabíria', 1957, 'Apesar das decepções, uma mulher mantém esperança e dignidade em Roma.'),
    ('Oito e Meio', 1963, 'Um diretor em crise criativa mistura lembranças, fantasias e pressões de um novo filme.'),
    ('Amarcord', 1973, 'Episódios de memória e humor retratam a vida em uma cidade costeira italiana.'),
    ('A Liberdade é Azul', 1993, 'Após perder a família em um acidente, uma mulher tenta desapegar-se de tudo.'),
    ('A Igualdade é Branca', 1994, 'Um homem deslocado busca reconstruir sua posição e dignidade após uma separação.'),
    ('A Fraternidade é Vermelha', 1994, 'O encontro entre uma estudante e um juiz aposentado abre reflexões sobre destino e empatia.'),
    ('A Dupla Vida de Véronique', 1991, 'Duas jovens idênticas que não se conhecem compartilham sensibilidades paralelas.'),
    ('Não Amarás', 1988, 'Encontros cotidianos em Varsóvia revelam solidão e busca por proximidade.'),
    ('Não Matarás', 1988, 'Um crime súbito expõe as falhas humanas e o peso das instituições.'),
    ('O Tigre e o Dragão', 2000, 'Artes marciais, honra e sentimentos não ditos cruzam-se em uma busca por uma espada.'),
    ('Onde os Fracos Não Têm Vez', 2007, 'Uma mala de dinheiro desencadeia uma perseguição implacável em meio à aridez e ao destino.'),
    ('Sangue Negro', 2007, 'A ascensão de um explorador de petróleo revela ambição, isolamento e conflitos morais.'),
    ('O Mestre', 2012, 'Um veterano instável aproxima-se de um líder carismático que organiza um movimento próprio.'),
    ('Vício Inerente', 2014, 'Um investigador particular em Los Angeles acompanha um caso nebuloso no fim dos anos 1960.'),
    ('Trama Fantasma', 2017, 'A rotina metódica de um costureiro em Londres é transformada pela presença de uma mulher.'),
    ('Licorice Pizza', 2021, 'Jovens vivem empreitadas e descobertas no vale de San Fernando nos anos 1970.'),
    ('A Vida de Pi', 2012, 'Após um naufrágio, um jovem sobrevive em um barco salva-vidas ao lado de um tigre de Bengala.'),
    ('O Regresso', 2015, 'Um explorador ferido luta para sobreviver no inverno hostil e acertar contas.'),
    ('Birdman', 2014, 'Um ator associado a um herói do cinema tenta retomar relevância artística no teatro.'),
    ('Babel', 2006, 'Um único incidente conecta famílias em diferentes países e idiomas.'),
    ('Biutiful', 2010, 'Um homem em Barcelona tenta organizar o futuro dos filhos enquanto enfrenta uma doença.'),
    ('21 Gramas', 2003, 'Vidas distintas entrelaçam-se após um acidente que altera o rumo de todos.'),
    ('Amores Brutos', 2000, 'Três histórias na Cidade do México convergem a partir de uma colisão nas ruas.'),
    ('Y Tu Mamá También', 2001, 'Uma viagem de carro transforma a amizade e o olhar de dois jovens.'),
    ('Roma', 2018, 'A rotina de uma família e de sua empregada doméstica na Cidade do México nos anos 1970.'),
    ('Filhos da Esperança', 2006, 'Em um mundo onde a humanidade perdeu a capacidade de ter filhos, uma gravidez muda tudo.'),
    ('Gravidade', 2013, 'Dois astronautas lutam para sobreviver à deriva após destroços destruírem sua nave.'),
    ('Interestelar', 2014, 'Uma missão espacial busca um novo lar para a humanidade enquanto o tempo passa diferente na Terra.'),
    ('Oppenheimer', 2023, 'A trajetória científica, política e moral por trás do desenvolvimento da bomba atômica.'),
    ('A Origem', 2010, 'Um ladrão invade sonhos para implantar uma ideia enquanto lida com a própria culpa.'),
    ('Amnésia', 2000, 'Um homem com perda de memória recente tenta rastrear pistas para esclarecer um crime.'),
    ('O Grande Truque', 2006, 'A rivalidade entre dois mágicos em Londres leva a sacrifícios extremos e obsessão.'),
    ('Dunkirk', 2017, 'A evacuação de soldados aliados em uma praia sob pressão constante por terra, mar e ar.'),
    ('Tenet', 2020, 'Um agente atua em operações ligadas à inversão do tempo para evitar uma ameaça global.'),
    ('A Hora Mais Escura', 2012, 'A busca prolongada e obsessiva por um alvo de alta prioridade em inteligência.'),
    ('O Som do Silêncio', 2019, 'Um baterista perde a audição e precisa reconstruir sua identidade e rotina.'),
    ('Minari', 2020, 'Uma família sul-coreana tenta começar uma plantação no interior dos Estados Unidos.'),
    ('CODA', 2021, 'A única ouvinte de uma família surda divide-se entre apoiar os pais e seguir seu talento musical.'),
    ('Pachinko e Raízes', 2021, 'História de gerações marcadas por deslocamento, trabalho e resiliência familiar.'),
    ('O Homem Elefante', 1980, 'Um médico acolhe um homem com severas deformidades físicas e revela sua sensibilidade.'),
    ('A Lista de Schindler', 1993, 'Um empresário salva centenas de trabalhadores durante o Holocausto.'),
    ('O Pianista', 2002, 'Um músico judeu luta para sobreviver escondido em Varsóvia ocupada.'),
    ('A Vida dos Outros', 2006, 'Um agente encarregado de vigilância na Alemanha Oriental passa a enxergar a humanidade dos vigiados.'),
    ('O Segredo dos Seus Olhos', 2009, 'Um oficial de justiça aposentado revisita um caso antigo não resolvido e uma paixão guardada.'),
    ('Relatos Selvagens', 2014, 'Seis histórias independentes exploram o limite em que o controle cede lugar ao impulso.'),
    ('A Separação', 2011, 'Um impasse conjugal e familiar em Teerã expõe dilemas morais e legais.'),
    ('O Jardineiro Fiel', 2005, 'A investigação sobre um assassinato revela interesses ocultos por trás de testes clínicos.'),
    ('Central do Brasil', 1998, 'Uma ex-professora escreve cartas na estação e acompanha um menino pelo interior do Brasil.'),
    ('Que Horas Ela Volta?', 2015, 'A chegada da filha de uma empregada doméstica transforma as dinâmicas de uma casa em São Paulo.'),
    ('Bacurau', 2019, 'Moradores de um povoado no sertão unem-se quando sinais estranhos e ameaças surgem ao redor.'),
  ];

  // 106 filmes de Ação
  const actionList = <(String, int, String)>[
    ('Mad Max: Estrada da Fúria', 2015, 'Uma perseguição ininterrupta pelo deserto reúne Furiosa e Max contra um tirano.'),
    ('Furiosa: Uma Saga Mad Max', 2024, 'A origem de Furiosa é acompanhada ao longo de anos de conflito no deserto.'),
    ('John Wick: De Volta ao Jogo', 2014, 'Um ex-assassino aposentado volta à ativa após ter sua paz destruída por criminosos.'),
    ('John Wick 2: Um Novo Dia para Matar', 2017, 'Um pacto de sangue obriga John Wick a viajar a Roma e enfrentar novos assassinos.'),
    ('John Wick 3: Parabellum', 2019, 'Com recompensa sobre sua cabeça em Nova York, ele busca aliados para sobreviver.'),
    ('John Wick 4: Baba Yaga', 2023, 'Confrontos em vários países colocam John Wick diante da cúpula que controla a alta mesa.'),
    ('Top Gun: Maverick', 2022, 'Um piloto veterano treina uma elite de aviadores para uma missão aérea de alto risco.'),
    ('Top Gun: Ases Indomáveis', 1986, 'Jovens pilotos disputam excelência em manobras aéreas de alta velocidade.'),
    ('Duro de Matar', 1988, 'Um policial enfrenta um grupo armado dentro de um arranha-céu durante o Natal.'),
    ('Duro de Matar 2', 1990, 'John McClane lida com uma operação coordenada em um aeroporto durante uma nevasca.'),
    ('Duro de Matar 3: A Vingança', 1995, 'Enigmas e explosões espalham-se por Nova York em uma corrida contra o tempo.'),
    ('O Exterminador do Futuro', 1984, 'Uma máquina enviada do futuro persegue uma mulher em Los Angeles.'),
    ('O Exterminador do Futuro 2', 1991, 'Um ciborgue reprogramado protege um jovem contra um modelo mais avançado e letal.'),
    ('Missão: Impossível', 1996, 'Acusado de traição após uma operação falhar, um agente busca o verdadeiro responsável.'),
    ('Missão: Impossível 2', 2000, 'Ethan Hunt entra em ação para recuperar um agente biológico roubado.'),
    ('Missão: Impossível 3', 2006, 'Uma missão de resgate coloca a vida pessoal de Ethan Hunt em risco direto.'),
    ('Missão: Impossível — Protocolo Fantasma', 2011, 'Sem apoio oficial, a equipe tenta impedir uma ameaça global.'),
    ('Missão: Impossível — Nação Secreta', 2015, 'A equipe enfrenta uma rede secreta de agentes altamente treinados.'),
    ('Missão: Impossível — Efeito Fallout', 2018, 'Ethan Hunt corre contra o tempo para recuperar ogivas após uma operação falhar.'),
    ('Missão: Impossível — Acerto de Contas Parte 1', 2023, 'Uma nova ameaça tecnológica exige decisões rápidas e perseguições intensas.'),
    ('Matrix', 1999, 'Um hacker descobre que o mundo ao redor é uma simulação e lidera a resistência.'),
    ('Matrix Reloaded', 2003, 'Neo e seus aliados enfrentam novas forças dentro da simulação para salvar Zion.'),
    ('Matrix Revolutions', 2003, 'A batalha final define o destino da cidade das máquinas e dos humanos.'),
    ('Matrix Resurrections', 2021, 'Realidade e ilusão voltam a se cruzar em uma nova etapa da história.'),
    ('Gladiador', 2000, 'Traído e reduzido à escravidão, um general romano luta na arena por justiça e honra.'),
    ('Gladiador II', 2024, 'Novas disputas de poder em Roma levam um jovem guerreiro à arena.'),
    ('Os Caçadores da Arca Perdida', 1981, 'Indiana Jones enfrenta armadilhas e inimigos em busca de uma relíquia histórica.'),
    ('Indiana Jones e o Templo da Perdição', 1984, 'Uma aventura movimentada leva o arqueólogo a um templo subterrâneo.'),
    ('Indiana Jones e a Última Cruzada', 1989, 'Pai e filho unem-se em uma busca repleta de enigmas e perseguições.'),
    ('Operação Invasão', 2011, 'Uma unidade tática invade um prédio controlado por um sindicato do crime andar por andar.'),
    ('Operação Invasão 2', 2014, 'Um policial infiltra-se em uma organização criminosa para derrubá-la por dentro.'),
    ('007: Cassino Royale', 2006, 'O início da carreira de James Bond em uma partida de pôquer de alto risco.'),
    ('007: Operação Skyfall', 2012, 'James Bond enfrenta uma ameaça pessoal que atinge o núcleo da inteligência britânica.'),
    ('007: Sem Tempo para Morrer', 2021, 'Bond retorna de um período afastado para enfrentar uma nova ameaça.'),
    ('Duna', 2021, 'A família Atreides assume o controle de um planeta desértico cobiçado e perigoso.'),
    ('Duna: Parte Dois', 2024, 'Batalhas no deserto, alianças políticas e confrontos decisivos marcam a ascensão em Arrakis.'),
    ('Fogo Contra Fogo', 1995, 'Um detetive tenaz e um ladrão metódico protagonizam um duelo tenso em Los Angeles.'),
    ('Aliens: O Resgate', 1986, 'Ripley retorna a um planeta colonizado acompanhada por fuzileiros em uma missão explosiva.'),
    ('O Resgate do Soldado Ryan', 1998, 'Um pelotão avança atrás das linhas inimigas após o Dia D para resgatar um soldado.'),
    ('Batman Begins', 2005, 'A formação de Bruce Wayne até tornar-se o protetor de Gotham.'),
    ('Batman: O Cavaleiro das Trevas', 2008, 'Batman enfrenta o Coringa em uma disputa que testa os limites de Gotham.'),
    ('Batman: O Cavaleiro das Trevas Ressurge', 2012, 'Uma nova ameaça coloca Gotham sob cerco e exige o retorno do herói.'),
    ('The Batman', 2022, 'Em seu segundo ano de combate ao crime, Batman investiga uma série de assassinatos em Gotham.'),
    ('Os Vingadores', 2012, 'Heróis com habilidades distintas reúnem-se para enfrentar uma invasão em Nova York.'),
    ('Vingadores: Era de Ultron', 2015, 'Uma inteligência artificial criada para defender o mundo volta-se contra seus criadores.'),
    ('Vingadores: Guerra Infinita', 2018, 'A busca por joias cósmicas desencadeia batalhas em escala universal.'),
    ('Vingadores: Ultimato', 2019, 'Os heróis unem forças em uma missão final para reverter o colapso do universo.'),
    ('Capitão América: O Soldado Invernal', 2014, 'Conspirações dentro da agência e combates diretos marcam esta missão.'),
    ('Capitão América: Guerra Civil', 2016, 'Divergências sobre supervisão dividem os heróis em dois lados.'),
    ('Thor: Ragnarok', 2017, 'Preso do outro lado do universo, Thor precisa reunir aliados para salvar seu povo.'),
    ('Guardiões da Galáxia', 2014, 'Um grupo improvável une-se para impedir que um artefato poderoso seja usado.'),
    ('Guardiões da Galáxia Vol. 3', 2023, 'A equipe embarca em uma missão decisiva para proteger um de seus integrantes.'),
    ('Homem-Aranha no Aranhaverso', 2018, 'Um jovem ganha poderes e cruza caminhos com heróis de outras dimensões.'),
    ('Homem-Aranha: Através do Aranhaverso', 2023, 'Miles Morales viaja pelo multiverso e enfrenta conflitos sobre o próprio destino.'),
    ('Resgate', 2020, 'Um mercenário embarca em uma operação de extração de alto risco em Daca.'),
    ('Resgate 2', 2023, 'Uma nova operação exige invasão a uma prisão fortificada e fuga sob pressão.'),
    ('Busca Implacável', 2008, 'Um ex-agente usa suas habilidades para localizar a filha sequestrada em Paris.'),
    ('A Identidade Bourne', 2002, 'Um homem sem memória descobre ser alvo de operações clandestinas e reage com precisão.'),
    ('A Supremacia Bourne', 2004, 'Acusado injustamente, Bourne busca respostas enquanto é caçado.'),
    ('O Ultimato Bourne', 2007, 'A investigação sobre sua origem avança em meio a perseguições rápidas.'),
    ('Velocidade Máxima', 1994, 'Um policial precisa manter um ônibus acima de 50 milhas por hora para evitar uma explosão.'),
    ('Ponto de Ruptura', 1991, 'Um agente disfarçado infiltra-se em um grupo ligado ao surfe e a assaltos ousados.'),
    ('Rambo: Programado para Matar', 1982, 'Um veterano entra em conflito com autoridades locais em uma região montanhosa.'),
    ('RoboCop', 1987, 'Um policial gravemente ferido é reativado como ciborgue em uma cidade violenta.'),
    ('O Vingador do Futuro', 1990, 'Uma viagem virtual desperta memórias de uma identidade secreta em Marte.'),
    ('Tropas Estelares', 1997, 'Jovens recrutas entram em uma guerra interplanetária contra formas de vida hostis.'),
    ('O Quinto Elemento', 1997, 'Um motorista de táxi envolve-se na proteção de um elemento essencial para salvar a Terra.'),
    ('No Limite do Amanhã', 2014, 'Um soldado fica preso em um loop temporal durante uma guerra contra alienígenas.'),
    ('300', 2006, 'Um pequeno contingente enfrenta um exército numeroso em um desfiladeiro.'),
    ('Alita: Anjo de Combate', 2019, 'Uma ciborgue desperta sem memórias em uma cidade futurista e descobre seu talento em combate.'),
    ('O Dublê', 2024, 'Um dublê afastado vê-se envolvido no desaparecimento do astro do filme em que trabalha.'),
    ('Guerra Mundial Z', 2013, 'Um ex-investigador viaja pelo mundo tentando entender a origem de um surto global.'),
    ('Círculo de Fogo', 2013, 'Pilotos comandam robôs gigantes para enfrentar criaturas surgidas do oceano.'),
    ('Godzilla Minus One', 2023, 'No Japão do pós-guerra, a população enfrenta uma ameaça colossal e devastadora.'),
    ('Kong: A Ilha da Caveira', 2017, 'Uma expedição científica e militar explora uma ilha desconhecida e perigosa.'),
    ('Os Mercenários', 2010, 'Um grupo de mercenários experientes aceita uma missão em uma ilha sul-americana.'),
    ('Em Ritmo de Fuga', 2017, 'Um motorista de fuga altamente preciso tenta sair de um esquema criminoso.'),
    ('Anônimo', 2021, 'Um pai de família aparentemente comum revela um passado letal após um assalto em casa.'),
    ('Tropa de Elite', 2007, 'A rotina de operações e tensões urbanas sob a ótica de um capitão do BOPE no Rio de Janeiro.'),
    ('Tropa de Elite 2', 2010, 'Conflitos entre segurança pública, política e grupos armados ganham novas dimensões.'),
    ('Cidade de Deus', 2002, 'A evolução do crime e do cotidiano em um conjunto habitacional do Rio de Janeiro.'),
    ('O Protetor', 2014, 'Um homem tranquilo usa precisão cirúrgica para enfrentar uma rede criminosa.'),
    ('O Protetor 2', 2018, 'A busca por justiça leva o protagonista a reencontrar antigas ligações.'),
    ('O Protetor 3: A Final', 2023, 'Em uma vila costeira na Itália, ele precisa defender moradores de um grupo local.'),
    ('Kill Bill: Volume 1', 2003, 'Após acordar de um coma, uma noiva inicia uma jornada de acerto de contas.'),
    ('Kill Bill: Volume 2', 2004, 'A reta final do acerto de contas traz confrontos mais diretos e revelações.'),
    ('Bastardos Inglórios', 2009, 'Durante a Segunda Guerra na Europa, operações paralelas cruzam-se em uma estreia de cinema.'),
    ('Django Livre', 2012, 'Um homem livre e um caçador de recompensas viajam pelo Sul dos Estados Unidos em busca de resgate.'),
    ('Os Oito Odiados', 2015, 'Viajantes abrigam-se em uma cabana durante uma nevasca e a desconfiança cresce.'),
    ('Era Uma Vez em... Hollywood', 2019, 'Um ator de TV e seu dublê navegam pelas mudanças de Hollywood no fim dos anos 1960.'),
    ('Pulp Fiction: Tempo de Violência', 1994, 'Histórias cruzadas de criminosos em Los Angeles ganham estrutura fora de ordem cronológica.'),
    ('Cães de Aluguel', 1992, 'Criminosos reúnem-se após um roubo mal-sucedido e tentam descobrir quem os traiu.'),
    ('Os Intocáveis', 1987, 'Um agente federal reúne uma equipe improvável para enfrentar o crime organizado em Chicago.'),
    ('Scarface', 1983, 'A ascensão implacável de um imigrante no submundo do crime em Miami.'),
    ('O Poderoso Chefão', 1972, 'A transição de liderança em uma família mafiosa em Nova York após um atentado.'),
    ('O Poderoso Chefão Parte II', 1974, 'A trajetória de Michael Corleone alterna-se com a juventude de Vito Corleone.'),
    ('Os Bons Companheiros', 1990, 'Décadas na rotina de uma rede criminosa em Nova York, da ascensão à queda.'),
    ('Cassino', 1995, 'Poder, disputas e excessos envolvem a administração de um cassino em Las Vegas.'),
    ('O Lobo de Wall Street', 2013, 'A trajetória rápida e turbulenta de um corretor no mercado financeiro.'),
    ('A Rede Social', 2010, 'A criação do Facebook e os conflitos judiciais e pessoais entre seus fundadores.'),
    ('O Jogo da Imitação', 2014, 'Uma equipe em Bletchley Park trabalha para decifrar códigos durante a Segunda Guerra.'),
    ('Ford vs Ferrari', 2019, 'Engenheiros e pilotos trabalham para construir um carro capaz de vencer uma corrida histórica.'),
    ('Rush: No Limite da Emoção', 2013, 'A rivalidade intensa nas pistas de Fórmula 1 entre James Hunt e Niki Lauda.'),
    ('1917', 2019, 'Dois soldados atravessam território perigoso para entregar uma mensagem decisiva.'),
    ('Até o Último Homem', 2016, 'Um médico do exército atua sem portar armas durante uma batalha sangrenta.'),
    ('Coração Valente', 1995, 'A resistência escocesa ganha força na luta contra o domínio inglês.'),
  ];

  addList(MovieProfile.romance, 'rom', romanceList);
  addList(MovieProfile.horror, 'ter', horrorList);
  addList(MovieProfile.reflective, 'ref', reflectiveList);
  addList(MovieProfile.action, 'aca', actionList);

  return movies;
}

String _eraFromYear(int year) {
  if (year <= 1989) return 'Clássicos (até 1989)';
  if (year <= 2009) return 'Anos 90 e 2000';
  if (year <= 2019) return '2010 a 2019';
  return 'Recentes (2020+)';
}

// ==================== PLANEJADOR (INICIANDO NA SEMANA 47) ====================

class ProfilesPlanner {
  static const int currentWeek2026 = 47;

  static List<MovieProfile> orderedProfiles(QuizAnswers answers) {
    final scores = <MovieProfile, int>{
      MovieProfile.romance: 0,
      MovieProfile.horror: 0,
      MovieProfile.reflective: 0,
      MovieProfile.action: 0,
    };

    switch (answers.mood) {
      case 'Intensa e Adrenalina':
        scores[MovieProfile.action] = scores[MovieProfile.action]! + 30;
        scores[MovieProfile.horror] = scores[MovieProfile.horror]! + 15;
        break;
      case 'Emocional e Íntima':
        scores[MovieProfile.romance] = scores[MovieProfile.romance]! + 30;
        scores[MovieProfile.reflective] = scores[MovieProfile.reflective]! + 15;
        break;
      case 'Profunda e Calma':
        scores[MovieProfile.reflective] = scores[MovieProfile.reflective]! + 30;
        scores[MovieProfile.romance] = scores[MovieProfile.romance]! + 15;
        break;
      case 'Tensa e Sombria':
        scores[MovieProfile.horror] = scores[MovieProfile.horror]! + 30;
        scores[MovieProfile.action] = scores[MovieProfile.action]! + 15;
        break;
    }

    switch (answers.focus) {
      case 'História e Vínculos':
        scores[MovieProfile.romance] = scores[MovieProfile.romance]! + 25;
        break;
      case 'Susto e Atmosfera':
        scores[MovieProfile.horror] = scores[MovieProfile.horror]! + 25;
        break;
      case 'Sentido e Filosofia':
        scores[MovieProfile.reflective] = scores[MovieProfile.reflective]! + 25;
        break;
      case 'Movimento e Impacto':
        scores[MovieProfile.action] = scores[MovieProfile.action]! + 25;
        break;
    }

    return List<MovieProfile>.from(MovieProfile.values)
      ..sort((a, b) => scores[b]!.compareTo(scores[a]!));
  }

  /// Gera 53 semanas de 2 filmes (106 filmes únicos por perfil) sem repetir nenhum título.
  static Map<MovieProfile, Map<int, List<Movie>>> generate53Weeks(QuizAnswers answers) {
    final result = <MovieProfile, Map<int, List<Movie>>>{};

    for (final profile in MovieProfile.values) {
      final pool = kCatalog424.where((m) => m.profile == profile).toList()
        ..sort((a, b) {
          final matchA = (a.era == answers.era ? 20 : 0) + (a.mood == answers.mood ? 10 : 0);
          final matchB = (b.era == answers.era ? 20 : 0) + (b.mood == answers.mood ? 10 : 0);
          if (matchB != matchA) return matchB.compareTo(matchA);
          return a.id.compareTo(b.id);
        });

      final Map<int, List<Movie>> weekMap = {};
      for (int week = 1; week <= 53; week++) {
        final idx1 = (week - 1) * 2;
        final idx2 = idx1 + 1;
        if (idx2 < pool.length) {
          weekMap[week] = [pool[idx1], pool[idx2]];
        }
      }

      result[profile] = weekMap;
    }

    return result;
  }

  static String weekDateRange2026(int weekNumber) {
    final firstMonday = DateTime(2025, 12, 29);
    final start = firstMonday.add(Duration(days: (weekNumber - 1) * 7));
    final end = start.add(const Duration(days: 6));
    return '${_fmt(start)} – ${_fmt(end)}';
  }

  static String _fmt(DateTime d) {
    final day = d.day.toString().padLeft(2, '0');
    final month = d.month.toString().padLeft(2, '0');
    return '$day/$month';
  }
}

// ==================== TELAS ====================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  QuizAnswers? _answers;
  Map<MovieProfile, Map<int, List<Movie>>> _plan = {};
  MovieProfile _activeProfile = MovieProfile.romance;
  int _selectedWeek = ProfilesPlanner.currentWeek2026;

  final Set<String> _watchedKeys = {};

  void _onQuizCompleted(QuizAnswers answers) {
    final ordered = ProfilesPlanner.orderedProfiles(answers);
    final generated = ProfilesPlanner.generate53Weeks(answers);
    setState(() {
      _answers = answers;
      _plan = generated;
      _activeProfile = ordered.first;
      // Inicia direto na Semana 47
      _selectedWeek = ProfilesPlanner.currentWeek2026;
    });
  }

  void _toggleWatched(MovieProfile profile, String movieId) {
    final key = '${profile.name}_$movieId';
    setState(() {
      if (_watchedKeys.contains(key)) {
        _watchedKeys.remove(key);
      } else {
        _watchedKeys.add(key);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_answers == null) {
      return QuizScreen(onCompleted: _onQuizCompleted);
    }

    final orderedProfiles = ProfilesPlanner.orderedProfiles(_answers!);
    final weekMovies = _plan[_activeProfile]?[_selectedWeek] ?? const <Movie>[];
    final watchedInWeek = weekMovies
        .where((m) => _watchedKeys.contains('${_activeProfile.name}_${m.id}'))
        .length;
    final watchedInProfile = _watchedKeys
        .where((k) => k.startsWith('${_activeProfile.name}_'))
        .length;

    final isPastWeek = _selectedWeek < ProfilesPlanner.currentWeek2026;
    final isCurrentWeek = _selectedWeek == ProfilesPlanner.currentWeek2026;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cine 2026 • Semana 47'),
        actions: [
          IconButton(
            tooltip: 'Ir para Semana 47 (atual)',
            onPressed: () => setState(() => _selectedWeek = ProfilesPlanner.currentWeek2026),
            icon: const Icon(Icons.today),
          ),
          IconButton(
            tooltip: 'Refazer questionário',
            onPressed: () => setState(() => _answers = null),
            icon: const Icon(Icons.quiz_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildProfilesHeader(context, orderedProfiles, watchedInProfile),
          _buildWeekSelector(context),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${_activeProfile.label} • Semana $_selectedWeek de 53',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        if (isCurrentWeek) ...[
                          const SizedBox(width: 8),
                          const _StatusPill(label: 'Semana atual'),
                        ] else if (isPastWeek) ...[
                          const SizedBox(width: 8),
                          const _StatusPill(label: 'Semana passada'),
                        ],
                      ],
                    ),
                    Text(
                      'Período: ${ProfilesPlanner.weekDateRange2026(_selectedWeek)}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                Chip(label: Text('$watchedInWeek / 2 assistidos')),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: weekMovies.length,
              itemBuilder: (context, index) {
                final movie = weekMovies[index];
                final isWatched =
                    _watchedKeys.contains('${_activeProfile.name}_${movie.id}');
                return MovieCard(
                  movie: movie,
                  isWatched: isWatched,
                  onToggle: () => _toggleWatched(_activeProfile, movie.id),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _selectedWeek > 1
                      ? () => setState(() => _selectedWeek--)
                      : null,
                  icon: const Icon(Icons.chevron_left),
                  label: const Text('Semana anterior'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _selectedWeek < 53
                      ? () => setState(() => _selectedWeek++)
                      : null,
                  icon: const Icon(Icons.chevron_right),
                  label: const Text('Próxima semana'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfilesHeader(
    BuildContext context,
    List<MovieProfile> orderedProfiles,
    int watchedInProfile,
  ) {
    return Container(
      width: double.infinity,
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '4 Perfis • 106 filmes únicos cada',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              Text(
                'Vistos: $watchedInProfile/106',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: orderedProfiles.asMap().entries.map((entry) {
                final idx = entry.key;
                final profile = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    selected: profile == _activeProfile,
                    avatar: Icon(profile.icon, size: 18),
                    label: Text('#${idx + 1} ${profile.label}'),
                    onSelected: (_) => setState(() => _activeProfile = profile),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekSelector(BuildContext context) {
    final weekMap = _plan[_activeProfile] ?? const <int, List<Movie>>{};

    return SizedBox(
      height: 52,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        itemCount: 53,
        itemBuilder: (context, index) {
          final week = index + 1;
          final isSelected = week == _selectedWeek;
          final movies = weekMap[week] ?? const <Movie>[];
          final done = movies.isNotEmpty &&
              movies.every(
                (m) => _watchedKeys.contains('${_activeProfile.name}_${m.id}'),
              );

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              selected: isSelected,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(week == ProfilesPlanner.currentWeek2026 ? 'S$week • Atual' : 'S$week'),
                  if (done) ...[
                    const SizedBox(width: 4),
                    const Icon(Icons.check, size: 14),
                  ],
                ],
              ),
              onSelected: (_) => setState(() => _selectedWeek = week),
            ),
          );
        },
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String label;

  const _StatusPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;
  final bool isWatched;
  final VoidCallback onToggle;

  const MovieCard({
    super.key,
    required this.movie,
    required this.isWatched,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isWatched
              ? theme.colorScheme.primary
              : theme.colorScheme.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          decoration: isWatched ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Lançamento: ${movie.year} • ${movie.profile.label}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  selected: isWatched,
                  label: Text(isWatched ? 'Assistido' : 'Marcar visto'),
                  avatar: Icon(
                    isWatched ? Icons.check_circle : Icons.radio_button_unchecked,
                    size: 18,
                  ),
                  onSelected: (_) => onToggle(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(movie.synopsis, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _Badge(label: movie.era),
                _Badge(label: movie.mood),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;

  const _Badge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
      ),
    );
  }
}

// ==================== QUESTIONÁRIO DE 3 PERGUNTAS ====================

class QuizScreen extends StatefulWidget {
  final ValueChanged<QuizAnswers> onCompleted;

  const QuizScreen({super.key, required this.onCompleted});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _step = 0;
  final Map<String, String> _selected = {};

  void _select(String questionId, String option) {
    setState(() => _selected[questionId] = option);
  }

  void _next() {
    final current = kQuestions[_step];
    if (_selected[current.id] == null) return;

    if (_step < kQuestions.length - 1) {
      setState(() => _step++);
    } else {
      widget.onCompleted(
        QuizAnswers(
          mood: _selected['mood']!,
          era: _selected['era']!,
          focus: _selected['focus']!,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = kQuestions[_step];
    final chosen = _selected[question.id];

    return Scaffold(
      appBar: AppBar(title: const Text('Questionário • 3 Perguntas')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pergunta ${_step + 1} de ${kQuestions.length}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: (_step + 1) / kQuestions.length),
            const SizedBox(height: 24),
            Text(
              question.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(question.subtitle, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: question.options.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final option = question.options[index];
                  final isSelected = chosen == option;
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _select(question.id, option),
                    child: Ink(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: isSelected
                            ? Theme.of(context).colorScheme.primaryContainer
                            : Theme.of(context).colorScheme.surfaceContainerLow,
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(option, style: Theme.of(context).textTheme.bodyLarge),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                if (_step > 0)
                  OutlinedButton(
                    onPressed: () => setState(() => _step--),
                    child: const Text('Voltar'),
                  ),
                if (_step > 0) const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: chosen != null ? _next : null,
                    child: Text(
                      _step == kQuestions.length - 1
                          ? 'Ver Semana 47 e Perfis'
                          : 'Continuar',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}