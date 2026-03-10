import 'package:flutter/material.dart';
import 'package:hospital_management/core/app_routes.dart';

// ══════════════════════════════════════════════════════════════
//  DOCTORS LISTING PAGE  —  MediCare HMS
// ══════════════════════════════════════════════════════════════

const _kPrimary = Color(0xFF1565C0);
const _kBg      = Color(0xFFF5F7FA);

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
  _DrawerItem(icon: Icons.dashboard_outlined,      label: 'Dashboard'),
  _DrawerItem(icon: Icons.list_alt_outlined,        label: 'Appointment List'),
  _DrawerItem(icon: Icons.people_outline,           label: 'Doctors'),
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
  const AppSideDrawer({super.key, this.activeItem = 'Clinics', this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: _kDrawerBg,
      child: Column(children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Row(children: [
            Container(
              width: 34, height: 34,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(Icons.local_hospital, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            const Text('MediCare', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700,
                color: Colors.white, letterSpacing: 0.3)),
            const Spacer(),
            if (onClose != null)
              GestureDetector(onTap: onClose,
                  child: const Icon(Icons.close, color: _kDrawerText, size: 18)),
          ]),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: const Color(0xFF162236), borderRadius: BorderRadius.circular(10)),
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
                  style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text('Cardiologist', style: TextStyle(color: _kDrawerText.withOpacity(0.7), fontSize: 10)),
            ])),
          ]),
        ),
        const SizedBox(height: 8),
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _DrawerSection(label: 'MAIN'),
            // ↓ onClose forwarded to every tile
            ..._mainNavItems.map((i) => _DrawerNavItem(
                item: i, isActive: i.label == activeItem, onClose: onClose)),
            const SizedBox(height: 8),
            _DrawerSection(label: 'CLINIC CENTERS'),
            ..._clinicNavItems.map((i) => _DrawerNavItem(
                item: i, isActive: i.label == activeItem, onClose: onClose)),
            const SizedBox(height: 8),
            _DrawerSection(label: 'USERS'),
            ..._userNavItems.map((i) => _DrawerNavItem(
                item: i, isActive: i.label == activeItem, onClose: onClose)),
            const SizedBox(height: 16),
          ]),
        )),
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
                color: const Color(0xFF1A0A0A), borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.withOpacity(0.2)),
              ),
              child: Row(children: const [
                Icon(Icons.logout_rounded, color: Color(0xFFEF5350), size: 18),
                SizedBox(width: 10),
                Text('Logout', style: TextStyle(color: Color(0xFFEF5350), fontSize: 13,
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
    child: Text(label, style: const TextStyle(color: _kDrawerSection, fontSize: 10,
        fontWeight: FontWeight.w700, letterSpacing: 1.2)),
  );
}

// ══════════════════════════════════════════════════════════════
//  DRAWER NAV ITEM  — navigation logic added
// ══════════════════════════════════════════════════════════════
class _DrawerNavItem extends StatefulWidget {
  final _DrawerItem item;
  final bool isActive;
  final VoidCallback? onClose;                        // ← NEW
  const _DrawerNavItem({
    required this.item,
    required this.isActive,
    this.onClose,                                     // ← NEW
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
        onTap: () => _handleTap(context),             // ← CHANGED
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.only(bottom: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: active ? _kDrawerActiveBg : _hovered ? const Color(0xFF162236) : Colors.transparent,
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
                style: TextStyle(color: active ? Colors.white : _kDrawerText, fontSize: 13,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400),
                overflow: TextOverflow.ellipsis)),
          ]),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  DATA MODEL
// ══════════════════════════════════════════════════════════════
class DoctorModel {
  final String name, specialization, avatarUrl, clinic;
  final int patientsServed;
  final double rating;
  final bool isOnline;
  const DoctorModel({
    required this.name, required this.specialization, required this.avatarUrl,
    required this.patientsServed, this.clinic = 'City Hospital',
    this.rating = 0, this.isOnline = true,
  });
}

// ══════════════════════════════════════════════════════════════
//  MAIN PAGE
// ══════════════════════════════════════════════════════════════
class DoctorsListingPage extends StatefulWidget {
  const DoctorsListingPage({super.key});
  @override
  State<DoctorsListingPage> createState() => _DoctorsListingPageState();
}

class _DoctorsListingPageState extends State<DoctorsListingPage>
    with SingleTickerProviderStateMixin {

  static const double _drawerWidth  = 240.0;
  static const double _edgeHitWidth = 24.0;
  late AnimationController _ctrl;
  late Animation<double>   _anim;
  bool   _isDragging  = false;
  double _dragStartX  = 0, _dragStartY = 0;
  bool   _dragDecided = false;

  final List<DoctorModel> _allDoctors = const [
    DoctorModel(name: 'Dr. Ayman Waleed',    specialization: 'Cardiology',       clinic: 'City Hospital', patientsServed: 124, rating: 5, avatarUrl: 'https://randomuser.me/api/portraits/men/32.jpg'),
    DoctorModel(name: 'Dr. Roro Evana',      specialization: 'Dentistry',        clinic: 'Metro Clinic',  patientsServed: 89,  rating: 4, avatarUrl: 'https://randomuser.me/api/portraits/women/44.jpg'),
    DoctorModel(name: 'Dr. Jorge Perez',     specialization: 'Dentistry',        clinic: 'City Hospital', patientsServed: 67,  rating: 4, avatarUrl: 'https://randomuser.me/api/portraits/men/52.jpg'),
    DoctorModel(name: 'Dr. Erica Mendiz',    specialization: 'General Medicine', clinic: 'Metro Clinic',  patientsServed: 203, rating: 5, avatarUrl: 'https://randomuser.me/api/portraits/women/68.jpg'),
    DoctorModel(name: 'Dr. Daniel Williams', specialization: 'Ophthalmology',    clinic: 'City Hospital', patientsServed: 45,  rating: 3, avatarUrl: 'https://randomuser.me/api/portraits/men/75.jpg'),
    DoctorModel(name: 'Dr. Sofia Martinez',  specialization: 'Cardiology',       clinic: 'Metro Clinic',  patientsServed: 156, rating: 5, avatarUrl: 'https://randomuser.me/api/portraits/women/32.jpg'),
    DoctorModel(name: 'Dr. James Chen',      specialization: 'General Medicine', clinic: 'City Hospital', patientsServed: 312, rating: 4, avatarUrl: 'https://randomuser.me/api/portraits/men/41.jpg'),
    DoctorModel(name: 'Dr. Priya Sharma',    specialization: 'Ophthalmology',    clinic: 'Metro Clinic',  patientsServed: 78,  rating: 3, avatarUrl: 'https://randomuser.me/api/portraits/women/55.jpg'),
    DoctorModel(name: 'Dr. Marcus Johnson',  specialization: 'Dentistry',        clinic: 'City Hospital', patientsServed: 190, rating: 5, avatarUrl: 'https://randomuser.me/api/portraits/men/22.jpg'),
    DoctorModel(name: 'Dr. Lena Fischer',    specialization: 'Cardiology',       clinic: 'Metro Clinic',  patientsServed: 134, rating: 4, avatarUrl: 'https://randomuser.me/api/portraits/women/19.jpg'),
  ];

  String _searchQuery     = '';
  String _selectedClinic  = 'All Clinic';
  String _selectedService = 'All Designation';
  String _selectedRating  = 'All Rating';
  int    _currentPage     = 1;
  final int _perPage      = 4;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 260));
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
    final dx = e.position.dx - _dragStartX, dy = e.position.dy - _dragStartY;
    if (!_dragDecided) {
      if (dx.abs() < 6 && dy.abs() < 6) return;
      _dragDecided = true;
      _isDragging  = dx.abs() > dy.abs() && (_dragStartX < _edgeHitWidth || _ctrl.value > 0.1);
    }
    if (!_isDragging) return;
    _ctrl.value = (_ctrl.value + e.delta.dx / _drawerWidth).clamp(0.0, 1.0);
  }
  void _onPointerUp(PointerUpEvent e) {
    if (!_isDragging) return;
    _isDragging = false; _dragDecided = false;
    final dx = e.position.dx - _dragStartX;
    if (dx > 40) _openDrawer(); else if (dx < -40) _closeDrawer();
    else if (_ctrl.value > 0.5) _openDrawer(); else _closeDrawer();
  }
  void _onPointerCancel(PointerCancelEvent e) {
    _isDragging = false; _dragDecided = false;
    _ctrl.value > 0.5 ? _openDrawer() : _closeDrawer();
  }

  List<DoctorModel> get _filtered {
    return _allDoctors.where((d) {
      final q = _searchQuery.toLowerCase();
      final matchSearch = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.specialization.toLowerCase().contains(q) ||
          d.clinic.toLowerCase().contains(q);
      final matchClinic       = _selectedClinic  == 'All Clinic'       || d.clinic == _selectedClinic;
      final matchDesignation  = _selectedService == 'All Designation'  ||
          d.specialization.toLowerCase().contains(_selectedService.toLowerCase());
      bool matchRating = true;
      if      (_selectedRating == '5 Stars')   matchRating = d.rating >= 5;
      else if (_selectedRating == '4+ Stars')  matchRating = d.rating >= 4;
      else if (_selectedRating == '3+ Stars')  matchRating = d.rating >= 3;
      return matchSearch && matchClinic && matchDesignation && matchRating;
    }).toList();
  }

  List<DoctorModel> get _paginated {
    final list = _filtered;
    if (list.isEmpty) return [];
    final start = (_currentPage - 1) * _perPage;
    if (start >= list.length) return [];
    return list.sublist(start, (start + _perPage).clamp(0, list.length));
  }

  int get _totalPages => _filtered.isEmpty ? 1 : (_filtered.length / _perPage).ceil();

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Stack(children: [

          // ══ Main content ════════════════════════════════════
          Column(children: [
            _TopNav(isWide: isWide, onMenuTap: _toggleDrawer),
            _BreadcrumbBanner(isWide: isWide),
            Expanded(
              child: Listener(
                onPointerDown:   _onPointerDown,
                onPointerMove:   _onPointerMove,
                onPointerUp:     _onPointerUp,
                onPointerCancel: _onPointerCancel,
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 16, vertical: 28),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    _FilterBar(
                      selectedClinic: _selectedClinic, selectedService: _selectedService,
                      selectedRating: _selectedRating, isWide: isWide,
                      onClinicChanged:  (v) => setState(() => _selectedClinic  = v ?? _selectedClinic),
                      onServiceChanged: (v) => setState(() => _selectedService = v ?? _selectedService),
                      onRatingChanged:  (v) => setState(() => _selectedRating  = v ?? _selectedRating),
                      onSearch: (v) => setState(() { _searchQuery = v; _currentPage = 1; }),
                    ),
                    const SizedBox(height: 32),
                    _DoctorsGrid(doctors: _paginated, crossAxisCount: isWide ? 4 : 2),
                    const SizedBox(height: 16),
                    _ResultsRow(
                      total: _filtered.length, page: _currentPage,
                      perPage: _perPage, totalPages: _totalPages,
                      onPageChanged: (p) => setState(() => _currentPage = p),
                    ),
                    const SizedBox(height: 32),
                  ]),
                ),
              ),
            ),
          ]),

          // ══ Scrim + drawer ══════════════════════════════════
          AnimatedBuilder(
            animation: _anim,
            builder: (_, __) {
              final p = _anim.value;
              if (p == 0.0) return const SizedBox.shrink();
              return Stack(children: [
                GestureDetector(onTap: _closeDrawer,
                    child: Container(color: Colors.black.withOpacity(0.52 * p))),
                Positioned(
                  top: 0, bottom: 0, left: 0, width: _drawerWidth,
                  child: Transform.translate(
                    offset: Offset(_drawerWidth * (p - 1.0), 0),
                    child: AppSideDrawer(activeItem: 'Clinics', onClose: _closeDrawer),
                  ),
                ),
              ]);
            },
          ),

          // ══ Edge swipe zone ═════════════════════════════════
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
//  TOP NAV
// ══════════════════════════════════════════════════════════════
class _TopNav extends StatelessWidget {
  final bool isWide;
  final VoidCallback? onMenuTap;
  const _TopNav({required this.isWide, this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, height: 64,
      padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 16),
      child: Row(children: [
        GestureDetector(
          onTap: onMenuTap, behavior: HitTestBehavior.opaque,
          child: Container(width: 40, height: 40, alignment: Alignment.center,
              child: const Icon(Icons.menu_rounded, color: Color(0xFF4A5568), size: 24)),
        ),
        const SizedBox(width: 8),
        Container(
          width: 34, height: 34,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.local_hospital, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 8),
        const Text('MediCare', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: _kPrimary)),
        if (isWide) ...[
          const SizedBox(width: 40),
          ..._navLabels.map((item) => _NavItem(label: item, isActive: item == 'Doctors')),
          const Spacer(),
          SizedBox(width: 180, height: 36,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...', hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                prefixIcon: Icon(Icons.search, color: Colors.grey.shade400, size: 16),
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: Colors.grey.shade200)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: Colors.grey.shade200)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: _kPrimary)),
                filled: true, fillColor: _kBg,
              ),
              style: const TextStyle(fontSize: 12),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(8)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Text('🇺🇸', style: TextStyle(fontSize: 13)),
              const SizedBox(width: 4),
              Text('EN', style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
              Icon(Icons.keyboard_arrow_down, size: 14, color: Colors.grey.shade500),
            ]),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: _kPrimary, foregroundColor: Colors.white, elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Login', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          ),
        ] else ...[
          const Spacer(),
          Icon(Icons.notifications_none_rounded, color: Colors.grey.shade500, size: 22),
          const SizedBox(width: 8),
          CircleAvatar(radius: 16, backgroundColor: const Color(0xFFDEEAFF),
              child: const Icon(Icons.person_outline, color: _kPrimary, size: 18)),
        ],
      ]),
    );
  }
}

const _navLabels = ['Home', 'Category', 'Services', 'Clinics', 'Doctors'];

class _NavItem extends StatelessWidget {
  final String label;
  final bool isActive;
  const _NavItem({required this.label, this.isActive = false});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(label, style: TextStyle(fontSize: 13,
          fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          color: isActive ? _kPrimary : const Color(0xFF4A5568))),
      const SizedBox(height: 2),
      if (isActive) Container(height: 2, width: 24,
          decoration: BoxDecoration(color: _kPrimary, borderRadius: BorderRadius.circular(2))),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  BREADCRUMB
// ══════════════════════════════════════════════════════════════
class _BreadcrumbBanner extends StatelessWidget {
  final bool isWide;
  const _BreadcrumbBanner({required this.isWide});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity, color: const Color(0xFFEBF0FF),
    padding: EdgeInsets.symmetric(vertical: 16, horizontal: isWide ? 48 : 16),
    child: Row(children: [
      Text('Home', style: TextStyle(fontSize: 13, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Icon(Icons.chevron_right, size: 16, color: Colors.grey.shade400)),
      const Text('Doctors', style: TextStyle(fontSize: 13, color: _kPrimary, fontWeight: FontWeight.w600)),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  FILTER BAR
// ══════════════════════════════════════════════════════════════
class _FilterBar extends StatelessWidget {
  final String selectedClinic, selectedService, selectedRating;
  final bool isWide;
  final ValueChanged<String?> onClinicChanged, onServiceChanged, onRatingChanged;
  final ValueChanged<String> onSearch;
  const _FilterBar({
    required this.selectedClinic, required this.selectedService, required this.selectedRating,
    required this.isWide, required this.onClinicChanged, required this.onServiceChanged,
    required this.onRatingChanged, required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    final dropdowns = Row(children: [
      Expanded(child: _FilterDropdown(value: selectedClinic,  items: const ['All Clinic',       'City Hospital', 'Metro Clinic'],                                         onChanged: onClinicChanged)),
      const SizedBox(width: 10),
      Expanded(child: _FilterDropdown(value: selectedService, items: const ['All Designation', 'Cardiology', 'Dentistry', 'General Medicine', 'Ophthalmology'],           onChanged: onServiceChanged)),
      const SizedBox(width: 10),
      Expanded(child: _FilterDropdown(value: selectedRating,  items: const ['All Rating',       '5 Stars', '4+ Stars', '3+ Stars'],                                       onChanged: onRatingChanged)),
    ]);
    final searchBox = SizedBox(height: 44,
      child: TextField(
        onChanged: onSearch,
        decoration: InputDecoration(
          hintText: 'Search doctors...', hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12),
          prefixIcon: Icon(Icons.search, color: Colors.grey.shade400, size: 18),
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade200)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: _kPrimary, width: 1.5)),
          filled: true, fillColor: Colors.white,
        ),
        style: const TextStyle(fontSize: 13),
      ),
    );
    if (isWide) {
      return Row(children: [
        const Text('Filter By:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF2D3748))),
        const SizedBox(width: 16), Expanded(child: dropdowns), const SizedBox(width: 16),
        SizedBox(width: 220, child: searchBox),
      ]);
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Filter By:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF2D3748))),
      const SizedBox(height: 10), dropdowns, const SizedBox(height: 10), searchBox,
    ]);
  }
}

class _FilterDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  const _FilterDropdown({required this.value, required this.items, required this.onChanged});
  @override
  Widget build(BuildContext context) => Container(
    height: 44, padding: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 4, offset: const Offset(0, 2))]),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(value: value, isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey.shade500),
          style: const TextStyle(fontSize: 12, color: Color(0xFF4A5568)),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, overflow: TextOverflow.ellipsis))).toList(),
          onChanged: onChanged),
    ),
  );
}

// ══════════════════════════════════════════════════════════════
//  DOCTORS GRID
// ══════════════════════════════════════════════════════════════
class _DoctorsGrid extends StatelessWidget {
  final List<DoctorModel> doctors;
  final int crossAxisCount;
  const _DoctorsGrid({required this.doctors, required this.crossAxisCount});
  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) {
      return SizedBox(height: 200, child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.search_off, size: 48, color: Colors.grey.shade300),
        const SizedBox(height: 12),
        Text('No doctors found', style: TextStyle(color: Colors.grey.shade400, fontSize: 15)),
      ])));
    }
    return GridView.builder(
      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount, crossAxisSpacing: 16, mainAxisSpacing: 16,
        childAspectRatio: crossAxisCount == 4 ? 0.75 : 0.68,
      ),
      itemCount: doctors.length,
      itemBuilder: (context, i) => _DoctorCard(doctor: doctors[i]),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  DOCTOR CARD
// ══════════════════════════════════════════════════════════════
class _DoctorCard extends StatefulWidget {
  final DoctorModel doctor;
  const _DoctorCard({required this.doctor});
  @override
  State<_DoctorCard> createState() => _DoctorCardState();
}

class _DoctorCardState extends State<_DoctorCard> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final d = widget.doctor;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200), curve: Curves.easeOut,
        transform: _hovered ? (Matrix4.identity()..translate(0.0, -4.0)) : Matrix4.identity(),
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(_hovered ? 0.12 : 0.055),
              blurRadius: _hovered ? 24 : 10, offset: const Offset(0, 4), spreadRadius: _hovered ? 2 : 0)],
          border: Border.all(color: _hovered ? _kPrimary.withOpacity(0.2) : Colors.transparent, width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Stack(clipBehavior: Clip.none, children: [
              Container(
                width: 76, height: 76,
                decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFE3F0FF),
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [BoxShadow(color: _kPrimary.withOpacity(0.15), blurRadius: 12, offset: const Offset(0, 4))]),
                child: ClipOval(child: Image.network(d.avatarUrl, fit: BoxFit.cover,
                  loadingBuilder: (_, child, progress) {
                    if (progress == null) return child;
                    return Center(child: SizedBox(width: 20, height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blue.shade200)));
                  },
                  errorBuilder: (_, __, ___) => Icon(Icons.person, size: 38, color: Colors.blue.shade200),
                )),
              ),
              Positioned(bottom: 2, right: 2,
                  child: Container(width: 14, height: 14,
                      decoration: BoxDecoration(color: const Color(0xFF22C55E), shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2)))),
            ]),
            const SizedBox(height: 12),
            Text(d.name, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                    color: Color(0xFF1A202C), height: 1.3)),
            const SizedBox(height: 4),
            Text(d.specialization, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11, color: Colors.grey.shade500, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  if (i < d.rating.floor()) return const Icon(Icons.star,        color: Color(0xFFF59E0B), size: 14);
                  if (i < d.rating)         return const Icon(Icons.star_half,   color: Color(0xFFF59E0B), size: 14);
                  return                           const Icon(Icons.star_border, color: Color(0xFFF59E0B), size: 14);
                })),
            const SizedBox(height: 8),
            Divider(color: Colors.grey.shade100, height: 1),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.people_alt_outlined, size: 13, color: _kPrimary.withOpacity(0.8)),
              const SizedBox(width: 4),
              Text('${d.patientsServed} Patient Served',
                  style: const TextStyle(fontSize: 11, color: _kPrimary, fontWeight: FontWeight.w600)),
            ]),
            const SizedBox(height: 10),
            SizedBox(width: double.infinity, height: 32,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _hovered ? _kPrimary : const Color(0xFFEBF0FF),
                  foregroundColor: _hovered ? Colors.white : _kPrimary,
                  elevation: 0, padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Book Appointment',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  RESULTS ROW
// ══════════════════════════════════════════════════════════════
class _ResultsRow extends StatelessWidget {
  final int total, page, perPage, totalPages;
  final ValueChanged<int> onPageChanged;
  const _ResultsRow({required this.total, required this.page, required this.perPage,
    required this.totalPages, required this.onPageChanged});
  @override
  Widget build(BuildContext context) {
    final start = total == 0 ? 0 : (page - 1) * perPage + 1;
    final end   = (page * perPage).clamp(0, total);
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text('Showing $start to $end of $total entries',
          style: const TextStyle(fontSize: 12, color: Color(0xFF718096))),
      Row(children: [
        _PageBtn(onTap: page > 1 ? () => onPageChanged(page - 1) : null,
            child: const Icon(Icons.chevron_left, size: 16)),
        const SizedBox(width: 4),
        ...List.generate(totalPages, (i) {
          final p = i + 1;
          return Padding(padding: const EdgeInsets.only(right: 4),
              child: _PageBtn(isActive: p == page, onTap: () => onPageChanged(p),
                  child: Text('$p', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                      color: p == page ? Colors.white : const Color(0xFF4A5568)))));
        }),
        _PageBtn(onTap: page < totalPages ? () => onPageChanged(page + 1) : null,
            child: const Icon(Icons.chevron_right, size: 16)),
      ]),
    ]);
  }
}

class _PageBtn extends StatefulWidget {
  final Widget child;
  final bool isActive;
  final VoidCallback? onTap;
  const _PageBtn({required this.child, required this.onTap, this.isActive = false});
  @override
  State<_PageBtn> createState() => _PageBtnState();
}

class _PageBtnState extends State<_PageBtn> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 32, height: 32,
          decoration: BoxDecoration(
            color: widget.isActive ? _kPrimary : _hovered && enabled ? const Color(0xFFEBF0FF) : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: widget.isActive ? _kPrimary : Colors.grey.shade200),
          ),
          child: Center(child: IconTheme(
            data: IconThemeData(
                color: widget.isActive ? Colors.white : enabled ? const Color(0xFF4A5568) : Colors.grey.shade300,
                size: 15),
            child: widget.child,
          )),
        ),
      ),
    );
  }
}