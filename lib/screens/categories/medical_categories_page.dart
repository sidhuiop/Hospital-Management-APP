import 'package:flutter/material.dart';
import 'package:hospital_management/core/app_routes.dart';

// ══════════════════════════════════════════════════════════════
//  MEDICAL SERVICE CATEGORIES PAGE  —  MediCare HMS
// ══════════════════════════════════════════════════════════════

const _kPrimary    = Color(0xFF1565C0);
const _kBg         = Color(0xFFF5F7FA);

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
  _DrawerItem(icon: Icons.dashboard_outlined,     label: 'Dashboard'),
  _DrawerItem(icon: Icons.list_alt_outlined,       label: 'Appointment List'),
  _DrawerItem(icon: Icons.people_outline,          label: 'Doctors'),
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
  const AppSideDrawer({super.key, this.activeItem = 'Categories', this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: _kDrawerBg,
      child: Column(children: [
        // ── Header / Logo ──────────────────────────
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

        // ── User Profile ───────────────────────────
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
                color: const Color(0xFF1E3A5F),
                shape: BoxShape.circle,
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
              Text('Cardiologist',
                  style: TextStyle(color: _kDrawerText.withOpacity(0.7), fontSize: 10)),
            ])),
          ]),
        ),

        const SizedBox(height: 8),

        // ── Navigation ────────────────────────────
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _DrawerSection(label: 'MAIN'),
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
          ),
        ),

        // ── Logout ────────────────────────────────
        // ✅ CHANGED: onTap now closes drawer (if open) and navigates to
        //    login, clearing the entire navigation stack so the user
        //    cannot go back to the dashboard after logging out.
        Container(
          margin: const EdgeInsets.all(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              onClose?.call();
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
                    style: TextStyle(color: Color(0xFFEF5350), fontSize: 13, fontWeight: FontWeight.w600)),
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
    if (widget.isActive) return;
    final route = _kRoutes[widget.item.label];
    if (route == null) return;
    widget.onClose?.call();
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
//  CATEGORY MODEL
// ══════════════════════════════════════════════════════════════
class CategoryModel {
  final String name;
  final String imageUrl;
  final int serviceCount;
  const CategoryModel({required this.name, required this.imageUrl, required this.serviceCount});
}

final List<CategoryModel> _allCategories = [
  CategoryModel(name: 'Integrative Health',        imageUrl: 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=200&q=80', serviceCount: 12),
  CategoryModel(name: 'Primary Care',              imageUrl: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=200&q=80',  serviceCount: 24),
  CategoryModel(name: 'Minimally Invasive Surgery',imageUrl: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=200&q=80', serviceCount: 8),
  CategoryModel(name: 'Osteoporosis',              imageUrl: 'https://images.unsplash.com/photo-1530026186672-2cd00ffc50fe?w=200&q=80', serviceCount: 6),
  CategoryModel(name: 'Joint Replacement',         imageUrl: 'https://images.unsplash.com/photo-1588776814546-1ffbb172ef4f?w=200&q=80', serviceCount: 9),
  CategoryModel(name: 'Pediatrics',                imageUrl: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=200&q=80',  serviceCount: 18),
  CategoryModel(name: 'Ophthalmology',             imageUrl: 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=200&q=80', serviceCount: 11),
  CategoryModel(name: 'Mohs Surgery',              imageUrl: 'https://images.unsplash.com/photo-1551190822-a9333d879b1f?w=200&q=80',  serviceCount: 4),
  CategoryModel(name: 'Oral Surgery',              imageUrl: 'https://images.unsplash.com/photo-1609840114035-3c981b782dfe?w=200&q=80', serviceCount: 7),
  CategoryModel(name: 'General Dentistry',         imageUrl: 'https://images.unsplash.com/photo-1588776814546-1ffbb172ef4f?w=200&q=80', serviceCount: 15),
  CategoryModel(name: 'Cardiology',                imageUrl: 'https://images.unsplash.com/photo-1628348070889-cb656235b4eb?w=200&q=80', serviceCount: 20),
  CategoryModel(name: 'Neurology',                 imageUrl: 'https://images.unsplash.com/photo-1559757175-0eb30cd8c063?w=200&q=80',  serviceCount: 13),
  CategoryModel(name: 'Dermatology',               imageUrl: 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=200&q=80', serviceCount: 16),
  CategoryModel(name: 'Orthopedics',               imageUrl: 'https://images.unsplash.com/photo-1530026186672-2cd00ffc50fe?w=200&q=80', serviceCount: 10),
  CategoryModel(name: 'Oncology',                  imageUrl: 'https://images.unsplash.com/photo-1579684453423-f84349ef60b0?w=200&q=80', serviceCount: 5),
  CategoryModel(name: 'Gynecology',                imageUrl: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=200&q=80',  serviceCount: 14),
  CategoryModel(name: 'Psychiatry',                imageUrl: 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=200&q=80', serviceCount: 9),
  CategoryModel(name: 'Radiology',                 imageUrl: 'https://images.unsplash.com/photo-1530026186672-2cd00ffc50fe?w=200&q=80', serviceCount: 7),
  CategoryModel(name: 'Endocrinology',             imageUrl: 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=200&q=80', serviceCount: 8),
];

// ══════════════════════════════════════════════════════════════
//  MAIN PAGE
// ══════════════════════════════════════════════════════════════
class MedicalCategoriesPage extends StatefulWidget {
  const MedicalCategoriesPage({super.key});
  @override
  State<MedicalCategoriesPage> createState() => _MedicalCategoriesPageState();
}

class _MedicalCategoriesPageState extends State<MedicalCategoriesPage>
    with SingleTickerProviderStateMixin {

  static const double _drawerWidth  = 240.0;
  static const double _edgeHitWidth = 24.0;

  late AnimationController _ctrl;
  late Animation<double>   _anim;

  bool   _isDragging  = false;
  double _dragStartX  = 0;
  double _dragStartY  = 0;
  bool   _dragDecided = false;

  final _searchCtrl = TextEditingController();
  String _searchQuery = '';
  int    _currentPage = 1;
  int    _perPage     = 10;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 260));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOutCubic);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openDrawer()   => _ctrl.fling(velocity:  1.0);
  void _closeDrawer()  => _ctrl.fling(velocity: -1.0);
  void _toggleDrawer() => _ctrl.value > 0.5 ? _closeDrawer() : _openDrawer();

  void _onPointerDown(PointerDownEvent e) {
    _dragStartX  = e.position.dx;
    _dragStartY  = e.position.dy;
    _isDragging  = false;
    _dragDecided = false;
  }

  void _onPointerMove(PointerMoveEvent e) {
    final dx = e.position.dx - _dragStartX;
    final dy = e.position.dy - _dragStartY;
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
    _isDragging  = false;
    _dragDecided = false;
    final totalDx = e.position.dx - _dragStartX;
    if      (totalDx >  40)     _openDrawer();
    else if (totalDx < -40)     _closeDrawer();
    else if (_ctrl.value > 0.5) _openDrawer();
    else                        _closeDrawer();
  }

  void _onPointerCancel(PointerCancelEvent e) {
    _isDragging  = false;
    _dragDecided = false;
    if (_ctrl.value > 0.5) _openDrawer(); else _closeDrawer();
  }

  List<CategoryModel> get _filtered {
    final q = _searchQuery.toLowerCase();
    if (q.isEmpty) return _allCategories;
    return _allCategories.where((c) => c.name.toLowerCase().contains(q)).toList();
  }

  List<CategoryModel> get _paginated {
    final list  = _filtered;
    if (list.isEmpty) return [];
    final start = (_currentPage - 1) * _perPage;
    if (start >= list.length) return [];
    return list.sublist(start, (start + _perPage).clamp(0, list.length));
  }

  int get _totalPages => (_filtered.length / _perPage).ceil().clamp(1, 999);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Stack(children: [

          // ══ Main page content ══════════════════════════════
          Column(children: [
            _TopNav(onMenuTap: _toggleDrawer),
            _BreadcrumbBanner(),
            Expanded(
              child: Listener(
                onPointerDown:   _onPointerDown,
                onPointerMove:   _onPointerMove,
                onPointerUp:     _onPointerUp,
                onPointerCancel: _onPointerCancel,
                child: LayoutBuilder(builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth > 900;
                  final isMedium  = constraints.maxWidth > 600;
                  final cols = isDesktop ? 5 : isMedium ? 3 : 2;

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 48 : 16,
                      vertical: 28,
                    ),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _TitleSearchRow(
                        isDesktop: isDesktop,
                        controller: _searchCtrl,
                        onSearch: (v) => setState(() {
                          _searchQuery = v;
                          _currentPage = 1;
                        }),
                      ),
                      const SizedBox(height: 24),
                      _paginated.isEmpty
                          ? _EmptyState()
                          : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: isDesktop ? 0.82 : isMedium ? 0.85 : 0.88,
                        ),
                        itemCount: _paginated.length,
                        itemBuilder: (_, i) => CategoryCard(category: _paginated[i]),
                      ),
                      const SizedBox(height: 24),
                      _FooterRow(
                        total: _filtered.length,
                        page: _currentPage,
                        perPage: _perPage,
                        totalPages: _totalPages,
                        onPerPageChanged: (v) => setState(() { _perPage = v; _currentPage = 1; }),
                        onPageChanged:    (p) => setState(() => _currentPage = p),
                      ),
                      const SizedBox(height: 32),
                    ]),
                  );
                }),
              ),
            ),
          ]),

          // ══ Animated scrim + drawer ════════════════════════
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
                      activeItem: 'Categories',
                      onClose: _closeDrawer,
                    ),
                  ),
                ),
              ]);
            },
          ),

          // ══ Left-edge swipe hit zone ═══════════════════════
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
  final VoidCallback? onMenuTap;
  const _TopNav({this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      color: Colors.white,
      height: 64,
      padding: EdgeInsets.symmetric(horizontal: isWide ? 48 : 16),
      child: Row(children: [
        GestureDetector(
          onTap: onMenuTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 40, height: 40,
            alignment: Alignment.center,
            child: const Icon(Icons.menu_rounded, color: Color(0xFF4A5568), size: 24),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.local_hospital, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 8),
        const Text('MediCare',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: _kPrimary)),
        if (isWide) ...[
          const SizedBox(width: 40),
          ..._navItems.map((item) => _NavItem(label: item, isActive: item == 'Category')),
          const Spacer(),
          SizedBox(width: 180, height: 36,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12),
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
              const Text('🇺🇸', style: TextStyle(fontSize: 12)),
              const SizedBox(width: 4),
              Text('EN', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              Icon(Icons.keyboard_arrow_down, size: 14, color: Colors.grey.shade400),
            ]),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: _kPrimary, foregroundColor: Colors.white,
              elevation: 0, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Login', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          ),
        ] else ...[
          const Spacer(),
          Icon(Icons.notifications_none_rounded, color: Colors.grey.shade500, size: 22),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 16, backgroundColor: const Color(0xFFDEEAFF),
            child: const Icon(Icons.person_outline, color: _kPrimary, size: 18),
          ),
        ],
      ]),
    );
  }
}

const _navItems = ['Home', 'Category', 'Services', 'Clinics', 'Doctors'];

class _NavItem extends StatelessWidget {
  final String label;
  final bool isActive;
  const _NavItem({required this.label, required this.isActive});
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
//  BREADCRUMB BANNER
// ══════════════════════════════════════════════════════════════
class _BreadcrumbBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Container(
      width: double.infinity,
      color: const Color(0xFFEBF0FF),
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: isWide ? 48 : 16),
      child: Row(children: [
        Text('Home', style: TextStyle(fontSize: 13, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Icon(Icons.chevron_right, size: 16, color: Colors.grey.shade400)),
        const Text('Category',
            style: TextStyle(fontSize: 13, color: _kPrimary, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  TITLE + SEARCH ROW
// ══════════════════════════════════════════════════════════════
class _TitleSearchRow extends StatelessWidget {
  final bool isDesktop;
  final TextEditingController controller;
  final ValueChanged<String> onSearch;
  const _TitleSearchRow({required this.isDesktop, required this.controller, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    final searchBox = SizedBox(
      height: 44,
      width: isDesktop ? 280 : double.infinity,
      child: TextField(
        controller: controller,
        onChanged: onSearch,
        decoration: InputDecoration(
          hintText: 'Search categories...',
          hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          prefixIcon: Icon(Icons.search, color: Colors.grey.shade400, size: 18),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _kPrimary, width: 1.5)),
          filled: true, fillColor: Colors.white,
        ),
        style: const TextStyle(fontSize: 13),
      ),
    );

    if (isDesktop) {
      return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('All Category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
          const SizedBox(height: 2),
          Text('Browse all medical service categories', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
        ]),
        searchBox,
      ]);
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('All Category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
      const SizedBox(height: 12),
      searchBox,
    ]);
  }
}

// ══════════════════════════════════════════════════════════════
//  CATEGORY CARD
// ══════════════════════════════════════════════════════════════
class CategoryCard extends StatefulWidget {
  final CategoryModel category;
  const CategoryCard({super.key, required this.category});
  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.category;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: _hovered ? (Matrix4.identity()..translate(0.0, -4.0)) : Matrix4.identity(),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(
              color: _hovered
                  ? const Color(0xFF1565C0).withOpacity(0.12)
                  : Colors.black.withOpacity(0.06),
              blurRadius: _hovered ? 20 : 10,
              offset: const Offset(0, 4),
              spreadRadius: _hovered ? 2 : 0,
            )],
            border: Border.all(
              color: _hovered ? const Color(0xFF1565C0).withOpacity(0.2) : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 90, height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFE8F0FE),
                  boxShadow: _hovered
                      ? [BoxShadow(color: const Color(0xFF1565C0).withOpacity(0.2), blurRadius: 16, offset: const Offset(0, 4))]
                      : [],
                  border: Border.all(
                    color: _hovered ? const Color(0xFF1565C0).withOpacity(0.3) : Colors.transparent,
                    width: 2.5,
                  ),
                ),
                child: ClipOval(child: Image.network(c.imageUrl,
                  fit: BoxFit.cover, width: 90, height: 90,
                  loadingBuilder: (_, child, progress) {
                    if (progress == null) return child;
                    return Center(child: SizedBox(width: 24, height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blue.shade200,
                            value: progress.expectedTotalBytes != null
                                ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                                : null)));
                  },
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFFE8F0FE),
                    child: Icon(Icons.medical_services_outlined, size: 36, color: Colors.blue.shade300),
                  ),
                )),
              ),
              const SizedBox(height: 14),
              Text(c.name,
                textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, height: 1.3,
                    color: _hovered ? const Color(0xFF1565C0) : const Color(0xFF1A202C)),
              ),
              const SizedBox(height: 6),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: _hovered ? const Color(0xFF1565C0) : const Color(0xFFEBF0FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('${c.serviceCount} Services',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
                        color: _hovered ? Colors.white : const Color(0xFF1565C0))),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  EMPTY STATE
// ══════════════════════════════════════════════════════════════
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 220,
    child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.search_off_rounded, size: 52, color: Colors.grey.shade300),
      const SizedBox(height: 12),
      Text('No categories found', style: TextStyle(fontSize: 15, color: Colors.grey.shade400, fontWeight: FontWeight.w500)),
      const SizedBox(height: 4),
      Text('Try a different search term', style: TextStyle(fontSize: 12, color: Colors.grey.shade300)),
    ])),
  );
}

// ══════════════════════════════════════════════════════════════
//  FOOTER ROW  (pagination)
// ══════════════════════════════════════════════════════════════
class _FooterRow extends StatelessWidget {
  final int total, page, perPage, totalPages;
  final ValueChanged<int> onPerPageChanged;
  final ValueChanged<int> onPageChanged;
  const _FooterRow({
    required this.total, required this.page, required this.perPage,
    required this.totalPages, required this.onPerPageChanged, required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final start  = total == 0 ? 0 : (page - 1) * perPage + 1;
    final end    = (page * perPage).clamp(0, total);
    final isWide = MediaQuery.of(context).size.width > 700;

    final showInfo = Row(mainAxisSize: MainAxisSize.min, children: [
      Text('Show  ', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
      _PerPageDropdown(value: perPage, onChanged: onPerPageChanged),
      Text('  entries', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
      const SizedBox(width: 16),
      Text('Showing $start to $end of $total entries',
          style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
    ]);

    final pagination = Row(mainAxisSize: MainAxisSize.min, children: [
      _PgBtn(child: const Icon(Icons.first_page, size: 16),    onTap: page > 1             ? () => onPageChanged(1)            : null),
      const SizedBox(width: 4),
      _PgBtn(child: const Icon(Icons.chevron_left, size: 16),  onTap: page > 1             ? () => onPageChanged(page - 1)     : null),
      const SizedBox(width: 4),
      ..._pageNumbers(page, totalPages).map((p) {
        if (p == -1) return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: SizedBox(width: 32, height: 32,
              child: Center(child: Text('...', style: TextStyle(color: Colors.grey.shade400, fontSize: 13)))),
        );
        return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: _PgBtn(
            isActive: p == page,
            onTap: () => onPageChanged(p),
            child: Text('$p', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                color: p == page ? Colors.white : const Color(0xFF4A5568))),
          ),
        );
      }),
      _PgBtn(child: const Icon(Icons.chevron_right, size: 16), onTap: page < totalPages ? () => onPageChanged(page + 1)     : null),
      const SizedBox(width: 4),
      _PgBtn(child: const Icon(Icons.last_page, size: 16),     onTap: page < totalPages ? () => onPageChanged(totalPages)   : null),
    ]);

    if (isWide) return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [showInfo, pagination]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Center(child: showInfo), const SizedBox(height: 12), Center(child: pagination),
    ]);
  }

  List<int> _pageNumbers(int current, int total) {
    if (total <= 7) return List.generate(total, (i) => i + 1);
    if (current <= 4) return [1, 2, 3, 4, 5, -1, total];
    if (current >= total - 3) return [1, -1, total - 4, total - 3, total - 2, total - 1, total];
    return [1, -1, current - 1, current, current + 1, -1, total];
  }
}

class _PerPageDropdown extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  const _PerPageDropdown({required this.value, required this.onChanged});
  @override
  Widget build(BuildContext context) => Container(
    height: 32, padding: const EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      color: Colors.white, border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(6),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<int>(
        value: value, isDense: true,
        icon: Icon(Icons.keyboard_arrow_down, size: 14, color: Colors.grey.shade500),
        style: const TextStyle(fontSize: 12, color: Color(0xFF374151), fontWeight: FontWeight.w600),
        items: [5, 10, 15, 20].map((n) => DropdownMenuItem(value: n, child: Text('$n'))).toList(),
        onChanged: (v) => v != null ? onChanged(v) : null,
      ),
    ),
  );
}

class _PgBtn extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool isActive;
  const _PgBtn({required this.child, this.onTap, this.isActive = false});
  @override
  State<_PgBtn> createState() => _PgBtnState();
}

class _PgBtnState extends State<_PgBtn> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 32, height: 32,
          decoration: BoxDecoration(
            color: widget.isActive ? _kPrimary : _hov && enabled ? const Color(0xFFEBF0FF) : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: widget.isActive ? _kPrimary : Colors.grey.shade200),
          ),
          child: Center(child: IconTheme(
            data: IconThemeData(
              color: widget.isActive ? Colors.white : enabled ? const Color(0xFF374151) : Colors.grey.shade300,
              size: 15,
            ),
            child: DefaultTextStyle(
              style: TextStyle(color: widget.isActive ? Colors.white : enabled ? const Color(0xFF374151) : Colors.grey.shade300),
              child: widget.child,
            ),
          )),
        ),
      ),
    );
  }
}