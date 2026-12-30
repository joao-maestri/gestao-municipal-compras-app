import 'package:material_ui/material_ui.dart';

void main() => runApp(const App());

// ===== DADOS FICTÍCIOS (apenas demonstração) =====
class Lic {
  final String n, objeto, secretaria, modalidade, data, status, vencedor;
  final double valor;
  final int etapa;
  const Lic(this.n, this.objeto, this.secretaria, this.modalidade, this.data,
      this.valor, this.status, this.vencedor, this.etapa);
}

class Contrato {
  final String n, fornecedor, objeto, vigencia, status;
  final double valor;
  final int exec;
  const Contrato(this.n, this.fornecedor, this.objeto, this.vigencia,
      this.valor, this.exec, this.status);
}

class Forn {
  final String nome, cnpj, ramo, cidade, status;
  final int lic, contratos;
  const Forn(this.nome, this.cnpj, this.ramo, this.cidade, this.lic,
      this.contratos, this.status);
}

class Desp {
  final String n, data, fornecedor, secretaria, status;
  final double valor;
  const Desp(this.n, this.data, this.fornecedor, this.secretaria, this.valor,
      this.status);
}

const licitacoes = [
  Lic('PE 012/2026', 'Aquisição de computadores e monitores', 'Educação', 'Pregão eletrônico', '10/02/2026', 480000, 'Homologada', 'Alfa Tecnologia Ltda.', 4),
  Lic('PE 018/2026', 'Locação de sistema de protocolo', 'Administração', 'Pregão eletrônico', '04/03/2026', 132000, 'Homologada', 'Beta Sistemas S/A', 4),
  Lic('PE 023/2026', 'Câmeras de monitoramento em prédios públicos', 'Segurança Pública', 'Pregão eletrônico', '15/04/2026', 950000, 'Em análise', '—', 3),
  Lic('CC 004/2026', 'Portal de serviços ao cidadão', 'Governo Digital', 'Concorrência', '20/05/2026', 310000, 'Aberta', '—', 2),
  Lic('PE 031/2026', 'Links de internet para unidades de saúde', 'Saúde', 'Pregão eletrônico', '02/06/2026', 96000, 'Aberta', '—', 2),
  Lic('PE 035/2026', 'Impressoras e suprimentos', 'Administração', 'Pregão eletrônico', '18/06/2026', 58000, 'Deserta', '—', 3),
  Lic('PE 040/2026', 'Serviço de backup em nuvem', 'Administração', 'Pregão eletrônico', '07/07/2026', 72000, 'Suspensa', '—', 2),
  Lic('DL 009/2026', 'Manutenção de rede lógica', 'Governo', 'Dispensa', '21/07/2026', 18500, 'Homologada', 'Gama Redes ME', 4),
  Lic('PE 047/2026', 'Licenças de software de escritório', 'Educação', 'Pregão eletrônico', '12/08/2026', 205000, 'Em análise', '—', 3),
  Lic('CC 007/2026', 'Sistema de arrecadação e dívida ativa (SaaS)', 'Finanças', 'Concorrência', '01/09/2026', 620000, 'Aberta', '—', 1),
];

const contratos = [
  Contrato('CT 021/2026', 'Alfa Tecnologia Ltda.', 'Fornecimento de computadores e monitores', '01/03/2026 a 01/03/2027', 471200, 62, 'Vigente'),
  Contrato('CT 026/2026', 'Beta Sistemas S/A', 'Locação do sistema de protocolo', '01/04/2026 a 01/04/2027', 128400, 48, 'Vigente'),
  Contrato('CT 031/2026', 'Gama Redes ME', 'Manutenção da rede lógica', '01/08/2026 a 31/12/2026', 18500, 100, 'A vencer'),
  Contrato('CT 018/2025', 'Épsilon Segurança Eletrônica', 'Manutenção de câmeras existentes', '10/06/2025 a 10/06/2027', 240000, 71, 'Vigente'),
  Contrato('CT 014/2025', 'Delta Telecom Ltda.', 'Links de internet dedicados', '15/01/2025 a 15/01/2026', 88000, 100, 'Encerrado'),
];

const fornecedores = [
  Forn('Alfa Tecnologia Ltda.', '12.345.678/0001-00', 'Equipamentos de informática', 'Franca/SP', 5, 3, 'Regular'),
  Forn('Beta Sistemas S/A', '23.456.789/0001-11', 'Software e licenças', 'Ribeirão Preto/SP', 4, 2, 'Regular'),
  Forn('Gama Redes ME', '34.567.890/0001-22', 'Redes e infraestrutura', 'Franca/SP', 4, 1, 'Regular'),
  Forn('Delta Telecom Ltda.', '45.678.901/0001-33', 'Telecomunicações', 'Uberaba/MG', 3, 1, 'Certidão vencendo'),
  Forn('Épsilon Segurança Eletrônica', '56.789.012/0001-44', 'Câmeras e alarmes', 'Franca/SP', 5, 2, 'Regular'),
  Forn('Zeta Suprimentos EPP', '67.890.123/0001-55', 'Material de escritório', 'Batatais/SP', 3, 1, 'Irregular'),
];

const despesas = [
  Desp('NE 0412/2026', '18/02/2026', 'Alfa Tecnologia Ltda.', 'Educação', 196000, 'Paga'),
  Desp('NE 0533/2026', '25/03/2026', 'Beta Sistemas S/A', 'Administração', 10700, 'Paga'),
  Desp('NE 0561/2026', '10/04/2026', 'Alfa Tecnologia Ltda.', 'Educação', 98000, 'Paga'),
  Desp('NE 0690/2026', '12/05/2026', 'Épsilon Segurança Eletrônica', 'Segurança Pública', 17000, 'Liquidada'),
  Desp('NE 0812/2026', '02/07/2026', 'Gama Redes ME', 'Governo', 18500, 'Empenhada'),
  Desp('NE 0930/2026', '20/08/2026', 'Zeta Suprimentos EPP', 'Administração', 6400, 'Anulada'),
];

// ===== UTIL =====
String brl(double v) {
  final s = v.toStringAsFixed(2).split('.');
  final inteiro = s[0].replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.');
  return 'R\$ $inteiro,${s[1]}';
}

String curto(double v) => v >= 1e6
    ? 'R\$ ${(v / 1e6).toStringAsFixed(1).replaceAll('.', ',')} mi'
    : 'R\$ ${(v / 1e3).round()} mil';

Color corStatus(String s) {
  switch (s) {
    case 'Aberta':
    case 'Vigente':
    case 'Regular':
    case 'Paga':
      return const Color(0xFF12A150);
    case 'Em análise':
    case 'A vencer':
    case 'Certidão vencendo':
    case 'Empenhada':
      return const Color(0xFFD98A00);
    case 'Homologada':
    case 'Liquidada':
      return const Color(0xFF3B5BFD);
    case 'Suspensa':
    case 'Irregular':
      return const Color(0xFFD93F3F);
    default:
      return const Color(0xFF7A8499);
  }
}

const gradiente = LinearGradient(
  colors: [Color(0xFF3B5BFD), Color(0xFF7A3CFF), Color(0xFFB04DFF)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// ===== APP =====
class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Gestão de Compras',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF3B5BFD),
          scaffoldBackgroundColor: const Color(0xFFF4F6FB),
        ),
        home: const Home(),
      );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int i = 0;
  @override
  Widget build(BuildContext context) {
    final telas = [const Painel(), const TelaLic(), const TelaContratos(), const TelaForn(), const TelaDesp()];
    return Scaffold(
      body: telas[i],
      bottomNavigationBar: NavigationBar(
        selectedIndex: i,
        onDestinationSelected: (v) => setState(() => i = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Painel'),
          NavigationDestination(icon: Icon(Icons.description_outlined), selectedIcon: Icon(Icons.description), label: 'Licitações'),
          NavigationDestination(icon: Icon(Icons.verified_outlined), selectedIcon: Icon(Icons.verified), label: 'Contratos'),
          NavigationDestination(icon: Icon(Icons.business_outlined), selectedIcon: Icon(Icons.business), label: 'Fornec.'),
          NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments), label: 'Despesas'),
        ],
      ),
    );
  }
}

// ===== COMPONENTES =====
class Topo extends StatelessWidget {
  final String titulo, sub;
  final Widget? extra;
  const Topo(this.titulo, this.sub, {super.key, this.extra});
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(22, MediaQuery.of(context).padding.top + 22, 22, 54),
        decoration: const BoxDecoration(
          gradient: gradiente,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(titulo, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(sub, style: const TextStyle(color: Colors.white70)),
          if (extra != null) extra!,
        ]),
      );
}

class Kpi extends StatelessWidget {
  final String rotulo, valor;
  final Color cor;
  const Kpi(this.rotulo, this.valor, this.cor, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Color(0x223B4B9A), blurRadius: 18, offset: Offset(0, 8))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(rotulo.toUpperCase(), style: const TextStyle(fontSize: 11, color: Color(0xFF6C778C), letterSpacing: .6)),
          const SizedBox(height: 6),
          Text(valor, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: cor)),
        ]),
      );
}

class Selo extends StatelessWidget {
  final String texto;
  const Selo(this.texto, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = corStatus(texto);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: c.withOpacity(.12), borderRadius: BorderRadius.circular(99)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 6, height: 6, decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(texto, style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.w700)),
      ]),
    );
  }
}

class CartaoLista extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  const CartaoLista({super.key, required this.child, this.onTap});
  @override
  Widget build(BuildContext context) => Card(
        elevation: 0,
        color: Colors.white,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(padding: const EdgeInsets.all(16), child: child),
        ),
      );
}

Widget linha(String a, String b) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 110, child: Text(a, style: const TextStyle(color: Color(0xFF6C778C)))),
        Expanded(child: Text(b)),
      ]),
    );

void detalhe(BuildContext c, String titulo, String sub, List<Widget> corpo) {
  showModalBottomSheet(
    context: c,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(titulo, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        Text(sub, style: const TextStyle(color: Color(0xFF6C778C))),
        const SizedBox(height: 12),
        ...corpo,
      ]),
    ),
  );
}

// ===== TELAS =====
class Painel extends StatelessWidget {
  const Painel({super.key});
  @override
  Widget build(BuildContext context) {
    final total = licitacoes.fold<double>(0, (a, x) => a + x.valor);
    final pago = despesas.where((d) => d.status == 'Paga').fold<double>(0, (a, x) => a + x.valor);
    const status = ['Aberta', 'Em análise', 'Homologada', 'Deserta', 'Suspensa'];
    return ListView(padding: EdgeInsets.zero, children: [
      const Topo('Painel', 'Exercício 2026 · Prefeitura de Franca (exemplo)'),
      Transform.translate(
        offset: const Offset(0, -34),
        child: SizedBox(
          height: 104,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: [
            Kpi('Licitações', '${licitacoes.length}', const Color(0xFF3B5BFD)),
            Kpi('Estimado', curto(total), const Color(0xFFD98A00)),
            Kpi('Vigentes', '${contratos.where((c) => c.status == 'Vigente').length}', const Color(0xFF12A150)),
            Kpi('Pagas', curto(pago), const Color(0xFFD93F3F)),
          ]),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Text('Licitações por status', style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w800)),
      ),
      CartaoLista(
        child: Column(children: [
          for (final s in status)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                SizedBox(width: 110, child: Align(alignment: Alignment.centerLeft, child: Selo(s))),
                const SizedBox(width: 10),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      minHeight: 10,
                      value: licitacoes.where((l) => l.status == s).length / licitacoes.length,
                      color: corStatus(s),
                      backgroundColor: const Color(0xFFE9EDF5),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text('${licitacoes.where((l) => l.status == s).length}', style: const TextStyle(fontWeight: FontWeight.w700)),
              ]),
            ),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
        child: Text('Execução dos contratos', style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w800)),
      ),
      for (final c in contratos.where((c) => c.status != 'Encerrado'))
        CartaoLista(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(c.fornecedor, style: const TextStyle(fontWeight: FontWeight.w700))),
              Text('${c.exec}%', style: const TextStyle(fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(minHeight: 8, value: c.exec / 100, backgroundColor: const Color(0xFFE9EDF5)),
            ),
          ]),
        ),
      const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Protótipo de demonstração. Todos os dados são fictícios.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF8A5B00), fontSize: 12)),
      ),
    ]);
  }
}

class TelaLic extends StatefulWidget {
  const TelaLic({super.key});
  @override
  State<TelaLic> createState() => _TelaLicState();
}

class _TelaLicState extends State<TelaLic> {
  String busca = '';
  @override
  Widget build(BuildContext context) {
    final lista = licitacoes.where((l) => (l.n + l.objeto + l.secretaria).toLowerCase().contains(busca.toLowerCase())).toList();
    return Column(children: [
      Topo('Licitações', '${licitacoes.length} no exercício 2026',
          extra: Padding(
            padding: const EdgeInsets.only(top: 14),
            child: TextField(
              onChanged: (v) => setState(() => busca = v),
              decoration: InputDecoration(
                hintText: 'Buscar licitação...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
              ),
            ),
          )),
      Expanded(
        child: ListView(padding: const EdgeInsets.only(top: 10, bottom: 16), children: [
          for (final l in lista)
            CartaoLista(
              onTap: () => detalhe(context, l.n, l.modalidade, [
                Row(children: [for (var k = 0; k < 4; k++) Expanded(child: Container(height: 7, margin: const EdgeInsets.only(right: 5), decoration: BoxDecoration(color: k < l.etapa ? const Color(0xFF3B5BFD) : const Color(0xFFE7EBF3), borderRadius: BorderRadius.circular(4))))]),
                const Padding(padding: EdgeInsets.only(top: 4, bottom: 8), child: Text('Edital › Propostas › Julgamento › Homologação', style: TextStyle(fontSize: 11, color: Color(0xFF6C778C)))),
                linha('Objeto', l.objeto),
                linha('Secretaria', l.secretaria),
                linha('Abertura', l.data),
                linha('Valor', brl(l.valor)),
                linha('Vencedor', l.vencedor),
              ]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Text(l.n, style: const TextStyle(fontWeight: FontWeight.w800)), const Spacer(), Selo(l.status)]),
                const SizedBox(height: 6),
                Text(l.objeto),
                const SizedBox(height: 8),
                Row(children: [
                  Text(l.secretaria, style: const TextStyle(color: Color(0xFF6C778C), fontSize: 12)),
                  const Spacer(),
                  Text(brl(l.valor), style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
              ]),
            ),
        ]),
      ),
    ]);
  }
}

class TelaContratos extends StatelessWidget {
  const TelaContratos({super.key});
  @override
  Widget build(BuildContext context) => Column(children: [
        Topo('Contratos', '${contratos.length} contratos'),
        Expanded(
          child: ListView(padding: const EdgeInsets.only(top: 10, bottom: 16), children: [
            for (final c in contratos)
              CartaoLista(
                onTap: () => detalhe(context, c.n, c.fornecedor, [
                  linha('Objeto', c.objeto),
                  linha('Vigência', c.vigencia),
                  linha('Valor', brl(c.valor)),
                  linha('Executado', '${c.exec}% (${brl(c.valor * c.exec / 100)})'),
                ]),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [Text(c.n, style: const TextStyle(fontWeight: FontWeight.w800)), const Spacer(), Selo(c.status)]),
                  const SizedBox(height: 6),
                  Text(c.fornecedor),
                  Text(c.objeto, style: const TextStyle(color: Color(0xFF6C778C), fontSize: 12)),
                  const SizedBox(height: 10),
                  ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(minHeight: 7, value: c.exec / 100, backgroundColor: const Color(0xFFE9EDF5))),
                  const SizedBox(height: 6),
                  Text(brl(c.valor), style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
              ),
          ]),
        ),
      ]);
}

class TelaForn extends StatelessWidget {
  const TelaForn({super.key});
  @override
  Widget build(BuildContext context) => Column(children: [
        Topo('Fornecedores', '${fornecedores.length} cadastrados'),
        Expanded(
          child: ListView(padding: const EdgeInsets.only(top: 10, bottom: 16), children: [
            for (final f in fornecedores)
              CartaoLista(
                onTap: () => detalhe(context, f.nome, f.cnpj, [
                  linha('Ramo', f.ramo),
                  linha('Cidade', f.cidade),
                  linha('Licitações', '${f.lic} participadas'),
                  linha('Contratos', '${f.contratos}'),
                ]),
                child: Row(children: [
                  CircleAvatar(backgroundColor: const Color(0xFFEEF1FF), child: Text(f.nome[0], style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF3B5BFD)))),
                  const SizedBox(width: 14),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(f.nome, style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text(f.ramo, style: const TextStyle(color: Color(0xFF6C778C), fontSize: 12)),
                  ])),
                  Selo(f.status),
                ]),
              ),
          ]),
        ),
      ]);
}

class TelaDesp extends StatelessWidget {
  const TelaDesp({super.key});
  @override
  Widget build(BuildContext context) {
    final pago = despesas.where((d) => d.status == 'Paga').fold<double>(0, (a, x) => a + x.valor);
    return Column(children: [
      Topo('Despesas', 'Pago no exercício: ${brl(pago)}'),
      Expanded(
        child: ListView(padding: const EdgeInsets.only(top: 10, bottom: 16), children: [
          for (final d in despesas)
            CartaoLista(
              onTap: () => detalhe(context, d.n, d.data, [
                linha('Fornecedor', d.fornecedor),
                linha('Secretaria', d.secretaria),
                linha('Valor', brl(d.valor)),
              ]),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Text(d.n, style: const TextStyle(fontWeight: FontWeight.w800)), const Spacer(), Selo(d.status)]),
                const SizedBox(height: 6),
                Text(d.fornecedor),
                Row(children: [
                  Text('${d.secretaria} · ${d.data}', style: const TextStyle(color: Color(0xFF6C778C), fontSize: 12)),
                  const Spacer(),
                  Text(brl(d.valor), style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
              ]),
            ),
        ]),
      ),
    ]);
  }
}
