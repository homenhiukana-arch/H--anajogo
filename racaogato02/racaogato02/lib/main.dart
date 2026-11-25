import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const GatoRotinaApp());
}

class GatoRotinaApp extends StatelessWidget {
  const GatoRotinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const verdeMenta = Color(0xFF43A047);
    const rosaChiclete = Color(0xFFFF69B4);
    const fundoRosaClaro = Color(0xFFFFF5F9);

    return MaterialApp(
      title: 'Rotina do Gatinho',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: fundoRosaClaro,
        colorScheme: ColorScheme.fromSeed(
          seedColor: verdeMenta,
          primary: verdeMenta,
          secondary: rosaChiclete,
          surface: Colors.white,
        ),
      ),
      home: const TelaRotinaGato(),
    );
  }
}

class SkinGato {
  final String id;
  final String rotulo;
  final Color corPelo;
  final Color corDetalhe;
  final Color corBorda;
  final Color corBigode;

  const SkinGato({
    required this.id,
    required this.rotulo,
    required this.corPelo,
    required this.corDetalhe,
    this.corBorda = Colors.transparent,
    this.corBigode = Colors.white,
  });

  static const List<SkinGato> opcoes = [
    SkinGato(
      id: 'frajola',
      rotulo: 'Frajola',
      corPelo: Color(0xFF263238),
      corDetalhe: Color(0xFFF5F5F5),
      corBigode: Colors.white,
    ),
    SkinGato(
      id: 'laranja',
      rotulo: 'Laranja',
      corPelo: Color(0xFFEF6C00),
      corDetalhe: Color(0xFFFFE0B2),
      corBigode: Colors.white,
    ),
    SkinGato(
      id: 'cinza',
      rotulo: 'Cinza',
      corPelo: Color(0xFF607D8B),
      corDetalhe: Color(0xFFECEFF1),
      corBigode: Colors.white,
    ),
    SkinGato(
      id: 'branco',
      rotulo: 'Branco',
      corPelo: Color(0xFFFFFFFF),
      corDetalhe: Color(0xFFF8BBD0),
      corBorda: Color(0xFF90A4AE),
      corBigode: Color(0xFF546E7A),
    ),
    SkinGato(
      id: 'caramelo',
      rotulo: 'Caramelo',
      corPelo: Color(0xFFD49A6A),
      corDetalhe: Color(0xFFFFF3E0),
      corBigode: Colors.white,
    ),
    SkinGato(
      id: 'chocolate',
      rotulo: 'Chocolate',
      corPelo: Color(0xFF5D4037),
      corDetalhe: Color(0xFFD7CCC8),
      corBigode: Colors.white,
    ),
  ];

  static SkinGato porId(String id) {
    return opcoes.firstWhere(
      (s) => s.id == id,
      orElse: () => opcoes.first,
    );
  }
}

class CadastroGatoControllers {
  final TextEditingController nomeController;
  final TextEditingController pesoController;
  final TextEditingController idadeController;
  String unidadeIdade; // 'anos' ou 'meses'
  String skinId;

  CadastroGatoControllers({
    required int indice,
    String pesoInicial = '4.0',
    String idadeInicial = '2',
    this.unidadeIdade = 'anos',
    String? skinInicial,
  })  : nomeController = TextEditingController(text: 'Gato ${indice + 1}'),
        pesoController = TextEditingController(text: pesoInicial),
        idadeController = TextEditingController(text: idadeInicial),
        skinId = skinInicial ??
            SkinGato.opcoes[indice % SkinGato.opcoes.length].id;

  void dispose() {
    nomeController.dispose();
    pesoController.dispose();
    idadeController.dispose();
  }
}

class PlanoIndividualGato {
  final String nome;
  final SkinGato skin;
  final double pesoKg;
  final String faseGato;
  final double racaoPorRefeicao;
  final double sachePorRefeicaoManhaNoite;
  final double totalRacaoDia;
  final double totalSacheDia;

  const PlanoIndividualGato({
    required this.nome,
    required this.skin,
    required this.pesoKg,
    required this.faseGato,
    required this.racaoPorRefeicao,
    required this.sachePorRefeicaoManhaNoite,
    required this.totalRacaoDia,
    required this.totalSacheDia,
  });
}

class PorcaoPorGatoRefeicao {
  final String nomeGato;
  final SkinGato skin;
  final double gramasRacao;
  final double gramasSache;

  const PorcaoPorGatoRefeicao({
    required this.nomeGato,
    required this.skin,
    required this.gramasRacao,
    required this.gramasSache,
  });
}

class RefeicaoGato {
  final String nome;
  final String horario;
  final double totalGramasRacao;
  final double totalGramasSache;
  final List<PorcaoPorGatoRefeicao> detalhesPorGato;

  const RefeicaoGato({
    required this.nome,
    required this.horario,
    required this.totalGramasRacao,
    required this.totalGramasSache,
    required this.detalhesPorGato,
  });
}

class TelaRotinaGato extends StatefulWidget {
  const TelaRotinaGato({super.key});

  @override
  State<TelaRotinaGato> createState() => _TelaRotinaGatoState();
}

class _TelaRotinaGatoState extends State<TelaRotinaGato> {
  static const int _maxGatos = 10;

  final List<CadastroGatoControllers> _gatosControllers = [];
  List<PlanoIndividualGato> _planosIndividuais = [];
  List<RefeicaoGato> _refeicoes = [];
  double _totalRacaoGrupoDia = 0;
  double _totalSacheGrupoDia = 0;
  String? _mensagemErro;

  static const Color verdeEscuro = Color(0xFF2E7D32);
  static const Color verdeClaro = Color(0xFFE8F5E9);
  static const Color rosaEscuro = Color(0xFFC2185B);
  static const Color rosaClaro = Color(0xFFFCE4EC);

  @override
  void initState() {
    super.initState();
    _gatosControllers.add(
      CadastroGatoControllers(
        indice: 0,
        pesoInicial: '4.0',
        idadeInicial: '2',
        skinInicial: 'frajola',
      ),
    );
    _gerarRotina();
  }

  @override
  void dispose() {
    for (final item in _gatosControllers) {
      item.dispose();
    }
    super.dispose();
  }

  void _alterarQuantidadeGatos(int novaQuantidade) {
    if (novaQuantidade < 1 || novaQuantidade > _maxGatos) return;

    setState(() {
      if (novaQuantidade > _gatosControllers.length) {
        while (_gatosControllers.length < novaQuantidade) {
          final int novoIndice = _gatosControllers.length;
          _gatosControllers.add(
            CadastroGatoControllers(
              indice: novoIndice,
              pesoInicial: '3.5',
              idadeInicial: '1',
            ),
          );
        }
      } else {
        while (_gatosControllers.length > novaQuantidade) {
          final removido = _gatosControllers.removeLast();
          removido.dispose();
        }
      }
    });

    _gerarRotina();
  }

  double _arredondarMeio(double valor) {
    return (valor * 2).round() / 2.0;
  }

  String _formatarGramas(double gramas) {
    if (gramas <= 0) return '0 g';
    if ((gramas - gramas.round()).abs() < 0.05) {
      return '${gramas.round()} g';
    }
    return '${gramas.toStringAsFixed(1)} g';
  }

  void _gerarRotina() {
    setState(() {
      _mensagemErro = null;
    });

    final List<PlanoIndividualGato> planos = [];

    // Média aproximada: ração seca ~ 3.6 kcal/g e sachê úmido ~ 0.85 kcal/g
    const double kcalPorGramaRacao = 3.6;
    const double kcalPorGramaSache = 0.85;

    for (int i = 0; i < _gatosControllers.length; i++) {
      final ctrl = _gatosControllers[i];
      final String nomeDigitado = ctrl.nomeController.text.trim();
      final String nomeGato =
          nomeDigitado.isEmpty ? 'Gato ${i + 1}' : nomeDigitado;
      final SkinGato skin = SkinGato.porId(ctrl.skinId);

      final String textoPeso =
          ctrl.pesoController.text.trim().replaceAll(',', '.');
      final String textoIdade =
          ctrl.idadeController.text.trim().replaceAll(',', '.');

      final double? pesoKg = double.tryParse(textoPeso);
      final double? idadeValor = double.tryParse(textoIdade);

      if (pesoKg == null || pesoKg <= 0.2 || pesoKg > 25) {
        setState(() {
          _mensagemErro =
              'Em "$nomeGato": digite um peso válido entre 0,3 kg e 25 kg.';
        });
        return;
      }

      if (idadeValor == null || idadeValor <= 0 || idadeValor > 300) {
        setState(() {
          _mensagemErro =
              'Em "$nomeGato": digite uma idade válida maior que zero.';
        });
        return;
      }

      final double idadeMeses =
          ctrl.unidadeIdade == 'anos' ? idadeValor * 12.0 : idadeValor;

      // Necessidade energética basal (RER = 70 * peso^0.75) * fator de fase
      final double rer = 70.0 * pow(pesoKg, 0.75).toDouble();
      String faseGato;
      double fatorFase;
      double proporcaoSache;

      if (idadeMeses < 4) {
        faseGato = 'Filhote (até 4 meses)';
        fatorFase = 2.5;
        proporcaoSache = 0.30;
      } else if (idadeMeses < 12) {
        faseGato = 'Filhote em crescimento (4 a 11 meses)';
        fatorFase = 1.8;
        proporcaoSache = 0.25;
      } else if (idadeMeses < 84) {
        faseGato = 'Gato adulto (1 a 7 anos)';
        fatorFase = 1.2;
        proporcaoSache = 0.22;
      } else {
        faseGato = 'Gato idoso (8+ anos)';
        fatorFase = 1.05;
        proporcaoSache = 0.28;
      }

      final double kcalDia = rer * fatorFase;
      final double kcalRacao = kcalDia * (1.0 - proporcaoSache);
      final double kcalSache = kcalDia * proporcaoSache;

      final double racaoPorRefeicao =
          _arredondarMeio((kcalRacao / kcalPorGramaRacao) / 4.0);
      // Sachê servido em 2 das 4 refeições (manhã e noite) para manter frescor
      final double sachePorRefeicaoManhaNoite =
          _arredondarMeio((kcalSache / kcalPorGramaSache) / 2.0);

      planos.add(
        PlanoIndividualGato(
          nome: nomeGato,
          skin: skin,
          pesoKg: pesoKg,
          faseGato: faseGato,
          racaoPorRefeicao: racaoPorRefeicao,
          sachePorRefeicaoManhaNoite: sachePorRefeicaoManhaNoite,
          totalRacaoDia: racaoPorRefeicao * 4.0,
          totalSacheDia: sachePorRefeicaoManhaNoite * 2.0,
        ),
      );
    }

    final List<String> horarios = ['07:30', '12:30', '18:00', '22:30'];
    final List<String> nomesRefeicoes = [
      '1ª Refeição (Manhã)',
      '2ª Refeição (Almoço)',
      '3ª Refeição (Tarde)',
      '4ª Refeição (Noite)',
    ];

    final List<RefeicaoGato> listaRefeicoes = [];
    double somaRacaoRefeicoes = 0;
    double somaSacheRefeicoes = 0;

    for (int r = 0; r < 4; r++) {
      final bool temSache = (r == 0 || r == 3);
      double totalRacaoEsta = 0;
      double totalSacheEsta = 0;
      final List<PorcaoPorGatoRefeicao> porGato = [];

      for (final plano in planos) {
        final double gRacao = plano.racaoPorRefeicao;
        final double gSache = temSache ? plano.sachePorRefeicaoManhaNoite : 0.0;

        totalRacaoEsta += gRacao;
        totalSacheEsta += gSache;

        porGato.add(
          PorcaoPorGatoRefeicao(
            nomeGato: plano.nome,
            skin: plano.skin,
            gramasRacao: gRacao,
            gramasSache: gSache,
          ),
        );
      }

      somaRacaoRefeicoes += totalRacaoEsta;
      somaSacheRefeicoes += totalSacheEsta;

      listaRefeicoes.add(
        RefeicaoGato(
          nome: nomesRefeicoes[r],
          horario: horarios[r],
          totalGramasRacao: totalRacaoEsta,
          totalGramasSache: totalSacheEsta,
          detalhesPorGato: porGato,
        ),
      );
    }

    setState(() {
      _planosIndividuais = planos;
      _refeicoes = listaRefeicoes;
      _totalRacaoGrupoDia = somaRacaoRefeicoes;
      _totalSacheGrupoDia = somaSacheRefeicoes;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: verdeClaro,
        title: Row(
          children: [
            SizedBox(
              width: 36,
              height: 36,
              child: CustomPaint(
                painter: DesenhoGatoPainter(skin: SkinGato.porId('frajola')),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Rotina do Gatinho',
              style: TextStyle(
                color: verdeEscuro,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned(
            top: 12,
            right: 12,
            child: Opacity(
              opacity: 0.22,
              child: SizedBox(
                width: 70,
                height: 70,
                child: CustomPaint(
                  painter: DesenhoPatinhaPainter(cor: rosaEscuro),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            right: 16,
            child: Opacity(
              opacity: 0.22,
              child: SizedBox(
                width: 76,
                height: 76,
                child: CustomPaint(
                  painter: DesenhoPatinhaPainter(cor: verdeEscuro),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _cartaoTopo(),
                const SizedBox(height: 16),
                _cartaoQuantidadeGatos(),
                const SizedBox(height: 12),
                for (int i = 0; i < _gatosControllers.length; i++) ...[
                  _cartaoFormularioGato(i),
                  const SizedBox(height: 12),
                ],
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _gerarRotina,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: rosaEscuro,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Criar rotina de alimentação',
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                if (_mensagemErro != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: rosaClaro,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: rosaEscuro),
                    ),
                    child: Text(
                      _mensagemErro!,
                      style: const TextStyle(
                        color: rosaEscuro,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
                if (_refeicoes.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  _cartaoResumoGeral(),
                  const SizedBox(height: 12),
                  for (final plano in _planosIndividuais)
                    _cartaoResumoIndividual(plano),
                  const SizedBox(height: 12),
                  for (final item in _refeicoes) _cartaoRefeicao(item),
                ],
                const SizedBox(height: 12),
                const Text(
                  'Dica: ajuste as quantidades conforme o rótulo da ração/sachê e a orientação do veterinário.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoTopo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [rosaClaro, verdeClaro],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: rosaEscuro.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 78,
            height: 78,
            child: CustomPaint(
              painter: DesenhoGatoPainter(skin: SkinGato.porId('laranja')),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '4 refeições diárias',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: rosaEscuro,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Dê um nome, escolha a cor do pelo e informe peso e idade de cada gatinho.',
                  style: TextStyle(fontSize: 13.5, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoQuantidadeGatos() {
    final int qtd = _gatosControllers.length;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: rosaEscuro.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quantidade de gatos',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: verdeEscuro,
                ),
              ),
              Text(
                qtd == 1 ? '1 gatinho cadastrado' : '$qtd gatinhos cadastrados',
                style: const TextStyle(fontSize: 12.5, color: Colors.black54),
              ),
            ],
          ),
          Row(
            children: [
              IconButton.filledTonal(
                onPressed:
                    qtd > 1 ? () => _alterarQuantidadeGatos(qtd - 1) : null,
                icon: const Icon(Icons.remove),
                style: IconButton.styleFrom(
                  backgroundColor: rosaClaro,
                  foregroundColor: rosaEscuro,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  '$qtd',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: verdeEscuro,
                  ),
                ),
              ),
              IconButton.filledTonal(
                onPressed: qtd < _maxGatos
                    ? () => _alterarQuantidadeGatos(qtd + 1)
                    : null,
                icon: const Icon(Icons.add),
                style: IconButton.styleFrom(
                  backgroundColor: verdeClaro,
                  foregroundColor: verdeEscuro,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cartaoFormularioGato(int indice) {
    final ctrl = _gatosControllers[indice];
    final SkinGato skinAtual = SkinGato.porId(ctrl.skinId);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: verdeEscuro.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: rosaClaro.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: CustomPaint(
                  painter: DesenhoGatoPainter(skin: skinAtual),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: ctrl.nomeController,
                  decoration: InputDecoration(
                    labelText: 'Nome do gato ${indice + 1}',
                    hintText: 'Ex: Mimi, Thor...',
                    isDense: true,
                    filled: true,
                    fillColor: Colors.grey.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Skin / cor do pelo:',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skin in SkinGato.opcoes)
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    setState(() => ctrl.skinId = skin.id);
                    _gerarRotina();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: ctrl.skinId == skin.id
                          ? verdeClaro
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: ctrl.skinId == skin.id
                            ? verdeEscuro
                            : Colors.grey.shade300,
                        width: ctrl.skinId == skin.id ? 1.8 : 1.0,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: skin.corPelo,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: skin.corBorda == Colors.transparent
                                  ? Colors.black26
                                  : skin.corBorda,
                              width: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          skin.rotulo,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: ctrl.skinId == skin.id
                                ? FontWeight.bold
                                : FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: ctrl.pesoController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Peso (kg)',
                    hintText: 'Ex: 4.0',
                    filled: true,
                    fillColor: verdeClaro,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: ctrl.idadeController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Idade (${ctrl.unidadeIdade})',
                    hintText: ctrl.unidadeIdade == 'anos' ? 'Ex: 2' : 'Ex: 6',
                    filled: true,
                    fillColor: rosaClaro,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text(
                'Idade em:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 10),
              ChoiceChip(
                label: const Text('Anos'),
                selected: ctrl.unidadeIdade == 'anos',
                selectedColor: rosaClaro,
                onSelected: (bool sel) {
                  if (sel) {
                    setState(() => ctrl.unidadeIdade = 'anos');
                  }
                },
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Meses'),
                selected: ctrl.unidadeIdade == 'meses',
                selectedColor: verdeClaro,
                onSelected: (bool sel) {
                  if (sel) {
                    setState(() => ctrl.unidadeIdade = 'meses');
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cartaoResumoGeral() {
    final int qtd = _planosIndividuais.length;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: verdeClaro,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: verdeEscuro.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Text(
            qtd == 1
                ? 'Resumo diário (1 gato)'
                : 'Resumo diário total ($qtd gatos)',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: verdeEscuro,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _seloTotal(
                titulo: 'Total ração/dia',
                valor: _formatarGramas(_totalRacaoGrupoDia),
                fundo: Colors.white,
                corTexto: verdeEscuro,
              ),
              _seloTotal(
                titulo: 'Total sachê/dia',
                valor: _formatarGramas(_totalSacheGrupoDia),
                fundo: rosaClaro,
                corTexto: rosaEscuro,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cartaoResumoIndividual(PlanoIndividualGato plano) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: verdeEscuro.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: CustomPaint(
              painter: DesenhoGatoPainter(skin: plano.skin),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${plano.nome} • ${plano.pesoKg.toStringAsFixed(1)} kg (${plano.skin.rotulo})',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: verdeEscuro,
                  ),
                ),
                Text(
                  plano.faseGato,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Ração: ${_formatarGramas(plano.totalRacaoDia)}/dia',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: verdeEscuro,
                ),
              ),
              Text(
                'Sachê: ${_formatarGramas(plano.totalSacheDia)}/dia',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: rosaEscuro,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _seloTotal({
    required String titulo,
    required String valor,
    required Color fundo,
    required Color corTexto,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: fundo,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(titulo, style: TextStyle(fontSize: 12, color: corTexto)),
          Text(
            valor,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: corTexto,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoRefeicao(RefeicaoGato item) {
    final bool temSache = item.totalGramasSache > 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: temSache
              ? rosaEscuro.withValues(alpha: 0.35)
              : verdeEscuro.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: temSache ? rosaClaro : verdeClaro,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 22,
                      height: 22,
                      child: CustomPaint(
                        painter: DesenhoPatinhaPainter(
                          cor: temSache ? rosaEscuro : verdeEscuro,
                        ),
                      ),
                    ),
                    Text(
                      item.horario,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: temSache ? rosaEscuro : verdeEscuro,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${item.nome} • ${item.horario}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: verdeEscuro,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: verdeClaro,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Total ração: ${_formatarGramas(item.totalGramasRacao)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: verdeEscuro,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: temSache ? rosaClaro : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Total sachê: ${_formatarGramas(item.totalGramasSache)}',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color:
                                  temSache ? rosaEscuro : Colors.grey.shade600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (item.detalhesPorGato.length > 1) ...[
            const Divider(height: 16),
            for (final detalhe in item.detalhesPorGato)
              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: Row(
                  children: [
                    SizedBox(
                      width: 22,
                      height: 22,
                      child: CustomPaint(
                        painter: DesenhoGatoPainter(skin: detalhe.skin),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${detalhe.nomeGato}: '
                        '${_formatarGramas(detalhe.gramasRacao)} ração'
                        '${temSache ? ' + ${_formatarGramas(detalhe.gramasSache)} sachê' : ''}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class DesenhoGatoPainter extends CustomPainter {
  final SkinGato skin;

  DesenhoGatoPainter({required this.skin});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint tintaCabeca = Paint()
      ..color = skin.corPelo
      ..style = PaintingStyle.fill;

    final Paint tintaDetalhe = Paint()
      ..color = skin.corDetalhe
      ..style = PaintingStyle.fill;

    final Paint? tintaBorda = skin.corBorda == Colors.transparent
        ? null
        : (Paint()
          ..color = skin.corBorda
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4);

    // Orelha esquerda
    final Path orelhaEsq = Path()
      ..moveTo(w * 0.16, h * 0.45)
      ..lineTo(w * 0.22, h * 0.12)
      ..lineTo(w * 0.45, h * 0.30)
      ..close();
    canvas.drawPath(orelhaEsq, tintaCabeca);
    if (tintaBorda != null) canvas.drawPath(orelhaEsq, tintaBorda);

    // Orelha direita
    final Path orelhaDir = Path()
      ..moveTo(w * 0.84, h * 0.45)
      ..lineTo(w * 0.78, h * 0.12)
      ..lineTo(w * 0.55, h * 0.30)
      ..close();
    canvas.drawPath(orelhaDir, tintaCabeca);
    if (tintaBorda != null) canvas.drawPath(orelhaDir, tintaBorda);

    // Parte interna das orelhas
    final Path dentroEsq = Path()
      ..moveTo(w * 0.22, h * 0.40)
      ..lineTo(w * 0.25, h * 0.20)
      ..lineTo(w * 0.39, h * 0.31)
      ..close();
    canvas.drawPath(dentroEsq, tintaDetalhe);

    final Path dentroDir = Path()
      ..moveTo(w * 0.78, h * 0.40)
      ..lineTo(w * 0.75, h * 0.20)
      ..lineTo(w * 0.61, h * 0.31)
      ..close();
    canvas.drawPath(dentroDir, tintaDetalhe);

    // Cabeça
    final Rect rectCabeca = Rect.fromLTWH(w * 0.14, h * 0.26, w * 0.72, h * 0.58);
    canvas.drawOval(rectCabeca, tintaCabeca);
    if (tintaBorda != null) canvas.drawOval(rectCabeca, tintaBorda);

    // Olhos
    final Paint branco = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(w * 0.36, h * 0.52), w * 0.065, branco);
    canvas.drawCircle(Offset(w * 0.64, h * 0.52), w * 0.065, branco);

    final Paint pupila = Paint()..color = Colors.black87;
    canvas.drawCircle(Offset(w * 0.36, h * 0.52), w * 0.032, pupila);
    canvas.drawCircle(Offset(w * 0.64, h * 0.52), w * 0.032, pupila);

    // Narizinho
    final Paint nariz = Paint()..color = const Color(0xFFFF80AB);
    final Path trianguloNariz = Path()
      ..moveTo(w * 0.46, h * 0.60)
      ..lineTo(w * 0.54, h * 0.60)
      ..lineTo(w * 0.50, h * 0.66)
      ..close();
    canvas.drawPath(trianguloNariz, nariz);

    // Bigodes
    final Paint bigode = Paint()
      ..color = skin.corBigode
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
        Offset(w * 0.18, h * 0.58), Offset(w * 0.34, h * 0.61), bigode);
    canvas.drawLine(
        Offset(w * 0.17, h * 0.66), Offset(w * 0.34, h * 0.66), bigode);
    canvas.drawLine(
        Offset(w * 0.82, h * 0.58), Offset(w * 0.66, h * 0.61), bigode);
    canvas.drawLine(
        Offset(w * 0.83, h * 0.66), Offset(w * 0.66, h * 0.66), bigode);
  }

  @override
  bool shouldRepaint(covariant DesenhoGatoPainter oldDelegate) {
    return oldDelegate.skin.id != skin.id;
  }
}

class DesenhoPatinhaPainter extends CustomPainter {
  final Color cor;

  DesenhoPatinhaPainter({required this.cor});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final Paint tinta = Paint()
      ..color = cor
      ..style = PaintingStyle.fill;

    canvas.drawOval(
      Rect.fromLTWH(w * 0.25, h * 0.46, w * 0.50, h * 0.38),
      tinta,
    );
    canvas.drawOval(Rect.fromLTWH(w * 0.12, h * 0.24, w * 0.18, h * 0.24), tinta);
    canvas.drawOval(Rect.fromLTWH(w * 0.31, h * 0.14, w * 0.18, h * 0.24), tinta);
    canvas.drawOval(Rect.fromLTWH(w * 0.51, h * 0.14, w * 0.18, h * 0.24), tinta);
    canvas.drawOval(Rect.fromLTWH(w * 0.70, h * 0.24, w * 0.18, h * 0.24), tinta);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}