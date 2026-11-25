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

class RefeicaoGato {
  final String nome;
  final String horario;
  final double gramasRacao;
  final double gramasSache;

  const RefeicaoGato({
    required this.nome,
    required this.horario,
    required this.gramasRacao,
    required this.gramasSache,
  });
}

class TelaRotinaGato extends StatefulWidget {
  const TelaRotinaGato({super.key});

  @override
  State<TelaRotinaGato> createState() => _TelaRotinaGatoState();
}

class _TelaRotinaGatoState extends State<TelaRotinaGato> {
  final GlobalKey<FormState> _chaveFormulario = GlobalKey<FormState>();
  final TextEditingController _pesoController = TextEditingController(text: '4.0');
  final TextEditingController _idadeController = TextEditingController(text: '2');

  String _unidadeIdade = 'anos'; // 'anos' ou 'meses'
  String _faseGato = '';
  double _totalRacaoDia = 0;
  double _totalSacheDia = 0;
  List<RefeicaoGato> _refeicoes = [];
  String? _mensagemErro;

  static const Color verdeEscuro = Color(0xFF2E7D32);
  static const Color verdeClaro = Color(0xFFE8F5E9);
  static const Color rosaEscuro = Color(0xFFC2185B);
  static const Color rosaClaro = Color(0xFFFCE4EC);

  @override
  void initState() {
    super.initState();
    _gerarRotina();
  }

  @override
  void dispose() {
    _pesoController.dispose();
    _idadeController.dispose();
    super.dispose();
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

    final String textoPeso = _pesoController.text.trim().replaceAll(',', '.');
    final String textoIdade = _idadeController.text.trim().replaceAll(',', '.');

    final double? pesoKg = double.tryParse(textoPeso);
    final double? idadeValor = double.tryParse(textoIdade);

    if (pesoKg == null || pesoKg <= 0.2 || pesoKg > 25) {
      setState(() {
        _mensagemErro = 'Digite um peso válido entre 0,3 kg e 25 kg.';
      });
      return;
    }

    if (idadeValor == null || idadeValor <= 0 || idadeValor > 300) {
      setState(() {
        _mensagemErro = 'Digite uma idade válida maior que zero.';
      });
      return;
    }

    final double idadeMeses =
        _unidadeIdade == 'anos' ? idadeValor * 12.0 : idadeValor;

    // Necessidade energética basal (RER = 70 * peso^0.75) * fator de fase
    final double rer = 70.0 * pow(pesoKg, 0.75).toDouble();
    double fatorFase;
    double proporcaoSache;

    if (idadeMeses < 4) {
      _faseGato = 'Filhote (até 4 meses)';
      fatorFase = 2.5;
      proporcaoSache = 0.30;
    } else if (idadeMeses < 12) {
      _faseGato = 'Filhote em crescimento (4 a 11 meses)';
      fatorFase = 1.8;
      proporcaoSache = 0.25;
    } else if (idadeMeses < 84) {
      _faseGato = 'Gato adulto (1 a 7 anos)';
      fatorFase = 1.2;
      proporcaoSache = 0.22;
    } else {
      _faseGato = 'Gato idoso (8+ anos)';
      fatorFase = 1.05;
      proporcaoSache = 0.28;
    }

    final double kcalDia = rer * fatorFase;

    // Média aproximada: ração seca ~ 3.6 kcal/g e sachê úmido ~ 0.85 kcal/g
    const double kcalPorGramaRacao = 3.6;
    const double kcalPorGramaSache = 0.85;

    final double kcalRacao = kcalDia * (1.0 - proporcaoSache);
    final double kcalSache = kcalDia * proporcaoSache;

    final double racaoPorRefeicao =
        _arredondarMeio((kcalRacao / kcalPorGramaRacao) / 4.0);
    // Sachê servido em 2 das 4 refeições (manhã e noite) para manter frescor
    final double sachePorRefeicaoManhaNoite =
        _arredondarMeio((kcalSache / kcalPorGramaSache) / 2.0);

    final List<String> horarios = ['07:30', '12:30', '18:00', '22:30'];
    final List<String> nomes = [
      '1ª Refeição (Manhã)',
      '2ª Refeição (Almoço)',
      '3ª Refeição (Tarde)',
      '4ª Refeição (Noite)',
    ];

    final List<RefeicaoGato> lista = [];
    for (int i = 0; i < 4; i++) {
      final bool temSache = (i == 0 || i == 3);
      lista.add(
        RefeicaoGato(
          nome: nomes[i],
          horario: horarios[i],
          gramasRacao: racaoPorRefeicao,
          gramasSache: temSache ? sachePorRefeicaoManhaNoite : 0.0,
        ),
      );
    }

    setState(() {
      _refeicoes = lista;
      _totalRacaoDia = racaoPorRefeicao * 4.0;
      _totalSacheDia = sachePorRefeicaoManhaNoite * 2.0;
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
                painter: DesenhoGatoPainter(
                  corCabeca: rosaEscuro,
                  corDetalhe: verdeClaro,
                ),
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
            child: Form(
              key: _chaveFormulario,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _cartaoTopo(),
                  const SizedBox(height: 16),
                  _cartaoFormulario(),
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
                    _cartaoResumo(),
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
              painter: DesenhoGatoPainter(
                corCabeca: verdeEscuro,
                corDetalhe: rosaClaro,
              ),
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
                  'Preencha idade e peso para ver quantos gramas de ração e sachê servir em cada horário.',
                  style: TextStyle(fontSize: 13.5, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoFormulario() {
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
          const Text(
            'Informações do gato',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: verdeEscuro,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _pesoController,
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
                  controller: _idadeController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Idade ($_unidadeIdade)',
                    hintText: _unidadeIdade == 'anos' ? 'Ex: 2' : 'Ex: 6',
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
          const SizedBox(height: 12),
          Row(
            children: [
              const Text(
                'Idade em:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 10),
              ChoiceChip(
                label: const Text('Anos'),
                selected: _unidadeIdade == 'anos',
                selectedColor: rosaClaro,
                onSelected: (bool sel) {
                  if (sel) {
                    setState(() => _unidadeIdade = 'anos');
                  }
                },
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Meses'),
                selected: _unidadeIdade == 'meses',
                selectedColor: verdeClaro,
                onSelected: (bool sel) {
                  if (sel) {
                    setState(() => _unidadeIdade = 'meses');
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 14),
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
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cartaoResumo() {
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
            _faseGato,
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
                valor: _formatarGramas(_totalRacaoDia),
                fundo: Colors.white,
                corTexto: verdeEscuro,
              ),
              _seloTotal(
                titulo: 'Total sachê/dia',
                valor: _formatarGramas(_totalSacheDia),
                fundo: rosaClaro,
                corTexto: rosaEscuro,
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
    final bool temSache = item.gramasSache > 0;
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
      child: Row(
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
                        'Ração: ${_formatarGramas(item.gramasRacao)}',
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
                        'Sachê: ${_formatarGramas(item.gramasSache)}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: temSache ? rosaEscuro : Colors.grey.shade600,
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
    );
  }
}

class DesenhoGatoPainter extends CustomPainter {
  final Color corCabeca;
  final Color corDetalhe;

  DesenhoGatoPainter({required this.corCabeca, required this.corDetalhe});

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final Paint tintaCabeca = Paint()
      ..color = corCabeca
      ..style = PaintingStyle.fill;

    final Paint tintaDetalhe = Paint()
      ..color = corDetalhe
      ..style = PaintingStyle.fill;

    // Orelha esquerda
    final Path orelhaEsq = Path()
      ..moveTo(w * 0.16, h * 0.45)
      ..lineTo(w * 0.22, h * 0.12)
      ..lineTo(w * 0.45, h * 0.30)
      ..close();
    canvas.drawPath(orelhaEsq, tintaCabeca);

    // Orelha direita
    final Path orelhaDir = Path()
      ..moveTo(w * 0.84, h * 0.45)
      ..lineTo(w * 0.78, h * 0.12)
      ..lineTo(w * 0.55, h * 0.30)
      ..close();
    canvas.drawPath(orelhaDir, tintaCabeca);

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
    canvas.drawOval(
      Rect.fromLTWH(w * 0.14, h * 0.26, w * 0.72, h * 0.58),
      tintaCabeca,
    );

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
      ..color = Colors.white
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(w * 0.18, h * 0.58), Offset(w * 0.34, h * 0.61), bigode);
    canvas.drawLine(Offset(w * 0.17, h * 0.66), Offset(w * 0.34, h * 0.66), bigode);
    canvas.drawLine(Offset(w * 0.82, h * 0.58), Offset(w * 0.66, h * 0.61), bigode);
    canvas.drawLine(Offset(w * 0.83, h * 0.66), Offset(w * 0.66, h * 0.66), bigode);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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