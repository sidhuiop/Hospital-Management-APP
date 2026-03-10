import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ════════════════════════════════════════════════════════════════
// ENTRY WIDGET
// ════════════════════════════════════════════════════════════════

class DocuverseDashboard extends StatelessWidget {
  const DocuverseDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => InsightProvider(),
      child: const PatientInsightsPage(),
    );
  }
}

// ════════════════════════════════════════════════════════════════
// MODELS
// ════════════════════════════════════════════════════════════════

enum ChartType { bar, wave, sinusoidal, area }

class PatientModel {
  final String name, dateOfBirth, doctorAssigned, sex, structure, hospital, address, healthStatus;
  final double angstrom;
  const PatientModel({
    required this.name, required this.dateOfBirth, required this.doctorAssigned,
    required this.sex,  required this.structure,   required this.angstrom,
    required this.hospital, required this.address, required this.healthStatus,
  });
  static const mock = PatientModel(
    name: 'Siddharth Sharma', dateOfBirth: '08 Jul. 2004', doctorAssigned: 'Rajeev Kumar',
    sex: 'Male', structure: 'C', angstrom: 23.4,
    hospital: 'Stanford Health', address: '300 Pasteur DR', healthStatus: 'Normal',
  );
}

class VitalModel {
  final String title, value, iconType;
  final ChartType chartType;
  final List<double> dataPoints;
  final bool isAlert;
  const VitalModel({
    required this.title, required this.value, required this.chartType,
    required this.dataPoints, required this.iconType, this.isAlert = false,
  });
  static const mockList = [
    VitalModel(title: 'Blood Status', value: '116/70', chartType: ChartType.bar,
        dataPoints: [0.4,0.7,0.5,0.9,0.6,0.8,0.45,0.65,0.75,0.55], iconType: 'blood'),
    VitalModel(title: 'Heart Rate', value: '175 BPM', chartType: ChartType.wave,
        dataPoints: [0.5,0.3,0.8,0.2,0.9,0.4,0.6,0.3,0.7,0.5], iconType: 'heart', isAlert: true),
    VitalModel(title: 'Blood Count', value: '80-90', chartType: ChartType.sinusoidal,
        dataPoints: [0.5,0.6,0.4,0.7,0.3,0.8,0.5,0.6,0.4,0.7], iconType: 'blood'),
    VitalModel(title: 'Glucose Level', value: '230/ML', chartType: ChartType.area,
        dataPoints: [0.3,0.5,0.4,0.7,0.6,0.8,0.5,0.6,0.7,0.4], iconType: 'glucose'),
  ];
}

class SupplementModel {
  final String name, dose, number;
  final Color color;
  const SupplementModel({required this.name, required this.dose, required this.number, required this.color});
  static const mockList = [
    SupplementModel(name: 'Gum\nVital',      dose: '300mg', number: '01', color: Color(0xFF5C9BF5)),
    SupplementModel(name: 'Colageno',        dose: '400mg', number: '02', color: Color(0xFF9B7EDE)),
    SupplementModel(name: 'Multi\nCollagen', dose: '300mg', number: '03', color: Color(0xFFE57373)),
  ];
}

// ════════════════════════════════════════════════════════════════
// PROVIDER
// ════════════════════════════════════════════════════════════════

enum LoadState { idle, loading, loaded, error }

class InsightProvider extends ChangeNotifier {
  LoadState _state = LoadState.idle;
  PatientModel? _patient;
  List<VitalModel> _vitals = [];
  List<SupplementModel> _supplements = [];
  int _activeNav = 2;
  bool _generatingReport = false;

  LoadState get state => _state;
  PatientModel? get patient => _patient;
  List<VitalModel> get vitals => _vitals;
  List<SupplementModel> get supplements => _supplements;
  int get activeNav => _activeNav;
  bool get generatingReport => _generatingReport;

  Future<void> loadData() async {
    _state = LoadState.loading; notifyListeners();
    await Future.delayed(const Duration(milliseconds: 700));
    _patient = PatientModel.mock;
    _vitals = VitalModel.mockList;
    _supplements = SupplementModel.mockList;
    _state = LoadState.loaded; notifyListeners();
  }

  void setActiveNav(int i) { _activeNav = i; notifyListeners(); }

  Future<bool> generateReport() async {
    _generatingReport = true; notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _generatingReport = false; notifyListeners();
    return true;
  }
}

// ════════════════════════════════════════════════════════════════
// PAGE
// ════════════════════════════════════════════════════════════════

class PatientInsightsPage extends StatefulWidget {
  const PatientInsightsPage({super.key});
  @override
  State<PatientInsightsPage> createState() => _PatientInsightsPageState();
}

class _PatientInsightsPageState extends State<PatientInsightsPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<InsightProvider>().loadData();
    });
  }

  bool get _isDesktop => MediaQuery.of(context).size.width >= 900;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFDDE8E3),
      // Drawer for mobile/tablet
      drawer: _isDesktop ? null : const Drawer(
        width: 240,
        backgroundColor: Colors.white,
        child: _SidebarContent(),
      ),
      body: Consumer<InsightProvider>(
        builder: (context, prov, _) {
          if (prov.state == LoadState.loading) return const _LoadingView();
          if (prov.state == LoadState.error)   return const _ErrorView();

          return _isDesktop
              ? _DesktopLayout(prov: prov, scaffoldKey: _scaffoldKey)
              : _MobileLayout(prov: prov, scaffoldKey: _scaffoldKey);
        },
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════
// DESKTOP LAYOUT
// ════════════════════════════════════════════════════════════════

class _DesktopLayout extends StatelessWidget {
  final InsightProvider prov;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const _DesktopLayout({required this.prov, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Row(children: [
          const SizedBox(width: 210, child: ColoredBox(color: Colors.white, child: _SidebarContent())),
          Expanded(child: _MainContent(prov: prov, scaffoldKey: scaffoldKey, isDesktop: true)),
          SizedBox(width: 280, child: _RightPanelContent(prov: prov)),
        ]),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════
// MOBILE LAYOUT  — single scrollable column
// ════════════════════════════════════════════════════════════════

class _MobileLayout extends StatelessWidget {
  final InsightProvider prov;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const _MobileLayout({required this.prov, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(children: [
          // Top bar
          _MobileTopBar(prov: prov, scaffoldKey: scaffoldKey),
          // Breadcrumb
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Row(children: [
              const Text('Patients', style: TextStyle(fontSize: 12, color: Color(0xFF9AAFA6))),
              const Icon(Icons.chevron_right, size: 16, color: Color(0xFF9AAFA6)),
              Text(prov.patient?.name ?? '',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            ]),
          ),
          // Patient Insights header + body
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text("Patient's Insights",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF1A2E25))),
              const SizedBox(height: 16),
              // Body figure + stats row
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: SizedBox(height: 280, child: const _HumanBody())),
                const SizedBox(width: 16),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const SizedBox(height: 40),
                  _StatLabel(value: prov.patient?.structure ?? 'C', sub: 'Structure'),
                  const SizedBox(height: 14),
                  _StatLabel(value: prov.patient?.angstrom.toString() ?? '23.4', sub: 'Angstrom'),
                  const SizedBox(height: 20),
                  const _ActionIcon(Icons.favorite_border_rounded),
                  const SizedBox(height: 10),
                  const _ActionIcon(Icons.tune_rounded),
                  const SizedBox(height: 10),
                  const _ActionIcon(Icons.settings_outlined),
                ]),
              ]),
              const SizedBox(height: 16),
              // Clinic bottom bar
              _ClinicCard(prov: prov),
              const SizedBox(height: 16),
              // Right panel inline on mobile
              _RightPanelContent(prov: prov),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════
// LOADING / ERROR
// ════════════════════════════════════════════════════════════════

class _LoadingView extends StatelessWidget {
  const _LoadingView();
  @override
  Widget build(BuildContext context) => const ColoredBox(
    color: Colors.white,
    child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      CircularProgressIndicator(color: Color(0xFF3DBE7A)),
      SizedBox(height: 14),
      Text('Loading Patient Data…', style: TextStyle(color: Color(0xFF9AAFA6))),
    ])),
  );
}

class _ErrorView extends StatelessWidget {
  const _ErrorView();
  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Colors.white,
    child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.error_outline, color: Color(0xFFE57373), size: 48),
      const SizedBox(height: 12),
      const Text('Something went wrong', style: TextStyle(color: Color(0xFF9AAFA6))),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: () => context.read<InsightProvider>().loadData(),
        style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3DBE7A), foregroundColor: Colors.white),
        child: const Text('Retry'),
      ),
    ])),
  );
}

// ════════════════════════════════════════════════════════════════
// SIDEBAR CONTENT (shared by Drawer + Desktop)
// ════════════════════════════════════════════════════════════════

class _SidebarContent extends StatelessWidget {
  const _SidebarContent();

  static const _items = [
    (Icons.grid_view_rounded,               'Dashboard'),
    (Icons.person_outline_rounded,          'Doctor'),
    (Icons.people_alt_outlined,             'Patients'),
    (Icons.calendar_month_outlined,         'Appointments'),
    (Icons.account_balance_wallet_outlined, 'Billing'),
    (Icons.bar_chart_rounded,               'Reports'),
    (Icons.settings_outlined,               'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Logo
      SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 30),
          child: Row(children: [
            SizedBox(width: 30, height: 30, child: CustomPaint(painter: _LogoPainter())),
            const SizedBox(width: 10),
            const Text('MediCare HMS',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF1A2E25))),
          ]),
        ),
      ),
      // Nav items
      Expanded(
        child: Consumer<InsightProvider>(
          builder: (_, prov, __) => ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _items.length,
            itemBuilder: (_, i) => _NavItem(
              icon: _items[i].$1, label: _items[i].$2,
              isSelected: prov.activeNav == i,
              onTap: () {
                prov.setActiveNav(i);
                if (Navigator.canPop(context)) Navigator.pop(context);
              },
            ),
          ),
        ),
      ),
      // Bottom user + AI card
      Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Row(children: [
            Container(
              width: 38, height: 38,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [Color(0xFF3DBE7A), Color(0xFF27A560)]),
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Darlene Robertson',
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
                  overflow: TextOverflow.ellipsis),
              Text('ID: 72630284', style: TextStyle(fontSize: 10, color: Color(0xFF9AAFA6))),
            ])),
          ]),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                  colors: [Color(0xFF3DBE7A), Color(0xFF1A8A4A)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('AI Health Update',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12.5)),
                Icon(Icons.close, color: Colors.white54, size: 14),
              ]),
              const SizedBox(height: 8),
              const Text('Advantages',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11)),
              const SizedBox(height: 4),
              const Text('New AI engine improves diagnosis accuracy by 27%',
                  style: TextStyle(color: Colors.white70, fontSize: 10, height: 1.4)),
              const SizedBox(height: 10),
              SizedBox(height: 24,
                  child: CustomPaint(painter: _SparklinePainter(), size: const Size(double.infinity, 24))),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(color: const Color(0xFF1A2E25), borderRadius: BorderRadius.circular(10)),
                child: const Center(child: Text('Update Now',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
              ),
            ]),
          ),
          const SizedBox(height: 4),
        ]),
      ),
    ]);
  }
}

class _NavItem extends StatefulWidget {
  final IconData icon; final String label; final bool isSelected; final VoidCallback onTap;
  const _NavItem({required this.icon, required this.label, required this.isSelected, required this.onTap});
  @override State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hovered = true),
    onExit:  (_) => setState(() => _hovered = false),
    child: GestureDetector(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: widget.isSelected
              ? const Color(0xFF3DBE7A).withOpacity(0.12)
              : _hovered ? const Color(0xFF3DBE7A).withOpacity(0.05) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(children: [
          Icon(widget.icon, size: 18,
              color: widget.isSelected ? const Color(0xFF3DBE7A) : const Color(0xFF9AAFA6)),
          const SizedBox(width: 10),
          Text(widget.label, style: TextStyle(
              fontSize: 13,
              fontWeight: widget.isSelected ? FontWeight.w700 : FontWeight.w500,
              color: widget.isSelected ? const Color(0xFF1A2E25) : const Color(0xFF9AAFA6))),
          if (widget.isSelected) ...[
            const Spacer(),
            Container(width: 6, height: 6,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF3DBE7A))),
          ],
        ]),
      ),
    ),
  );
}

// ════════════════════════════════════════════════════════════════
// MAIN CONTENT (desktop)
// ════════════════════════════════════════════════════════════════

class _MainContent extends StatelessWidget {
  final InsightProvider prov;
  final GlobalKey<ScaffoldState> scaffoldKey;
  final bool isDesktop;
  const _MainContent({required this.prov, required this.scaffoldKey, required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFF4F8F6),
      child: Column(children: [
        _DesktopTopBar(prov: prov, scaffoldKey: scaffoldKey),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
          child: Row(children: [
            const Text('Patients', style: TextStyle(fontSize: 12, color: Color(0xFF9AAFA6))),
            const Icon(Icons.chevron_right, size: 16, color: Color(0xFF9AAFA6)),
            Text(prov.patient?.name ?? '',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ]),
        ),
        Expanded(child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 0, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text("Patient's\nInsights",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, height: 1.2, color: Color(0xFF1A2E25))),
              const SizedBox(height: 28),
              _StatLabel(value: prov.patient?.structure ?? 'C', sub: 'Structure'),
              const SizedBox(height: 18),
              _StatLabel(value: prov.patient?.angstrom.toString() ?? '23.4', sub: 'Angstrom'),
            ]),
          ),
          const Expanded(child: _HumanBody()),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 16, 0),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: const [
              _ActionIcon(Icons.favorite_border_rounded), SizedBox(height: 12),
              _ActionIcon(Icons.tune_rounded),             SizedBox(height: 12),
              _ActionIcon(Icons.settings_outlined),
            ]),
          ),
        ])),
        _ClinicCard(prov: prov, margin: const EdgeInsets.fromLTRB(16, 0, 16, 16)),
      ]),
    );
  }
}

// ── Desktop Top Bar ───────────────────────────────────────────────

class _DesktopTopBar extends StatelessWidget {
  final InsightProvider prov;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const _DesktopTopBar({required this.prov, required this.scaffoldKey});

  Future<void> _onGenerate(BuildContext context) async {
    _showReportDialog(context);
    final ok = await prov.generateReport();
    if (context.mounted) {
      Navigator.of(context).pop();
      if (ok) _showSuccessSnackbar(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
      child: Row(children: [
        Expanded(child: _SearchBar()),
        const SizedBox(width: 10),
        _TBIcon(Icons.notifications_none_rounded),
        const SizedBox(width: 8),
        _TBIcon(Icons.person_outline_rounded),
        const SizedBox(width: 10),
        _DateChip(),
        const SizedBox(width: 10),
        _GenerateButton(prov: prov, onTap: () => _onGenerate(context)),
      ]),
    );
  }
}

// ── Mobile Top Bar ────────────────────────────────────────────────

class _MobileTopBar extends StatelessWidget {
  final InsightProvider prov;
  final GlobalKey<ScaffoldState> scaffoldKey;
  const _MobileTopBar({required this.prov, required this.scaffoldKey});

  Future<void> _onGenerate(BuildContext context) async {
    _showReportDialog(context);
    final ok = await prov.generateReport();
    if (context.mounted) {
      Navigator.of(context).pop();
      if (ok) _showSuccessSnackbar(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      child: Column(children: [
        Row(children: [
          // Hamburger → opens Drawer
          GestureDetector(
            onTap: () => scaffoldKey.currentState?.openDrawer(),
            child: Container(
              width: 38, height: 38,
              decoration: BoxDecoration(color: const Color(0xFFF4F8F6), borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.menu_rounded, size: 20, color: Color(0xFF1A2E25)),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(width: 22, height: 22, child: CustomPaint(painter: _LogoPainter())),
          const SizedBox(width: 6),
          const Text('Medicare HMS',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: Color(0xFF1A2E25))),
          const Spacer(),
          _TBIcon(Icons.notifications_none_rounded),
          const SizedBox(width: 8),
          _TBIcon(Icons.person_outline_rounded),
        ]),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _SearchBar()),
          const SizedBox(width: 10),
          _GenerateButton(prov: prov, onTap: () => _onGenerate(context)),
        ]),
      ]),
    );
  }
}

// ── Shared top bar widgets ────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    height: 40,
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      color: const Color(0xFFF4F8F6), borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFE8F0EC)),
    ),
    child: const Row(children: [
      Icon(Icons.search, size: 16, color: Color(0xFF9AAFA6)),
      SizedBox(width: 8),
      Text('Search', style: TextStyle(color: Color(0xFF9AAFA6), fontSize: 13)),
    ]),
  );
}

class _DateChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    height: 38,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
    child: const Row(children: [
      Icon(Icons.calendar_today_outlined, size: 14, color: Color(0xFF6B8C7A)),
      SizedBox(width: 6),
      Text('October 23, 2025', style: TextStyle(fontSize: 12, color: Color(0xFF6B8C7A))),
    ]),
  );
}

class _GenerateButton extends StatelessWidget {
  final InsightProvider prov;
  final VoidCallback onTap;
  const _GenerateButton({required this.prov, required this.onTap});

  @override
  Widget build(BuildContext context) => Consumer<InsightProvider>(
    builder: (_, p, __) => GestureDetector(
      onTap: p.generatingReport ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF3DBE7A), borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(
              color: const Color(0xFF3DBE7A).withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        child: Center(child: p.generatingReport
            ? const SizedBox(width: 16, height: 16,
            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            : const Text('Generate Report',
            style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700))),
      ),
    ),
  );
}

class _TBIcon extends StatelessWidget {
  final IconData icon; const _TBIcon(this.icon);
  @override
  Widget build(BuildContext context) => Container(
    width: 38, height: 38,
    decoration: BoxDecoration(color: const Color(0xFFF4F8F6), borderRadius: BorderRadius.circular(8)),
    child: Icon(icon, size: 18, color: const Color(0xFF6B8C7A)),
  );
}

void _showReportDialog(BuildContext context) {
  showDialog(
    context: context, barrierDismissible: false,
    builder: (_) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 64, height: 64,
              decoration: BoxDecoration(shape: BoxShape.circle,
                  color: const Color(0xFF3DBE7A).withOpacity(0.12)),
              child: const Icon(Icons.description_outlined, color: Color(0xFF3DBE7A), size: 32)),
          const SizedBox(height: 20),
          const Text('Generating Report', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text('Compiling patient vitals and insights…',
              style: TextStyle(fontSize: 13, color: Color(0xFF9AAFA6)), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          const LinearProgressIndicator(color: Color(0xFF3DBE7A), backgroundColor: Color(0xFFE8F5EE)),
        ]),
      ),
    ),
  );
}

void _showSuccessSnackbar(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: const Row(children: [
      Icon(Icons.check_circle, color: Colors.white),
      SizedBox(width: 10),
      Text('Report generated successfully!'),
    ]),
    backgroundColor: const Color(0xFF3DBE7A),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.all(16),
    duration: const Duration(seconds: 3),
  ));
}

// ════════════════════════════════════════════════════════════════
// SHARED WIDGETS
// ════════════════════════════════════════════════════════════════

class _StatLabel extends StatelessWidget {
  final String value, sub;
  const _StatLabel({required this.value, required this.sub});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(value, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF1A2E25))),
    Text(sub,   style: const TextStyle(fontSize: 12, color: Color(0xFF9AAFA6))),
  ]);
}

class _ActionIcon extends StatelessWidget {
  final IconData icon; const _ActionIcon(this.icon);
  @override
  Widget build(BuildContext context) => Container(
    width: 36, height: 36,
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))]),
    child: Icon(icon, size: 16, color: const Color(0xFF6B8C7A)),
  );
}

// ── Clinic / Bottom Bar ───────────────────────────────────────────

class _ClinicCard extends StatelessWidget {
  final InsightProvider prov;
  final EdgeInsets margin;
  const _ClinicCard({required this.prov, this.margin = const EdgeInsets.all(0)});

  @override
  Widget build(BuildContext context) => Container(
    margin: margin,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 8, offset: const Offset(0, 2))]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(prov.patient?.hospital ?? 'Stanford Health',
              style: const TextStyle(fontSize: 11, color: Color(0xFF9AAFA6))),
          Text(prov.patient?.address ?? '300 Pasteur DR',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        ]),
        Row(children: [
          Container(width: 8, height: 8,
              decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF3DBE7A))),
          const SizedBox(width: 5),
          Text(prov.patient?.healthStatus ?? 'Normal',
              style: const TextStyle(fontSize: 12, color: Color(0xFF3DBE7A), fontWeight: FontWeight.w600)),
        ]),
      ]),
      const SizedBox(height: 16),
      const _ProgressBar(label: 'Health Index Score', tag: '345 cm', value: .41, color: Color(0xFFB0BEC5)),
      const SizedBox(height: 12),
      const _ProgressBar(label: 'Your Result', tag: '830 cm', value: .85, color: Color(0xFF3DBE7A)),
    ]),
  );
}

class _ProgressBar extends StatelessWidget {
  final String label, tag; final double value; final Color color;
  const _ProgressBar({required this.label, required this.tag, required this.value, required this.color});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1A2E25))),
      Text(tag,   style: const TextStyle(fontSize: 11, color: Color(0xFF9AAFA6))),
    ]),
    const SizedBox(height: 6),
    ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value),
        duration: const Duration(milliseconds: 1200), curve: Curves.easeOut,
        builder: (_, v, __) => LinearProgressIndicator(value: v, minHeight: 9,
            backgroundColor: const Color(0xFFE8F0EC),
            valueColor: AlwaysStoppedAnimation<Color>(color)),
      ),
    ),
  ]);
}

// ════════════════════════════════════════════════════════════════
// HUMAN BODY
// ════════════════════════════════════════════════════════════════

class _HumanBody extends StatefulWidget {
  const _HumanBody();
  @override State<_HumanBody> createState() => _HumanBodyState();
}

class _HumanBodyState extends State<_HumanBody> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat(reverse: true);
  late final Animation<double> _glow = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Center(
    child: AnimatedBuilder(
      animation: _glow,
      builder: (_, __) => SizedBox(
        width: 180, height: 300,
        child: CustomPaint(painter: _BodyPainter(glow: _glow.value)),
      ),
    ),
  );
}

class _BodyPainter extends CustomPainter {
  final double glow;
  const _BodyPainter({required this.glow});

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width; final h = s.height;
    final body = Paint()..color = const Color(0xFF8FB5A3);

    canvas.drawOval(
      Rect.fromCenter(center: Offset(w/2, h*.97), width: w*.55, height: h*.04),
      Paint()..color = Colors.black.withOpacity(.07)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );
    canvas.drawCircle(Offset(w/2, h*.065), w*.10, body);
    canvas.drawRect(Rect.fromCenter(center: Offset(w/2, h*.135), width: w*.10, height: h*.04), body);

    final torso = Path()
      ..moveTo(w*.22, h*.155)
      ..quadraticBezierTo(w*.10, h*.18, w*.18, h*.42)
      ..lineTo(w*.82, h*.42)
      ..quadraticBezierTo(w*.90, h*.18, w*.78, h*.155)
      ..close();
    canvas.drawPath(torso, body);

    final chest = Path()
      ..moveTo(w*.34, h*.17)..lineTo(w*.66, h*.17)
      ..lineTo(w*.61, h*.30)..lineTo(w*.39, h*.30)..close();
    canvas.drawPath(chest, Paint()
      ..color = const Color(0xFFD4E24A).withOpacity(.7 + glow*.3)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 + glow*8));
    canvas.drawPath(chest, Paint()..color = const Color(0xFFD4E24A).withOpacity(.85));

    final abd = Path()
      ..moveTo(w*.37, h*.31)..lineTo(w*.63, h*.31)
      ..lineTo(w*.61, h*.42)..lineTo(w*.39, h*.42)..close();
    canvas.drawPath(abd, Paint()
      ..color = const Color(0xFF3DBE7A).withOpacity(.65 + glow*.25)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 + glow*6));
    canvas.drawPath(abd, Paint()..color = const Color(0xFF3DBE7A).withOpacity(.8));

    for (final left in [true, false]) {
      final cx = left ? 0.0 : 1.0; final sg = left ? 1.0 : -1.0;
      canvas.drawPath(Path()
        ..moveTo(w*(cx+sg*.22), h*.155)
        ..quadraticBezierTo(w*(cx+sg*.12), h*.22, w*(cx+sg*.10), h*.43)
        ..lineTo(w*(cx+sg*.17), h*.43)
        ..quadraticBezierTo(w*(cx+sg*.20), h*.22, w*(cx+sg*.28), h*.17)
        ..close(), body);
    }

    canvas.drawRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(w*.26, h*.43, w*.48, h*.055), const Radius.circular(4)), body);
    for (final lx in [w*.26, w*.55]) {
      canvas.drawRRect(RRect.fromRectAndRadius(
          Rect.fromLTWH(lx, h*.49, w*.19, h*.38), const Radius.circular(8)), body);
    }

    final dp = Paint()..color = Colors.white;
    final dr = Paint()..color = const Color(0xFF3DBE7A)..style = PaintingStyle.stroke..strokeWidth = 1.5;
    for (final o in [
      Offset(w*.14,h*.22), Offset(w*.86,h*.22), Offset(w/2,h*.14), Offset(w/2,h*.44),
      Offset(w*.32,h*.60), Offset(w*.68,h*.60), Offset(w*.32,h*.82), Offset(w*.68,h*.82),
    ]) { canvas.drawCircle(o, 4.5, dp); canvas.drawCircle(o, 4.5, dr); }
  }

  @override
  bool shouldRepaint(_BodyPainter o) => o.glow != glow;
}

// ════════════════════════════════════════════════════════════════
// RIGHT PANEL CONTENT  (used inline on mobile, as column on desktop)
// ════════════════════════════════════════════════════════════════

class _RightPanelContent extends StatelessWidget {
  final InsightProvider prov;
  const _RightPanelContent({required this.prov});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;

    Widget content = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (isDesktop) const SizedBox(height: 56),
      if (prov.patient != null) _ProfileCard(p: prov.patient!),
      const SizedBox(height: 12),
      if (prov.vitals.length >= 4) ...[
        Row(children: [
          Expanded(child: _VitalCard(v: prov.vitals[0])),
          const SizedBox(width: 10),
          Expanded(child: _VitalCard(v: prov.vitals[1])),
        ]),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _VitalCard(v: prov.vitals[2])),
          const SizedBox(width: 10),
          Expanded(child: _VitalCard(v: prov.vitals[3])),
        ]),
      ],
      const SizedBox(height: 12),
      _SupplementsRow(items: prov.supplements),
      const SizedBox(height: 12),
      const _HeartRateCard(),
    ]);

    if (isDesktop) {
      return ColoredBox(
        color: Colors.white,
        child: SingleChildScrollView(padding: const EdgeInsets.all(16), child: content),
      );
    }

    // Mobile: just plain column (already inside a parent scroll)
    return content;
  }
}

// ── Profile Card ──────────────────────────────────────────────────

class _ProfileCard extends StatelessWidget {
  final PatientModel p;
  const _ProfileCard({required this.p});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: const Color(0xFFF4F8F6), borderRadius: BorderRadius.circular(16)),
    child: Row(children: [
      Container(width: 50, height: 50,
          decoration: const BoxDecoration(shape: BoxShape.circle,
              gradient: LinearGradient(colors: [Color(0xFF3DBE7A), Color(0xFF1A8A4A)])),
          child: const Icon(Icons.person, color: Colors.white, size: 26)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _Info(label: 'Name', value: p.name),
          _Info(label: 'Doctor Assigned', value: p.doctorAssigned),
        ]),
        const SizedBox(height: 7),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _Info(label: 'Date of birth', value: p.dateOfBirth),
          _Info(label: 'Sex', value: p.sex),
        ]),
      ])),
    ]),
  );
}

class _Info extends StatelessWidget {
  final String label, value; const _Info({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(fontSize: 9.5, color: Color(0xFF9AAFA6))),
    Text(value, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
  ]);
}

// ── Vital Card ────────────────────────────────────────────────────

class _VitalCard extends StatelessWidget {
  final VitalModel v;
  const _VitalCard({required this.v});

  @override
  Widget build(BuildContext context) {
    final ac = v.isAlert ? const Color(0xFFE57373) : const Color(0xFF3DBE7A);
    final icon = v.iconType == 'heart' ? Icons.favorite_rounded
        : v.iconType == 'glucose' ? Icons.science_outlined
        : Icons.water_drop_outlined;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF0F4F2)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Flexible(child: Text(v.title, style: const TextStyle(fontSize: 10.5, color: Color(0xFF9AAFA6)))),
          Container(width: 26, height: 26,
              decoration: BoxDecoration(color: ac.withOpacity(.12), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, size: 14, color: ac)),
        ]),
        const SizedBox(height: 4),
        Text(v.value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A2E25))),
        const SizedBox(height: 8),
        SizedBox(height: 40, child: _AnimatedChart(v: v)),
      ]),
    );
  }
}

class _AnimatedChart extends StatefulWidget {
  final VitalModel v; const _AnimatedChart({required this.v});
  @override State<_AnimatedChart> createState() => _AnimatedChartState();
}
class _AnimatedChartState extends State<_AnimatedChart> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..forward();
  late final Animation<double> _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  @override void dispose() { _ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _anim,
    builder: (_, __) => CustomPaint(
      painter: _ChartPainter(type: widget.v.chartType, points: widget.v.dataPoints, progress: _anim.value),
      size: Size.infinite,
    ),
  );
}

class _ChartPainter extends CustomPainter {
  final ChartType type; final List<double> points; final double progress;
  const _ChartPainter({required this.type, required this.points, required this.progress});

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width; final h = s.height;
    switch (type) {
      case ChartType.bar:
        final p = Paint()..color = const Color(0xFFE57373)..strokeWidth = 2.5..strokeCap = StrokeCap.round;
        for (int i = 0; i < points.length; i++) {
          final x = w*(i+.5)/points.length; final bh = h*points[i]*progress;
          canvas.drawLine(Offset(x,h), Offset(x, h-bh), p);
        }
        break;
      case ChartType.wave:
        final p = Paint()..color = const Color(0xFFE57373)..strokeWidth = 1.5..style = PaintingStyle.stroke;
        final path = Path(); final dw = w*progress;
        for (double x=0; x<=dw; x++) {
          final y = h*.5+sin(x/w*4*pi)*h*.35;
          x==0 ? path.moveTo(x,y) : path.lineTo(x,y);
        }
        canvas.drawPath(path, p);
        break;
      case ChartType.sinusoidal:
        final p1 = Paint()..color = const Color(0xFFE57373)..strokeWidth = 1.5..style = PaintingStyle.stroke;
        final p2 = Paint()..color = const Color(0xFF3DBE7A)..strokeWidth = 1.5..style = PaintingStyle.stroke;
        final path1 = Path(); final path2 = Path(); final dw = w*progress;
        for (double x=0; x<=dw; x++) {
          final y1 = h*.5+sin(x/w*3*pi)*h*.38;
          final y2 = h*.5+cos(x/w*3*pi)*h*.38;
          if (x==0) { path1.moveTo(x,y1); path2.moveTo(x,y2); }
          else      { path1.lineTo(x,y1); path2.lineTo(x,y2); }
        }
        canvas.drawPath(path1,p1); canvas.drawPath(path2,p2);
        break;
      case ChartType.area:
        final grad = Paint()
          ..shader = LinearGradient(
            colors: [const Color(0xFF3DBE7A).withOpacity(.35), const Color(0xFF3DBE7A).withOpacity(.03)],
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
          ).createShader(Rect.fromLTWH(0,0,w,h));
        final line = Paint()..color = const Color(0xFF3DBE7A)..strokeWidth = 1.5..style = PaintingStyle.stroke;
        final area = Path(); final lp = Path(); final dw = w*progress; bool started = false;
        for (double x=0; x<=dw; x++) {
          final y = h*.5+sin(x/w*2.5*pi+.8)*h*.35;
          if (!started) { area.moveTo(x,h); area.lineTo(x,y); lp.moveTo(x,y); started=true; }
          else          { area.lineTo(x,y); lp.lineTo(x,y); }
        }
        area.lineTo(dw,h); area.close();
        canvas.drawPath(area,grad); canvas.drawPath(lp,line);
        break;
    }
  }
  @override
  bool shouldRepaint(_ChartPainter o) => o.progress != progress;
}

// ── Supplements ───────────────────────────────────────────────────

class _SupplementsRow extends StatelessWidget {
  final List<SupplementModel> items;
  const _SupplementsRow({required this.items});

  @override
  Widget build(BuildContext context) => Row(
    children: items.asMap().entries.map((e) {
      final s = e.value; final last = e.key == items.length-1;
      return Expanded(child: Container(
        margin: EdgeInsets.only(right: last ? 0 : 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFF0F4F2)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(.03), blurRadius: 6)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Flexible(child: Text(s.name,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700))),
            Text(s.number, style: const TextStyle(fontSize: 9, color: Color(0xFF9AAFA6))),
          ]),
          const SizedBox(height: 8),
          Center(child: Container(
            width: 38, height: 50,
            decoration: BoxDecoration(color: s.color.withOpacity(.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(Icons.medication_rounded, color: s.color, size: 24),
          )),
          const SizedBox(height: 6),
          Text(s.dose, style: const TextStyle(fontSize: 10, color: Color(0xFF9AAFA6), fontWeight: FontWeight.w600)),
        ]),
      ));
    }).toList(),
  );
}

// ── Heart Rate Card ───────────────────────────────────────────────

class _HeartRateCard extends StatefulWidget {
  const _HeartRateCard();
  @override State<_HeartRateCard> createState() => _HeartRateCardState();
}
class _HeartRateCardState extends State<_HeartRateCard> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl =
  AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);
  late final Animation<double> _pulse = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF0F4F2)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 8, offset: const Offset(0, 2))]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Text('Heart-rate Activity', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
        Container(width: 30, height: 30,
            decoration: BoxDecoration(color: const Color(0xFF3DBE7A).withOpacity(.12),
                borderRadius: BorderRadius.circular(9)),
            child: const Icon(Icons.favorite_rounded, color: Color(0xFF3DBE7A), size: 16)),
      ]),
      const SizedBox(height: 10),
      const Text('Mens Average Heartrate', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      const SizedBox(height: 4),
      const Text("An adult's normal heart rate is 60–100 beats per minute",
          style: TextStyle(fontSize: 10.5, color: Color(0xFF9AAFA6), height: 1.5)),
      const SizedBox(height: 16),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.center, children: [
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('120', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: Color(0xFF1A2E25), height: 1)),
          Text('bpm', style: TextStyle(fontSize: 13, color: Color(0xFF9AAFA6))),
        ]),
        AnimatedBuilder(
          animation: _pulse,
          builder: (_, __) => Transform.scale(
            scale: 1.0 + _pulse.value * .08,
            child: Container(
              width: 76, height: 76,
              decoration: BoxDecoration(shape: BoxShape.circle,
                gradient: const RadialGradient(
                    colors: [Color(0xFFEF5350), Color(0xFFB71C1C)], center: Alignment(-.3, -.3)),
                boxShadow: [BoxShadow(
                    color: const Color(0xFFE57373).withOpacity(.4 + _pulse.value*.2),
                    blurRadius: 16 + _pulse.value*8, offset: const Offset(0, 4))],
              ),
              child: const Icon(Icons.favorite_rounded, color: Colors.white, size: 38),
            ),
          ),
        ),
      ]),
    ]),
  );
}

// ════════════════════════════════════════════════════════════════
// PAINTERS
// ════════════════════════════════════════════════════════════════

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final green = Paint()..color = const Color(0xFF3DBE7A);
    final dark  = Paint()..color = const Color(0xFF1A7A48);
    final r = s.width * .23;
    canvas.drawCircle(Offset(s.width*.3, s.height*.3), r, green);
    canvas.drawCircle(Offset(s.width*.7, s.height*.3), r, dark);
    canvas.drawCircle(Offset(s.width*.3, s.height*.7), r, dark);
    canvas.drawCircle(Offset(s.width*.7, s.height*.7), r, green);
  }
  @override bool shouldRepaint(covariant CustomPainter _) => false;
}

class _SparklinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(.55)..strokeWidth = 1.5
      ..style = PaintingStyle.stroke..strokeJoin = StrokeJoin.round;
    final pts = [
      Offset(0,s.height*.6), Offset(s.width*.1,s.height*.3), Offset(s.width*.2,s.height*.5),
      Offset(s.width*.35,s.height*.2), Offset(s.width*.5,s.height*.55), Offset(s.width*.65,s.height*.3),
      Offset(s.width*.8,s.height*.5), Offset(s.width*.9,s.height*.25), Offset(s.width,s.height*.4),
    ];
    final path = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (int i=1; i<pts.length; i++) {
      path.lineTo(pts[i].dx, pts[i].dy);
    }
    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(covariant CustomPainter _) => false;
}