import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:hospital_management/core/app_routes.dart';

// ══════════════════════════════════════════════════════════════
//  MEDICAL ADMIN DASHBOARD  ·  MediCare HMS
//  Dependency: fl_chart: ^0.69.0
// ══════════════════════════════════════════════════════════════

// ─── Palette ──────────────────────────────────────────────────
const _cPrimary = Color(0xFF3B82F6);
const _cBg      = Color(0xFFF1F5F9);
const _cCard    = Colors.white;
const _cText    = Color(0xFF0F172A);
const _cSub     = Color(0xFF64748B);
const _cDivider = Color(0xFFE2E8F0);

// Donut colours
const _cCancelled = Color(0xFFEF4444);
const _cConfirmed = Color(0xFF06B6D4);
const _cPending   = Color(0xFFF59E0B);
const _cCompleted = Color(0xFF22C55E);
const _cCheckIn   = Color(0xFF3B82F6);

// ── Drawer palette ────────────────────────────────────────────
const _kDrawerBg         = Color(0xFF0F1B2D);
const _kDrawerActiveBg   = Color(0xFF1A3A5C);
const _kDrawerActiveText = Color(0xFF4FC3F7);
const _kDrawerText       = Color(0xFFB0BEC5);
const _kDrawerSection    = Color(0xFF546E7A);

// ── Drawer navigation route map ───────────────────────────────
const Map<String, String> _kRoutes = {
  'Dashboard':        AppRoutes.adminDashboard,
  'Appointment List': AppRoutes.appointments,
  'Doctors':          AppRoutes.doctorDashboard,
  'Clinics':          AppRoutes.clinics,
  'Categories':       AppRoutes.categories,
  'Services':         AppRoutes.services,
  'Patient':          AppRoutes.patientDashboard,
  // FAQ, Clinic Admin, Billing Record intentionally omitted until pages exist
};

// ══════════════════════════════════════════════════════════════
//  SIDE DRAWER
// ══════════════════════════════════════════════════════════════
class _NavEntry {
  final IconData icon;
  final String label;
  const _NavEntry({required this.icon, required this.label});
}

const _mainEntries = [
  _NavEntry(icon: Icons.dashboard_outlined,     label: 'Dashboard'),
  _NavEntry(icon: Icons.list_alt_outlined,       label: 'Appointment List'),
  _NavEntry(icon: Icons.people_outline,          label: 'Doctors'),
];
const _clinicEntries = [
  _NavEntry(icon: Icons.local_hospital_outlined,   label: 'Clinics'),
  _NavEntry(icon: Icons.category_outlined,         label: 'Categories'),
  _NavEntry(icon: Icons.medical_services_outlined, label: 'Services'),
];
const _userEntries = [
  _NavEntry(icon: Icons.person_outline,                label: 'Patient'),
  _NavEntry(icon: Icons.help_outline,                  label: 'FAQ'),
  _NavEntry(icon: Icons.admin_panel_settings_outlined, label: 'Clinic Admin'),
  _NavEntry(icon: Icons.receipt_long_outlined,         label: 'Billing Record'),
];

class AppSideDrawer extends StatelessWidget {
  final String activeItem;
  final VoidCallback? onClose;
  const AppSideDrawer({super.key, this.activeItem = 'Dashboard', this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: _kDrawerBg,
      child: Column(children: [
        // ── Logo ──────────────────────────────────────────
        Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Row(children: [
            Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(Icons.local_hospital,
                  color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            const Text('MediCare',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700,
                    color: Colors.white, letterSpacing: 0.3)),
            const Spacer(),
            if (onClose != null)
              GestureDetector(
                onTap: onClose,
                child: const Icon(Icons.close, color: _kDrawerText, size: 18),
              ),
          ]),
        ),

        // ── Profile card ──────────────────────────────────
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
              color: const Color(0xFF162236),
              borderRadius: BorderRadius.circular(10)),
          child: Row(children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A5F),
                shape: BoxShape.circle,
                border: Border.all(
                    color: _kDrawerActiveText.withOpacity(0.4), width: 1.5),
              ),
              child: const Icon(Icons.person, color: _kDrawerActiveText, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Mr. Siddharth Sharma',
                      style: TextStyle(color: Colors.white, fontSize: 12,
                          fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text('Admin',
                      style: TextStyle(
                          color: _kDrawerText.withOpacity(0.7), fontSize: 10)),
                ],
              ),
            ),
          ]),
        ),

        const SizedBox(height: 8),

        // ── Nav items ─────────────────────────────────────
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DrawerSectionLabel(label: 'MAIN'),
                ..._mainEntries.map((i) => _DrawerNavTile(
                    item: i, isActive: i.label == activeItem, onClose: onClose)),
                const SizedBox(height: 8),
                _DrawerSectionLabel(label: 'CLINIC CENTERS'),
                ..._clinicEntries.map((i) => _DrawerNavTile(
                    item: i, isActive: i.label == activeItem, onClose: onClose)),
                const SizedBox(height: 8),
                _DrawerSectionLabel(label: 'USERS'),
                ..._userEntries.map((i) => _DrawerNavTile(
                    item: i, isActive: i.label == activeItem, onClose: onClose)),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),

        // ── Logout ────────────────────────────────────────
        // ✅ CHANGED: onTap now closes drawer (if open) and navigates to login,
        //    clearing the entire navigation stack so user cannot go back.
        Container(
          margin: const EdgeInsets.all(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              onClose?.call(); // close drawer overlay if visible
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.login,
                    (route) => false,
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A0A0A),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.withOpacity(0.2)),
              ),
              child: Row(children: const [
                Icon(Icons.logout_rounded, color: Color(0xFFEF5350), size: 18),
                SizedBox(width: 10),
                Text('Logout',
                    style: TextStyle(color: Color(0xFFEF5350), fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _DrawerSectionLabel extends StatelessWidget {
  final String label;
  const _DrawerSectionLabel({required this.label});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 4, 0, 6),
    child: Text(label,
        style: const TextStyle(color: _kDrawerSection, fontSize: 10,
            fontWeight: FontWeight.w700, letterSpacing: 1.2)),
  );
}

// ══════════════════════════════════════════════════════════════
//  DRAWER NAV TILE  — navigation logic added
// ══════════════════════════════════════════════════════════════
class _DrawerNavTile extends StatefulWidget {
  final _NavEntry item;
  final bool isActive;
  final VoidCallback? onClose;
  const _DrawerNavTile({
    required this.item,
    required this.isActive,
    this.onClose,
  });
  @override
  State<_DrawerNavTile> createState() => _DrawerNavTileState();
}

class _DrawerNavTileState extends State<_DrawerNavTile> {
  bool _hovered = false;

  void _handleTap(BuildContext context) {
    // Guard 1 — already on this page, do nothing
    if (widget.isActive) return;

    // Guard 2 — no route registered yet (FAQ, Clinic Admin, Billing Record)
    final route = _kRoutes[widget.item.label];
    if (route == null) return;

    // Close drawer before navigating
    widget.onClose?.call();

    // Replace current route — prevents duplicate stacking
    Navigator.of(context, rootNavigator: true).pushReplacementNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.isActive;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => _handleTap(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.only(bottom: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: active
                ? _kDrawerActiveBg
                : _hovered ? const Color(0xFF162236) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: active
                ? const Border(
                left: BorderSide(color: _kDrawerActiveText, width: 3))
                : null,
          ),
          child: Row(children: [
            Icon(widget.item.icon, size: 18,
                color: active ? _kDrawerActiveText : _kDrawerText),
            const SizedBox(width: 12),
            Expanded(child: Text(widget.item.label,
                style: TextStyle(
                    color: active ? Colors.white : _kDrawerText,
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400),
                overflow: TextOverflow.ellipsis)),
          ]),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  MODELS
// ══════════════════════════════════════════════════════════════
class UpcomingAppt {
  final String date, time, patient, clinic, doctor;
  const UpcomingAppt({required this.date, required this.time,
    required this.patient, required this.clinic, required this.doctor});
}

class PaymentRecord {
  final String patient, dateTime, clinic, service, method, status;
  final double price;
  const PaymentRecord({required this.patient, required this.dateTime,
    required this.clinic, required this.service, required this.price,
    required this.method, required this.status});
}

class ClinicAdmin {
  final String name, date, avatar;
  const ClinicAdmin({required this.name, required this.date, required this.avatar});
}

typedef _DonutSlice = ({String label, double value, Color color});
typedef _KpiData    = ({String label, String value, IconData icon, Color color});

// ══════════════════════════════════════════════════════════════
//  MOCK DATA
// ══════════════════════════════════════════════════════════════
const _kKpis = <_KpiData>[
  (label:'TOTAL APPOINTMENTS',    value:'55',      icon:Icons.calendar_month_outlined,        color:Color(0xFF3B82F6)),
  (label:'TOTAL ACTIVE SERVICES', value:'49',      icon:Icons.check_circle_outline,            color:Color(0xFF06B6D4)),
  (label:'ACTIVE CLINIC ADMINS',  value:'6',       icon:Icons.admin_panel_settings_outlined,  color:Color(0xFF8B5CF6)),
  (label:'TOTAL CLINIC',          value:'6',       icon:Icons.local_hospital_outlined,        color:Color(0xFF22C55E)),
  (label:'TOTAL PATIENTS',        value:'21',      icon:Icons.personal_injury_outlined,       color:Color(0xFF3B82F6)),
  (label:'TOTAL DOCTORS',         value:'5',       icon:Icons.medical_services_outlined,      color:Color(0xFF8B5CF6)),
  (label:'CLINIC EARNING',        value:'\$201',   icon:Icons.store_outlined,                 color:Color(0xFFF59E0B)),
  (label:'DOCTOR EARNING',        value:'\$1,680', icon:Icons.store_outlined,                 color:Color(0xFFF59E0B)),
  (label:'TOTAL REVENUE',         value:'\$4,350', icon:Icons.savings_outlined,               color:Color(0xFF22C55E)),
];

const _kDonut = <_DonutSlice>[
  (label:'Cancelled', value:5.0,  color:_cCancelled),
  (label:'Confirmed', value:10.0, color:_cConfirmed),
  (label:'Pending',   value:15.0, color:_cPending),
  (label:'Completed', value:20.0, color:_cCompleted),
  (label:'Check In',  value:5.0,  color:_cCheckIn),
];

const _kRevenue = <double>[200, 3800, 3650, 800, 220, 150, 180, 160, 145, 135, 120, 100];
const _kMonths  = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];

const _kUpcoming = <UpcomingAppt>[
  UpcomingAppt(date:'2026-04-11', time:'12:01 PM', patient:'Mohamed Mahmoud', clinic:'VisionPlus Eye Clinic',  doctor:'Roro Evana'),
  UpcomingAppt(date:'2026-04-13', time:'10:00 AM', patient:'Bentley Howard',  clinic:'HeartCare Center',       doctor:'Dr. Ayman'),
  UpcomingAppt(date:'2026-04-15', time:'02:30 PM', patient:'Emma Davis',      clinic:'City Dental',            doctor:'Dr. Jorge'),
  UpcomingAppt(date:'2026-04-18', time:'09:00 AM', patient:'Robert Martin',   clinic:'Metro Hospital',         doctor:'Dr. Sarah Lee'),
];

const _kAdmins = <ClinicAdmin>[
  ClinicAdmin(name:'Liam Long',      date:'2026-02-11 At 12:01 PM', avatar:'https://randomuser.me/api/portraits/men/32.jpg'),
  ClinicAdmin(name:'Ken Simon',      date:'2026-02-11 At 12:01 PM', avatar:'https://randomuser.me/api/portraits/men/44.jpg'),
  ClinicAdmin(name:'Susan Williams', date:'2026-02-11 At 12:01 PM', avatar:'https://randomuser.me/api/portraits/women/68.jpg'),
  ClinicAdmin(name:'Roberto Gorden', date:'2026-02-11 At 12:01 PM', avatar:'https://randomuser.me/api/portraits/men/75.jpg'),
];

const _kPayments = <PaymentRecord>[
  PaymentRecord(patient:'John Doe',         dateTime:'2026-02-27 At 1:15 PM', clinic:'HeartCare & OrthoCare Center', service:'Cardiac Ablation',    price:150, method:'Cash', status:'Pending'),
  PaymentRecord(patient:'Bentley Howard',   dateTime:'2026-02-25 At 4:30 PM', clinic:'HeartCare & OrthoCare Center', service:'Angioplasty',         price:150, method:'Cash', status:'Paid'),
  PaymentRecord(patient:'Mohamed Mahmoud', dateTime:'2026-02-25 At 2:15 PM', clinic:'HeartCare & OrthoCare Center', service:'Echocardiography',    price:150, method:'Cash', status:'Pending'),
  PaymentRecord(patient:'Mohamed Mahmoud', dateTime:'2026-02-25 At 3:30 PM', clinic:'HeartCare & OrthoCare Center', service:'Cardiac Consultation', price:150, method:'Cash', status:'Pending'),
];

// ══════════════════════════════════════════════════════════════
//  ROOT PAGE
// ══════════════════════════════════════════════════════════════
class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});
  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage>
    with SingleTickerProviderStateMixin {

  static const double _drawerWidth  = 240.0;
  static const double _edgeHitWidth = 24.0;
  late AnimationController _ctrl;
  late Animation<double>   _anim;
  bool   _isDragging  = false;
  double _dragStartX  = 0, _dragStartY = 0;
  bool   _dragDecided = false;

  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 260));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOutCubic);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _openDrawer()   => _ctrl.fling(velocity:  1.0);
  void _closeDrawer()  => _ctrl.fling(velocity: -1.0);
  void _toggleDrawer() => _ctrl.value > 0.5 ? _closeDrawer() : _openDrawer();

  void _onPointerDown(PointerDownEvent e) {
    _dragStartX = e.position.dx; _dragStartY = e.position.dy;
    _isDragging = false; _dragDecided = false;
  }
  void _onPointerMove(PointerMoveEvent e) {
    final dx = e.position.dx - _dragStartX;
    final dy = e.position.dy - _dragStartY;
    if (!_dragDecided) {
      if (dx.abs() < 6 && dy.abs() < 6) return;
      _dragDecided = true;
      _isDragging = dx.abs() > dy.abs() &&
          (_dragStartX < _edgeHitWidth || _ctrl.value > 0.1);
    }
    if (!_isDragging) return;
    _ctrl.value = (_ctrl.value + e.delta.dx / _drawerWidth).clamp(0.0, 1.0);
  }
  void _onPointerUp(PointerUpEvent e) {
    if (!_isDragging) return;
    _isDragging = false; _dragDecided = false;
    final dx = e.position.dx - _dragStartX;
    if (dx > 40) _openDrawer();
    else if (dx < -40) _closeDrawer();
    else if (_ctrl.value > 0.5) _openDrawer();
    else _closeDrawer();
  }
  void _onPointerCancel(PointerCancelEvent e) {
    _isDragging = false; _dragDecided = false;
    _ctrl.value > 0.5 ? _openDrawer() : _closeDrawer();
  }

  @override
  Widget build(BuildContext context) {
    final W = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: _cBg,
      body: SafeArea(
        child: Stack(children: [

          Column(children: [
            _TopBar(
              onMenuTap: _toggleDrawer,
              selectedDate: _selectedDate,
              onPickDate: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
                if (d != null) setState(() => _selectedDate = d);
              },
            ),
            Expanded(
              child: Listener(
                onPointerDown:   _onPointerDown,
                onPointerMove:   _onPointerMove,
                onPointerUp:     _onPointerUp,
                onPointerCancel: _onPointerCancel,
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(W >= 1100 ? 24 : 14),
                  child: _Body(W: W),
                ),
              ),
            ),
          ]),

          AnimatedBuilder(
            animation: _anim,
            builder: (_, __) {
              final p = _anim.value;
              if (p == 0.0) return const SizedBox.shrink();
              return Stack(children: [
                GestureDetector(
                  onTap: _closeDrawer,
                  child: Container(color: Colors.black.withOpacity(0.52 * p)),
                ),
                Positioned(
                  top: 0, bottom: 0, left: 0, width: _drawerWidth,
                  child: Transform.translate(
                    offset: Offset(_drawerWidth * (p - 1.0), 0),
                    child: AppSideDrawer(
                      activeItem: 'Dashboard',
                      onClose: _closeDrawer,
                    ),
                  ),
                ),
              ]);
            },
          ),

          Positioned(
            top: 0, bottom: 0, left: 0, width: _edgeHitWidth,
            child: Listener(
              onPointerDown:   _onPointerDown,
              onPointerMove:   _onPointerMove,
              onPointerUp:     _onPointerUp,
              onPointerCancel: _onPointerCancel,
              child: const SizedBox.expand(),
            ),
          ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  TOP BAR
// ══════════════════════════════════════════════════════════════
class _TopBar extends StatelessWidget {
  final VoidCallback onMenuTap;
  final DateTime? selectedDate;
  final VoidCallback onPickDate;
  const _TopBar({
    required this.onMenuTap,
    required this.onPickDate,
    this.selectedDate,
  });

  String _fmt(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}';

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(children: [
        GestureDetector(
          onTap: onMenuTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 40, height: 40,
            alignment: Alignment.center,
            child: const Icon(Icons.menu_rounded, color: _cSub, size: 24),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['Dashboard', 'Clinics', 'Appointment List', 'Encounter']
                  .map((t) => _TopTab(label: t, active: t == 'Dashboard'))
                  .toList(),
            ),
          ),
        ),
        const SizedBox(width: 6),
        GestureDetector(
          onTap: onPickDate,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
            decoration: BoxDecoration(
                color: _cBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _cDivider)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.calendar_today_outlined, size: 12, color: _cSub),
              const SizedBox(width: 4),
              Text(
                selectedDate != null ? _fmt(selectedDate!) : 'Select Date',
                style: TextStyle(
                    fontSize: 10,
                    color: selectedDate != null ? _cText : _cSub),
              ),
            ]),
          ),
        ),
        const SizedBox(width: 5),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF07167),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: const Text('Submit',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(width: 2),
        IconButton(
            icon: const Icon(Icons.settings_outlined, size: 17, color: _cSub),
            onPressed: () {}, padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 30, minHeight: 30)),
        Stack(clipBehavior: Clip.none, children: [
          IconButton(
              icon: const Icon(Icons.notifications_outlined, size: 17, color: _cSub),
              onPressed: () {}, padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 30, minHeight: 30)),
          Positioned(top: 6, right: 6,
              child: Container(width: 6, height: 6,
                  decoration: const BoxDecoration(
                      color: Color(0xFFEF4444), shape: BoxShape.circle))),
        ]),
        const Row(mainAxisSize: MainAxisSize.min, children: [
          Text('EN', style: TextStyle(fontSize: 10, color: _cSub)),
          Icon(Icons.keyboard_arrow_down, size: 11, color: _cSub),
        ]),
        const SizedBox(width: 5),
        CircleAvatar(
          radius: 13,
          backgroundColor: _cPrimary.withOpacity(0.15),
          child: const Icon(Icons.person, color: _cPrimary, size: 15),
        ),
      ]),
    );
  }
}

class _TopTab extends StatelessWidget {
  final String label;
  final bool active;
  const _TopTab({required this.label, required this.active});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(right: 4),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: active ? _cPrimary.withOpacity(0.08) : Colors.transparent,
      borderRadius: BorderRadius.circular(6),
      border: active ? Border.all(color: _cPrimary.withOpacity(0.2)) : null,
    ),
    child: Text(label, style: TextStyle(
        fontSize: 11,
        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
        color: active ? _cPrimary : _cSub)),
  );
}

// ══════════════════════════════════════════════════════════════
//  DASHBOARD BODY
// ══════════════════════════════════════════════════════════════
class _Body extends StatelessWidget {
  final double W;
  const _Body({required this.W});
  bool get _wide => W >= 1060;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _Greeting(),
      const SizedBox(height: 6),
      const Text('Performance',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: _cText)),
      const SizedBox(height: 16),
      _wide
          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: _KpiGrid(W: W)),
        const SizedBox(width: 20),
        SizedBox(width: 300, child: _DonutCard()),
      ])
          : Column(children: [
        _KpiGrid(W: W),
        const SizedBox(height: 16),
        _DonutCard(),
      ]),
      const SizedBox(height: 20),
      _wide
          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: _RevenueCard()),
        const SizedBox(width: 20),
        SizedBox(width: 300, child: _UpcomingCard()),
      ])
          : Column(children: [
        _RevenueCard(),
        const SizedBox(height: 16),
        _UpcomingCard(),
      ]),
      const SizedBox(height: 20),
      _wide
          ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 360, child: _AdminsCard()),
        const SizedBox(width: 20),
        Expanded(child: _PaymentCard()),
      ])
          : Column(children: [
        _AdminsCard(),
        const SizedBox(height: 16),
        _PaymentCard(),
      ]),
      const SizedBox(height: 32),
    ]);
  }
}

class _Greeting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final h = DateTime.now().hour;
    final g = h < 12 ? 'Good Morning' : h < 17 ? 'Good Afternoon' : 'Good Evening';
    return Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: [
      Text('$g ', style: const TextStyle(
          fontSize: 22, fontWeight: FontWeight.w400, color: _cText)),
      const Text('Mr. Siddharth Sharma', style: TextStyle(
          fontSize: 22, fontWeight: FontWeight.w800, color: _cText)),
    ]);
  }
}

// ══════════════════════════════════════════════════════════════
//  KPI GRID
// ══════════════════════════════════════════════════════════════
class _KpiGrid extends StatelessWidget {
  final double W;
  const _KpiGrid({required this.W});

  @override
  Widget build(BuildContext context) {
    final cols = W >= 600 ? 3 : 2;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _kKpis.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: cols == 3 ? 2.4 : 1.75,
      ),
      itemBuilder: (_, i) => _KpiCard(k: _kKpis[i]),
    );
  }
}

class _KpiCard extends StatefulWidget {
  final _KpiData k;
  const _KpiCard({required this.k});
  @override
  State<_KpiCard> createState() => _KpiCardState();
}
class _KpiCardState extends State<_KpiCard> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final k = widget.k;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: _hov
            ? (Matrix4.identity()..translate(0.0, -3.0))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: _cCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: _hov ? k.color.withOpacity(0.3) : Colors.transparent,
              width: 1.5),
          boxShadow: [BoxShadow(
              color: k.color.withOpacity(_hov ? 0.14 : 0.06),
              blurRadius: _hov ? 20 : 8,
              offset: const Offset(0, 4))],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(k.label,
                        style: const TextStyle(
                            fontSize: 9.5, color: _cSub,
                            fontWeight: FontWeight.w700, letterSpacing: 0.3),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(k.value,
                          style: const TextStyle(
                              fontSize: 26, fontWeight: FontWeight.w800,
                              color: _cText, height: 1.0)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                    color: k.color.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(12)),
                child: Icon(k.icon, color: k.color, size: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  DONUT CHART CARD
// ══════════════════════════════════════════════════════════════
class _DonutCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => _Card(
    title: 'Appointment Status Distribution',
    trailing: const _YearBtn(),
    child: Column(children: [
      const SizedBox(height: 8),
      SizedBox(height: 200, child: _DonutChart()),
      const SizedBox(height: 14),
      _DonutLegend(),
    ]),
  );
}

class _DonutChart extends StatefulWidget {
  @override
  State<_DonutChart> createState() => _DonutChartState();
}
class _DonutChartState extends State<_DonutChart> {
  int _touched = -1;
  @override
  Widget build(BuildContext context) => Stack(alignment: Alignment.center, children: [
    PieChart(
      PieChartData(
        pieTouchData: PieTouchData(touchCallback: (ev, resp) {
          setState(() {
            _touched = (!ev.isInterestedForInteractions ||
                resp?.touchedSection == null)
                ? -1
                : resp!.touchedSection!.touchedSectionIndex;
          });
        }),
        sectionsSpace: 3,
        centerSpaceRadius: 62,
        sections: _kDonut.asMap().entries.map((e) {
          final touched = e.key == _touched;
          return PieChartSectionData(
            value: e.value.value,
            color: e.value.color,
            radius: touched ? 58 : 46,
            showTitle: false,
          );
        }).toList(),
      ),
      swapAnimationDuration: const Duration(milliseconds: 250),
    ),
    const Column(mainAxisSize: MainAxisSize.min, children: [
      Text('Total count',
          style: TextStyle(fontSize: 10, color: _cSub, fontWeight: FontWeight.w500)),
      SizedBox(height: 2),
      Text('55', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800,
          color: _cText, height: 1)),
    ]),
  ]);
}

class _DonutLegend extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 12, runSpacing: 6, alignment: WrapAlignment.center,
    children: _kDonut.map((d) => Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 10, height: 10,
          decoration: BoxDecoration(color: d.color, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 4),
      Text(d.label, style: const TextStyle(fontSize: 11, color: _cSub)),
    ])).toList(),
  );
}

// ══════════════════════════════════════════════════════════════
//  REVENUE LINE CHART
// ══════════════════════════════════════════════════════════════
class _RevenueCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => const _Card(
    title: 'Total Revenue',
    trailing: _YearBtn(hasArrow: true),
    child: SizedBox(height: 230, child: _LineChart()),
  );
}

class _LineChart extends StatelessWidget {
  const _LineChart();
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 12, top: 8),
    child: LineChart(
      LineChartData(
        minY: 0, maxY: 4500,
        clipData: const FlClipData.all(),
        gridData: FlGridData(
          show: true, drawVerticalLine: false,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: Colors.grey.shade100, strokeWidth: 1),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border(
            bottom: BorderSide(color: Colors.grey.shade200),
            left:   BorderSide(color: Colors.grey.shade200),
          ),
        ),
        titlesData: FlTitlesData(
          topTitles:   const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true, interval: 1,
              getTitlesWidget: (v, _) {
                final i = v.toInt();
                if (i < 0 || i >= _kMonths.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(_kMonths[i],
                      style: const TextStyle(fontSize: 10, color: _cSub)),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true, interval: 900, reservedSize: 56,
              getTitlesWidget: (v, _) => Text(
                '\$${v.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}',
                style: const TextStyle(fontSize: 9.5, color: _cSub),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => const Color(0xFF0F172A),
            getTooltipItems: (spots) => spots.map((s) => LineTooltipItem(
              '\$${s.y.toInt()}',
              const TextStyle(color: Colors.white, fontSize: 11,
                  fontWeight: FontWeight.w600),
            )).toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: _kRevenue.asMap().entries
                .map((e) => FlSpot(e.key.toDouble(), e.value))
                .toList(),
            isCurved: true, curveSmoothness: 0.40,
            preventCurveOverShooting: true,
            color: _cPrimary, barWidth: 2.5, isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                radius: 3.5, color: Colors.white,
                strokeWidth: 2, strokeColor: _cPrimary,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [_cPrimary.withOpacity(0.15), _cPrimary.withOpacity(0.0)],
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
      ),
      duration: const Duration(milliseconds: 300),
    ),
  );
}

// ══════════════════════════════════════════════════════════════
//  UPCOMING APPOINTMENTS
// ══════════════════════════════════════════════════════════════
class _UpcomingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => _Card(
    title: 'Upcoming Appointments',
    child: Column(children: _kUpcoming.map((a) => _UpcomingTile(appt: a)).toList()),
  );
}

class _UpcomingTile extends StatefulWidget {
  final UpcomingAppt appt;
  const _UpcomingTile({required this.appt});
  @override
  State<_UpcomingTile> createState() => _UpcomingTileState();
}
class _UpcomingTileState extends State<_UpcomingTile> {
  bool _hov = false;
  String _mon(int m) =>
      const ['','Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][m];
  @override
  Widget build(BuildContext context) {
    final a = widget.appt;
    final parts = a.date.split('-');
    final year = parts[0]; final mon = int.parse(parts[1]); final day = parts[2];
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 130),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: _hov ? const Color(0xFFEFF6FF) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _hov ? _cPrimary.withOpacity(0.25) : _cDivider),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
            decoration: BoxDecoration(
                color: _cPrimary.withOpacity(0.09),
                borderRadius: BorderRadius.circular(8)),
            child: Column(children: [
              Text(day, style: const TextStyle(fontSize: 18,
                  fontWeight: FontWeight.w800, color: _cPrimary, height: 1)),
              Text('${_mon(mon)} $year',
                  style: const TextStyle(fontSize: 8, color: _cSub)),
              Text(a.time, style: const TextStyle(fontSize: 8.5, color: _cSub)),
            ]),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(a.patient, style: const TextStyle(fontSize: 12,
                fontWeight: FontWeight.w700, color: _cText)),
            const SizedBox(height: 3),
            Text('Clinic: ${a.clinic}', style: const TextStyle(fontSize: 11, color: _cSub),
                maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 3),
            Text('By ${a.doctor}', style: const TextStyle(fontSize: 10.5,
                color: _cPrimary, fontWeight: FontWeight.w600)),
          ])),
          const Icon(Icons.chevron_right, size: 16, color: Color(0xFFCBD5E1)),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  CLINIC ADMINS
// ══════════════════════════════════════════════════════════════
class _AdminsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => _Card(
    title: 'Register Clinic Admin',
    child: Column(children: _kAdmins.map((a) => _AdminTile(admin: a)).toList()),
  );
}

class _AdminTile extends StatefulWidget {
  final ClinicAdmin admin;
  const _AdminTile({required this.admin});
  @override
  State<_AdminTile> createState() => _AdminTileState();
}
class _AdminTileState extends State<_AdminTile> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final a = widget.admin;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 130),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
        decoration: BoxDecoration(
          color: _hov ? const Color(0xFFEFF6FF) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _hov ? _cPrimary.withOpacity(0.2) : _cDivider),
        ),
        child: Row(children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(a.avatar),
            onBackgroundImageError: (_, __) {},
            backgroundColor: _cPrimary.withOpacity(0.1),
            child: Text(a.name[0],
                style: const TextStyle(color: _cPrimary, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(a.name, style: const TextStyle(fontSize: 12,
                fontWeight: FontWeight.w700, color: _cText)),
            Text(a.date, style: const TextStyle(fontSize: 10, color: _cSub)),
          ])),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
                color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(6)),
            child: const Text('Verified',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                    color: Color(0xFF16A34A))),
          ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  PAYMENT HISTORY
// ══════════════════════════════════════════════════════════════
class _PaymentCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => _Card(
    title: 'Payment History',
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
        headingTextStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _cText),
        dataTextStyle: const TextStyle(fontSize: 11, color: _cSub),
        columnSpacing: 18, horizontalMargin: 12,
        dataRowMinHeight: 44, dataRowMaxHeight: 54,
        dividerThickness: 0.6,
        columns: const [
          DataColumn(label: Text('Patient')),
          DataColumn(label: Text('Date Time')),
          DataColumn(label: Text('Clinic')),
          DataColumn(label: Text('Service')),
          DataColumn(label: Text('Price')),
          DataColumn(label: Text('Method')),
          DataColumn(label: Text('Status')),
        ],
        rows: _kPayments.map((p) => DataRow(cells: [
          DataCell(SizedBox(width: 140, child: Text(p.patient, overflow: TextOverflow.ellipsis))),
          DataCell(Text(p.dateTime)),
          DataCell(SizedBox(width: 170, child: Text(p.clinic, overflow: TextOverflow.ellipsis))),
          DataCell(Text(p.service)),
          DataCell(Text('\$${p.price.toInt()}',
              style: const TextStyle(fontWeight: FontWeight.w700, color: _cText))),
          DataCell(Text(p.method)),
          DataCell(_PayBadge(p.status)),
        ])).toList(),
      ),
    ),
  );
}

class _PayBadge extends StatelessWidget {
  final String status;
  const _PayBadge(this.status);
  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (status) {
      'Paid'    => (const Color(0xFFDCFCE7), const Color(0xFF16A34A)),
      'Pending' => (const Color(0xFFFEF3C7), const Color(0xFFD97706)),
      _         => (const Color(0xFFFEE2E2), const Color(0xFFDC2626)),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(5)),
      child: Text(status,
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg)),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  SHARED CARD WRAPPER
// ══════════════════════════════════════════════════════════════
class _Card extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;
  const _Card({required this.title, required this.child, this.trailing});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: _cCard, borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05),
          blurRadius: 14, offset: const Offset(0, 4))],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 14, 0),
        child: Row(children: [
          Expanded(child: Text(title, style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w700, color: _cText))),
          if (trailing != null) trailing!,
        ]),
      ),
      Padding(padding: const EdgeInsets.all(14), child: child),
    ]),
  );
}

class _YearBtn extends StatelessWidget {
  final bool hasArrow;
  const _YearBtn({this.hasArrow = false});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: _cDivider)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      const Text('Year', style: TextStyle(fontSize: 11, color: _cSub)),
      if (hasArrow)
        const Icon(Icons.keyboard_arrow_down, size: 13, color: _cSub),
    ]),
  );
}