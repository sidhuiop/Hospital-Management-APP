import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:hospital_management/core/app_routes.dart';

// ══════════════════════════════════════════════════════════════
//  DOCTOR DASHBOARD  —  MediCare HMS
//  Requires: table_calendar: ^3.1.2
// ══════════════════════════════════════════════════════════════

// Colors
const _kPrimary = Color(0xFF1565C0);
const _kBg      = Color(0xFFF1F5F9);

// Drawer colors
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
  // FAQ, Clinic Admin, Billing Record — omitted until pages exist
};

// ══════════════════════════════════════════════════════════════
//  SIDE DRAWER
// ══════════════════════════════════════════════════════════════
class _DrawerItem {
  final IconData icon;
  final String label;
  const _DrawerItem({required this.icon, required this.label});
}

const _mainNavItems = [
  _DrawerItem(icon: Icons.dashboard_outlined,   label: 'Dashboard'),
  _DrawerItem(icon: Icons.list_alt_outlined,     label: 'Appointment List'),
  _DrawerItem(icon: Icons.people_outline,        label: 'Doctors'),
];
const _clinicNavItems = [
  _DrawerItem(icon: Icons.local_hospital_outlined,   label: 'Clinics'),
  _DrawerItem(icon: Icons.category_outlined,         label: 'Categories'),
  _DrawerItem(icon: Icons.medical_services_outlined, label: 'Services'),
];
const _userNavItems = [
  _DrawerItem(icon: Icons.person_outline,                label: 'Patient'),
  _DrawerItem(icon: Icons.help_outline,                  label: 'FAQ'),
  _DrawerItem(icon: Icons.admin_panel_settings_outlined, label: 'Clinic Admin'),
  _DrawerItem(icon: Icons.receipt_long_outlined,         label: 'Billing Record'),
];

class AppSideDrawer extends StatelessWidget {
  final String activeItem;
  final VoidCallback? onClose;
  const AppSideDrawer({super.key, this.activeItem = 'Doctors', this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: _kDrawerBg,
      child: Column(children: [
        // ── Header / Logo ──────────────────────────────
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
              child: const Icon(Icons.local_hospital, color: Colors.white, size: 18),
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

        // ── User Profile Card ──────────────────────────
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF162236),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A5F), shape: BoxShape.circle,
                border: Border.all(color: _kDrawerActiveText.withOpacity(0.4), width: 1.5),
              ),
              child: const Icon(Icons.person, color: _kDrawerActiveText, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Dr. Siddharth Sharma',
                  style: TextStyle(color: Colors.white, fontSize: 12,
                      fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text('Cardiologist',
                  style: TextStyle(color: _kDrawerText.withOpacity(0.7), fontSize: 10)),
            ])),
          ]),
        ),

        const SizedBox(height: 8),

        // ── Navigation items ───────────────────────────
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const _DrawerSection(label: 'MAIN'),
              ..._mainNavItems.map((i) => _DrawerNavItem(
                  item: i, isActive: i.label == activeItem, onClose: onClose)),
              const SizedBox(height: 8),
              const _DrawerSection(label: 'CLINIC CENTERS'),
              ..._clinicNavItems.map((i) => _DrawerNavItem(
                  item: i, isActive: i.label == activeItem, onClose: onClose)),
              const SizedBox(height: 8),
              const _DrawerSection(label: 'USERS'),
              ..._userNavItems.map((i) => _DrawerNavItem(
                  item: i, isActive: i.label == activeItem, onClose: onClose)),
              const SizedBox(height: 16),
            ]),
          ),
        ),

        // ── Logout ────────────────────────────────────
        // ✅ CHANGED: onTap now closes drawer (if open) and navigates to
        //    login, clearing the entire navigation stack so the user
        //    cannot go back to the dashboard after logging out.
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
              child: const Row(children: [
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

class _DrawerSection extends StatelessWidget {
  final String label;
  const _DrawerSection({required this.label});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 4, 0, 6),
    child: Text(label,
        style: const TextStyle(color: _kDrawerSection, fontSize: 10,
            fontWeight: FontWeight.w700, letterSpacing: 1.2)),
  );
}

// ══════════════════════════════════════════════════════════════
//  DRAWER NAV ITEM  — navigation logic added
// ══════════════════════════════════════════════════════════════
class _DrawerNavItem extends StatefulWidget {
  final _DrawerItem item;
  final bool isActive;
  final VoidCallback? onClose;
  const _DrawerNavItem({
    required this.item,
    required this.isActive,
    this.onClose,
  });
  @override
  State<_DrawerNavItem> createState() => _DrawerNavItemState();
}

class _DrawerNavItemState extends State<_DrawerNavItem> {
  bool _hovered = false;

  void _handleTap(BuildContext context) {
    // Guard 1 — already on this page
    if (widget.isActive) return;
    // Guard 2 — no route registered yet (FAQ, Clinic Admin, Billing Record)
    final route = _kRoutes[widget.item.label];
    if (route == null) return;
    // Close drawer before navigating
    widget.onClose?.call();
    // rootNavigator: true — always uses the top-level HMS MaterialApp navigator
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
                ? const Border(left: BorderSide(color: _kDrawerActiveText, width: 3))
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
//  APPOINTMENT MODEL & SAMPLE DATA
// ══════════════════════════════════════════════════════════════
class AppointmentEvent {
  final String title;
  final String time;
  final String patient;
  final Color color;
  AppointmentEvent(this.title, this.time, this.patient, this.color);
}

final Map<DateTime, List<AppointmentEvent>> _kEvents = {
  _d(2026, 2, 10): [AppointmentEvent('Tooth Cleaning', '12:00 PM', 'Sarah Johnson', const Color(0xFF3B82F6))],
  _d(2026, 2, 13): [AppointmentEvent('Cardiac Consultation', '9:00 AM', 'Mike Chen', const Color(0xFF6366F1))],
  _d(2026, 2, 15): [AppointmentEvent('X-RAY', '9:20 AM', 'Emma Davis', const Color(0xFF3B82F6))],
  _d(2026, 2, 19): [
    AppointmentEvent('Cardiac Consultation', '9:15 AM', 'Tom Wilson', const Color(0xFF3B82F6)),
    AppointmentEvent('Electrophysiology Study', '11:00 AM', 'Amy Lee', const Color(0xFF22C55E)),
  ],
  _d(2026, 2, 20): [
    AppointmentEvent('Robotic Surgery', '10:15 AM', 'John Doe', const Color(0xFFF59E0B)),
    AppointmentEvent('Echocardiography', '12:30 PM', 'Lisa Park', const Color(0xFF6366F1)),
    AppointmentEvent('Cardiac Consultation', '9:15 AM', 'Ryan Kim', const Color(0xFF3B82F6)),
  ],
  _d(2026, 2, 24): [
    AppointmentEvent('Echocardiography', '10:00 AM', 'Anna White', const Color(0xFF3B82F6)),
    AppointmentEvent('Echocardiography', '11:00 AM', 'Bob Martin', const Color(0xFF6366F1)),
    AppointmentEvent('Cardiac Consultation', '2:30 PM', 'Carol Brown', const Color(0xFF22C55E)),
  ],
  _d(2026, 2, 25): [
    AppointmentEvent('Echocardiography', '9:00 AM', 'David Garcia', const Color(0xFF3B82F6)),
    AppointmentEvent('Echocardiography', '11:00 AM', 'Eve Martinez', const Color(0xFF6366F1)),
    AppointmentEvent('Cardiac Consultation', '12:45 PM', 'Frank Lewis', const Color(0xFF22C55E)),
    AppointmentEvent('Routine Check-ups', '2:30 PM', 'Grace Hall', const Color(0xFFF59E0B)),
  ],
  _d(2026, 2, 26): [AppointmentEvent('Cardiac Consultation', '9:45 AM', 'Henry Clark', const Color(0xFF3B82F6))],
  _d(2026, 2, 28): [AppointmentEvent('Echocardiography', '12:00 PM', 'Ivy Young', const Color(0xFF6366F1))],
};

DateTime _d(int y, int m, int day) => DateTime(y, m, day);
DateTime _normalize(DateTime d) => DateTime(d.year, d.month, d.day);
List<AppointmentEvent> _eventsForDay(DateTime day) => _kEvents[_normalize(day)] ?? [];

// ══════════════════════════════════════════════════════════════
//  MAIN PAGE
// ══════════════════════════════════════════════════════════════
class DoctorDashboardPage extends StatefulWidget {
  const DoctorDashboardPage({super.key});
  @override
  State<DoctorDashboardPage> createState() => _DoctorDashboardPageState();
}

class _DoctorDashboardPageState extends State<DoctorDashboardPage>
    with SingleTickerProviderStateMixin {

  // ── Drawer animation ───────────────────────────────────────
  static const double _drawerWidth  = 240.0;
  static const double _edgeHitWidth = 24.0;
  late AnimationController _ctrl;
  late Animation<double>   _anim;
  bool   _isDragging  = false;
  double _dragStartX  = 0, _dragStartY = 0;
  bool   _dragDecided = false;

  // ── Dashboard state ────────────────────────────────────────
  DateTime _focusedDay   = DateTime(2026, 2, 25);
  DateTime _selectedDay  = DateTime(2026, 2, 25);
  CalendarFormat _calFmt = CalendarFormat.month;
  String _activeTab      = 'Dashboard';

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 260));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOutCubic);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  // ── Drawer helpers ─────────────────────────────────────────
  void _openDrawer()   => _ctrl.fling(velocity:  1.0);
  void _closeDrawer()  => _ctrl.fling(velocity: -1.0);
  void _toggleDrawer() => _ctrl.value > 0.5 ? _closeDrawer() : _openDrawer();

  // ── Swipe pointer handlers ─────────────────────────────────
  void _onPointerDown(PointerDownEvent e) {
    _dragStartX = e.position.dx; _dragStartY = e.position.dy;
    _isDragging = false; _dragDecided = false;
  }
  void _onPointerMove(PointerMoveEvent e) {
    final dx = e.position.dx - _dragStartX, dy = e.position.dy - _dragStartY;
    if (!_dragDecided) {
      if (dx.abs() < 6 && dy.abs() < 6) return;
      _dragDecided = true;
      _isDragging  = dx.abs() > dy.abs() &&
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
    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Stack(children: [

          // ══ Main page content ════════════════════════════════
          Column(children: [
            _TopBar(
              activeTab: _activeTab,
              onMenuTap: _toggleDrawer,
              onTabChanged: (t) => setState(() => _activeTab = t),
            ),
            Expanded(
              child: Listener(
                onPointerDown:   _onPointerDown,
                onPointerMove:   _onPointerMove,
                onPointerUp:     _onPointerUp,
                onPointerCancel: _onPointerCancel,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _Greeting(),
                    const SizedBox(height: 20),
                    _StatsGrid(),
                    const SizedBox(height: 24),
                    _CalendarSection(
                      focusedDay: _focusedDay,
                      selectedDay: _selectedDay,
                      calendarFormat: _calFmt,
                      onDaySelected: (sel, foc) => setState(() {
                        _selectedDay = sel; _focusedDay = foc;
                      }),
                      onFormatChanged: (fmt) => setState(() => _calFmt = fmt),
                      onPageChanged:   (foc) => setState(() => _focusedDay = foc),
                    ),
                    const SizedBox(height: 16),
                    _AppointmentsPanel(selectedDay: _selectedDay),
                    const SizedBox(height: 32),
                  ]),
                ),
              ),
            ),
          ]),

          // ══ Animated scrim + sliding drawer ═════════════════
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
                      activeItem: 'Doctors',
                      onClose: _closeDrawer,
                    ),
                  ),
                ),
              ]);
            },
          ),

          // ══ Left-edge swipe zone (always on top) ════════════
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
  final String activeTab;
  final VoidCallback onMenuTap;
  final ValueChanged<String> onTabChanged;
  const _TopBar({
    required this.activeTab,
    required this.onMenuTap,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(children: [
        GestureDetector(
          onTap: onMenuTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 40, height: 40,
            alignment: Alignment.center,
            child: const Icon(Icons.menu_rounded,
                color: Color(0xFF374151), size: 24),
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['Dashboard', 'Clinics', 'Appointment List', 'Encounter']
                  .map((t) => GestureDetector(
                onTap: () => onTabChanged(t),
                child: _TabChip(label: t, isActive: t == activeTab),
              )).toList(),
            ),
          ),
        ),
        IconButton(
          icon: Icon(Icons.settings_outlined,
              size: 20, color: Colors.grey.shade500),
          onPressed: () {}, padding: EdgeInsets.zero,
        ),
        Stack(clipBehavior: Clip.none, children: [
          IconButton(
            icon: Icon(Icons.notifications_outlined,
                size: 20, color: Colors.grey.shade500),
            onPressed: () {}, padding: EdgeInsets.zero,
          ),
          Positioned(top: 8, right: 8,
              child: Container(width: 7, height: 7,
                  decoration: const BoxDecoration(
                      color: Color(0xFFEF4444), shape: BoxShape.circle))),
        ]),
        const SizedBox(width: 4),
        CircleAvatar(
          radius: 15,
          backgroundColor: const Color(0xFF3B82F6).withOpacity(0.15),
          child: const Icon(Icons.person, color: Color(0xFF3B82F6), size: 16),
        ),
      ]),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool isActive;
  const _TabChip({required this.label, required this.isActive});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(right: 4),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: isActive ? _kPrimary.withOpacity(0.08) : Colors.transparent,
      borderRadius: BorderRadius.circular(6),
      border: isActive
          ? Border.all(color: _kPrimary.withOpacity(0.2))
          : null,
    ),
    child: Text(label, style: TextStyle(
        fontSize: 12,
        fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
        color: isActive ? _kPrimary : Colors.grey.shade500)),
  );
}

// ══════════════════════════════════════════════════════════════
//  GREETING
// ══════════════════════════════════════════════════════════════
class _Greeting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final h = DateTime.now().hour;
    final greet = h < 12 ? 'Good Morning' : h < 17 ? 'Good Afternoon' : 'Good Evening';
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Wrap(children: [
        Text('$greet ',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w400,
                color: Color(0xFF374151))),
        const Text('Dr. Ayman Waleed',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800,
                color: Color(0xFF111827))),
      ]),
      const SizedBox(height: 4),
      Row(children: [
        Icon(Icons.circle, size: 6, color: Colors.grey.shade400),
        const SizedBox(width: 6),
        Text('Main  ›  Dashboard',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade400)),
      ]),
    ]);
  }
}

// ══════════════════════════════════════════════════════════════
//  STATS GRID
// ══════════════════════════════════════════════════════════════
class _StatsGrid extends StatelessWidget {
  static const _stats = [
    ('Total Appointments', '26',  Icons.calendar_today_outlined,          Color(0xFF3B82F6), Color(0xFFEFF6FF), '+12%', true),
    ('Total Patients',     '6',   Icons.people_alt_outlined,              Color(0xFF22C55E), Color(0xFFF0FDF4), '+3%',  true),
    ('Total Services',     '144', Icons.medical_services_outlined,        Color(0xFF6366F1), Color(0xFFF5F3FF), '+8%',  true),
    ('Total Earning',      '\$0', Icons.account_balance_wallet_outlined,  Color(0xFFF59E0B), Color(0xFFFFFBEB), '0%',   false),
  ];

  @override
  Widget build(BuildContext context) {
    final cols = MediaQuery.of(context).size.width >= 600 ? 4 : 2;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols, crossAxisSpacing: 12, mainAxisSpacing: 12,
        childAspectRatio: cols == 4 ? 1.55 : 1.45,
      ),
      itemCount: _stats.length,
      itemBuilder: (_, i) {
        final s = _stats[i];
        return _StatCard(label: s.$1, value: s.$2, icon: s.$3,
            color: s.$4, bg: s.$5, trend: s.$6, trendUp: s.$7);
      },
    );
  }
}

class _StatCard extends StatefulWidget {
  final String label, value, trend;
  final IconData icon;
  final Color color, bg;
  final bool trendUp;
  const _StatCard({required this.label, required this.value, required this.icon,
    required this.color, required this.bg, required this.trend, required this.trendUp});
  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: _hov ? (Matrix4.identity()..translate(0.0, -3.0)) : Matrix4.identity(),
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: widget.color.withOpacity(_hov ? 0.15 : 0.06),
              blurRadius: _hov ? 20 : 8, offset: const Offset(0, 4))],
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: Text(widget.label,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500,
                      fontWeight: FontWeight.w500, height: 1.4),
                  maxLines: 2, overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 6),
              Container(width: 36, height: 36,
                  decoration: BoxDecoration(color: widget.bg,
                      borderRadius: BorderRadius.circular(10)),
                  child: Icon(widget.icon, color: widget.color, size: 18)),
            ]),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.value,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800,
                      color: Color(0xFF111827), height: 1)),
              const SizedBox(height: 3),
              Row(children: [
                Icon(widget.trendUp ? Icons.trending_up : Icons.trending_flat,
                    size: 13,
                    color: widget.trendUp
                        ? const Color(0xFF22C55E) : Colors.grey.shade400),
                const SizedBox(width: 3),
                Text(widget.trend,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
                        color: widget.trendUp
                            ? const Color(0xFF22C55E) : Colors.grey.shade400)),
                Text(' vs last month',
                    style: TextStyle(fontSize: 9, color: Colors.grey.shade400)),
              ]),
            ]),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  CALENDAR SECTION
// ══════════════════════════════════════════════════════════════
class _CalendarSection extends StatelessWidget {
  final DateTime focusedDay, selectedDay;
  final CalendarFormat calendarFormat;
  final Function(DateTime, DateTime) onDaySelected;
  final Function(CalendarFormat) onFormatChanged;
  final Function(DateTime) onPageChanged;

  const _CalendarSection({
    required this.focusedDay, required this.selectedDay,
    required this.calendarFormat, required this.onDaySelected,
    required this.onFormatChanged, required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06),
            blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(children: [
        // ── Header ─────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(children: [
            const Icon(Icons.calendar_month, color: Color(0xFF3B82F6), size: 20),
            const SizedBox(width: 8),
            const Text('Performance Calendar',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700,
                    color: Color(0xFF111827))),
            const Spacer(),
            Container(
              decoration: BoxDecoration(color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(8)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                _FmtBtn(label: 'Month',
                    active: calendarFormat == CalendarFormat.month,
                    onTap: () => onFormatChanged(CalendarFormat.month)),
                _FmtBtn(label: 'Week',
                    active: calendarFormat == CalendarFormat.week,
                    onTap: () => onFormatChanged(CalendarFormat.week)),
              ]),
            ),
          ]),
        ),

        // ── Calendar widget ────────────────────────────
        TableCalendar<AppointmentEvent>(
          firstDay: DateTime(2020), lastDay: DateTime(2030),
          focusedDay: focusedDay,
          selectedDayPredicate: (d) => isSameDay(selectedDay, d),
          calendarFormat: calendarFormat,
          eventLoader: _eventsForDay,
          startingDayOfWeek: StartingDayOfWeek.sunday,
          onDaySelected: onDaySelected,
          onFormatChanged: onFormatChanged,
          onPageChanged: onPageChanged,
          availableCalendarFormats: const {
            CalendarFormat.month: 'Month',
            CalendarFormat.week:  'Week',
          },
          headerStyle: HeaderStyle(
            titleCentered: true, formatButtonVisible: false,
            titleTextStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700,
                color: Color(0xFF111827)),
            headerPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            leftChevronIcon: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(6)),
              child: const Icon(Icons.chevron_left, size: 18, color: Color(0xFF374151)),
            ),
            rightChevronIcon: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(6)),
              child: const Icon(Icons.chevron_right, size: 18, color: Color(0xFF374151)),
            ),
          ),
          daysOfWeekStyle: DaysOfWeekStyle(
            weekdayStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
                color: Colors.grey.shade500),
            weekendStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
                color: Colors.grey.shade400),
          ),
          calendarStyle: CalendarStyle(
            cellMargin: const EdgeInsets.all(3),
            cellPadding: EdgeInsets.zero,
            outsideDaysVisible: true,
            outsideTextStyle: TextStyle(fontSize: 12, color: Colors.grey.shade300),
            defaultTextStyle: const TextStyle(fontSize: 12, color: Color(0xFF374151)),
            weekendTextStyle: const TextStyle(fontSize: 12, color: Color(0xFF374151)),
            todayDecoration: BoxDecoration(
                color: const Color(0xFF3B82F6).withOpacity(0.12),
                shape: BoxShape.circle),
            todayTextStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                color: Color(0xFF3B82F6)),
            selectedDecoration: const BoxDecoration(
                color: Color(0xFF3B82F6), shape: BoxShape.circle),
            selectedTextStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                color: Colors.white),
            markersMaxCount: 0,
          ),
          calendarBuilders: CalendarBuilders<AppointmentEvent>(
            markerBuilder: (context, day, events) {
              if (events.isEmpty) return const SizedBox.shrink();
              return Positioned(
                bottom: 2,
                child: Row(mainAxisSize: MainAxisSize.min,
                    children: events.take(3).map((e) => Container(
                      width: 5, height: 5,
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      decoration: BoxDecoration(color: e.color, shape: BoxShape.circle),
                    )).toList()),
              );
            },
            todayBuilder: (context, day, _) => Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withOpacity(0.12),
                  shape: BoxShape.circle),
              child: Center(child: Text('${day.day}',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                      color: Color(0xFF3B82F6)))),
            ),
            selectedBuilder: (context, day, _) => Container(
              margin: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                  color: Color(0xFF3B82F6), shape: BoxShape.circle),
              child: Center(child: Text('${day.day}',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                      color: Colors.white))),
            ),
          ),
        ),

        // ── Legend ─────────────────────────────────────
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            _LegendDot(color: Color(0xFF3B82F6), label: 'Consultation'),
            SizedBox(width: 16),
            _LegendDot(color: Color(0xFF6366F1), label: 'Procedure'),
            SizedBox(width: 16),
            _LegendDot(color: Color(0xFF22C55E), label: 'Check-up'),
            SizedBox(width: 16),
            _LegendDot(color: Color(0xFFF59E0B), label: 'Surgery'),
          ]),
        ),
      ]),
    );
  }
}

class _FmtBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _FmtBtn({required this.label, required this.active, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF3B82F6) : Colors.transparent,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(label, style: TextStyle(
          fontSize: 11, fontWeight: FontWeight.w600,
          color: active ? Colors.white : Colors.grey.shade500)),
    ),
  );
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});
  @override
  Widget build(BuildContext context) => Row(children: [
    Container(width: 8, height: 8,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    const SizedBox(width: 4),
    Text(label, style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
  ]);
}

// ══════════════════════════════════════════════════════════════
//  APPOINTMENTS PANEL
// ══════════════════════════════════════════════════════════════
class _AppointmentsPanel extends StatelessWidget {
  final DateTime selectedDay;
  const _AppointmentsPanel({required this.selectedDay});

  String _fmt(DateTime d) {
    const months = ['', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[d.month]} ${d.day}, ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final events = _eventsForDay(selectedDay);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05),
            blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Row(children: [
            const Icon(Icons.event_note, color: Color(0xFF3B82F6), size: 18),
            const SizedBox(width: 8),
            Expanded(child: Text('Appointments — ${_fmt(selectedDay)}',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700,
                    color: Color(0xFF111827)),
                overflow: TextOverflow.ellipsis)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                  color: events.isEmpty
                      ? Colors.grey.shade100 : const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(8)),
              child: Text(
                events.isEmpty ? 'No events'
                    : '${events.length} event${events.length > 1 ? 's' : ''}',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
                    color: events.isEmpty
                        ? Colors.grey.shade400 : const Color(0xFF3B82F6)),
              ),
            ),
          ]),
        ),
        const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
        events.isEmpty
            ? Padding(
          padding: const EdgeInsets.all(24),
          child: Center(child: Column(children: [
            Icon(Icons.event_available_outlined,
                size: 36, color: Colors.grey.shade300),
            const SizedBox(height: 8),
            Text('No appointments on this day',
                style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
            const SizedBox(height: 4),
            Text('Tap a date with dots to see appointments',
                style: TextStyle(color: Colors.grey.shade300, fontSize: 11)),
          ])),
        )
            : ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(12),
          itemCount: events.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) => _EventTile(event: events[i]),
        ),
      ]),
    );
  }
}

class _EventTile extends StatefulWidget {
  final AppointmentEvent event;
  const _EventTile({required this.event});
  @override
  State<_EventTile> createState() => _EventTileState();
}

class _EventTileState extends State<_EventTile> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final e = widget.event;
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: _hov ? e.color.withOpacity(0.06) : e.color.withOpacity(0.04),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: e.color.withOpacity(_hov ? 0.25 : 0.12)),
        ),
        child: Row(children: [
          Container(width: 4, height: 40,
              decoration: BoxDecoration(color: e.color,
                  borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: e.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6)),
            child: Text(e.time, style: TextStyle(fontSize: 11, color: e.color,
                fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(e.title, style: const TextStyle(fontSize: 13,
                fontWeight: FontWeight.w600, color: Color(0xFF111827))),
            const SizedBox(height: 2),
            Row(children: [
              Icon(Icons.person_outline, size: 12, color: Colors.grey.shade400),
              const SizedBox(width: 3),
              Text(e.patient,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
            ]),
          ])),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(6)),
            child: const Text('Confirmed',
                style: TextStyle(fontSize: 10, color: Color(0xFF22C55E),
                    fontWeight: FontWeight.w600)),
          ),
        ]),
      ),
    );
  }
}