import 'package:flutter/material.dart';
import 'package:hospital_management/core/app_routes.dart';

// ══════════════════════════════════════════════════════════════
//  APPOINTMENT LIST  —  MediCare HMS
//  ✅ FIXED: kSharedAppointments is now a public global list
//  so ServicesPage can insert bookings directly into it.
// ══════════════════════════════════════════════════════════════

const _kHeader  = Color(0xFF5A6ACF);
const _kPrimary = Color(0xFF1565C0);
const _kBg      = Color(0xFFF1F5F9);
const _kSidebar = Color(0xFF0F172A);

// ── Sidebar navigation route map ─────────────────────────────
const Map<String, String> _kRoutes = {
  'Dashboard':        AppRoutes.adminDashboard,
  'Appointment List': AppRoutes.appointments,
  'Doctors':          AppRoutes.doctorDashboard,
  'Clinics':          AppRoutes.clinics,
  'Categories':       AppRoutes.categories,
  'Services':         AppRoutes.services,
  'Patient':          AppRoutes.patientDashboard,
};

// ══════════════════════════════════════════════════════════════
//  MODELS
// ══════════════════════════════════════════════════════════════
enum AppStatus { completed, pending, checkIn, cancelled }
enum PayStatus { paid, pending, failed }

class Appointment {
  final int id;
  final String patientName, patientEmail, avatarUrl;
  final DateTime dateTime;
  final String service;
  final double price;
  final AppStatus status;
  final PayStatus payStatus;
  const Appointment({
    required this.id, required this.patientName, required this.patientEmail,
    required this.avatarUrl, required this.dateTime, required this.service,
    required this.price, required this.status, required this.payStatus,
  });
}

// ══════════════════════════════════════════════════════════════
//  ✅ PUBLIC GLOBAL SHARED LIST
//  Both AppointmentListPage and ServicesPage use this same list.
//  ServicesPage inserts new bookings here; AppointmentListPage
//  holds a direct reference (not a copy) so changes are instant.
// ══════════════════════════════════════════════════════════════
final List<Appointment> kSharedAppointments = [
  Appointment(id:54,patientName:'Siddharth Sharma',  patientEmail:'sidhusharma897@gmail.com',avatarUrl:'https://randomuser.me/api/portraits/men/32.jpg',  dateTime:DateTime(2026,2,25,16,30),service:'Angioplasty',          price:150, status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:53,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,25,14,15),service:'Echocardiography',     price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:52,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,25,13,15),service:'Echocardiography',     price:150, status:AppStatus.pending,  payStatus:PayStatus.failed),
  Appointment(id:51,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,25,15,30),service:'Cardiac Consult',      price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:50,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,25,12,45),service:'Cardiac Consult',      price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:49,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,25,12,45),service:'Cardiac Consult',      price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:48,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,25,11,0), service:'Echocardiography',     price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:45,patientName:'Bentley Howard',  patientEmail:'bentley@gmail.com',avatarUrl:'https://randomuser.me/api/portraits/men/32.jpg',  dateTime:DateTime(2026,2,28,12,0), service:'Echocardiography',     price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:41,patientName:'Robert Martin',   patientEmail:'robert@gmail.com', avatarUrl:'https://randomuser.me/api/portraits/men/52.jpg',  dateTime:DateTime(2026,2,24,14,30),service:'Routine Check-ups',    price:150, status:AppStatus.checkIn,  payStatus:PayStatus.pending),
  Appointment(id:40,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,27,9,45), service:'Cardiac Consult',      price:150, status:AppStatus.checkIn,  payStatus:PayStatus.pending),
  Appointment(id:38,patientName:'Emma Davis',      patientEmail:'emma@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/women/68.jpg',dateTime:DateTime(2026,2,23,10,0), service:'Cataract Surgery',     price:300, status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:37,patientName:'Lisa Park',       patientEmail:'lisa@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/women/44.jpg',dateTime:DateTime(2026,2,22,9,30), service:'XRAY',                 price:80,  status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:36,patientName:'John Smith',      patientEmail:'john.s@gmail.com', avatarUrl:'https://randomuser.me/api/portraits/men/75.jpg',  dateTime:DateTime(2026,2,21,14,0), service:'CT Scan',              price:450, status:AppStatus.cancelled,payStatus:PayStatus.failed),
  Appointment(id:35,patientName:'Amy Chen',        patientEmail:'amy@gmail.com',    avatarUrl:'https://randomuser.me/api/portraits/women/32.jpg',dateTime:DateTime(2026,2,20,11,30),service:'Dental Cleaning',      price:120, status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:34,patientName:'Tom Wilson',      patientEmail:'tom@gmail.com',    avatarUrl:'https://randomuser.me/api/portraits/men/60.jpg',  dateTime:DateTime(2026,2,19,16,0), service:'Knee Replacement',     price:5000,status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:33,patientName:'Sarah Lee',       patientEmail:'sarah@gmail.com',  avatarUrl:'https://randomuser.me/api/portraits/women/52.jpg',dateTime:DateTime(2026,2,18,13,0), service:'Botox Treatment',      price:600, status:AppStatus.checkIn,  payStatus:PayStatus.paid),
  Appointment(id:32,patientName:'David Kim',       patientEmail:'david@gmail.com',  avatarUrl:'https://randomuser.me/api/portraits/men/68.jpg',  dateTime:DateTime(2026,2,17,10,30),service:'Cardiac Consult',      price:150, status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:31,patientName:'Grace Hall',      patientEmail:'grace@gmail.com',  avatarUrl:'https://randomuser.me/api/portraits/women/75.jpg',dateTime:DateTime(2026,2,16,9,0),  service:'Echocardiography',     price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:30,patientName:'Frank Lewis',     patientEmail:'frank@gmail.com',  avatarUrl:'https://randomuser.me/api/portraits/men/82.jpg',  dateTime:DateTime(2026,2,15,14,30),service:'Mohs Surgery',         price:2200,status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:29,patientName:'Anna White',      patientEmail:'anna@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/women/60.jpg',dateTime:DateTime(2026,2,14,11,0), service:'Chemical Peel',        price:350, status:AppStatus.pending,  payStatus:PayStatus.failed),
  Appointment(id:28,patientName:'Henry Clark',     patientEmail:'henry@gmail.com',  avatarUrl:'https://randomuser.me/api/portraits/men/90.jpg',  dateTime:DateTime(2026,2,13,15,0), service:'Robotic Surgery',      price:8000,status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:27,patientName:'Carol Brown',     patientEmail:'carol@gmail.com',  avatarUrl:'https://randomuser.me/api/portraits/women/82.jpg',dateTime:DateTime(2026,2,12,10,0), service:'Primary Care',         price:80,  status:AppStatus.checkIn,  payStatus:PayStatus.pending),
  Appointment(id:26,patientName:'Bentley Howard',  patientEmail:'bentley@gmail.com',avatarUrl:'https://randomuser.me/api/portraits/men/32.jpg',  dateTime:DateTime(2026,2,11,9,30), service:'Angioplasty',          price:150, status:AppStatus.pending,  payStatus:PayStatus.pending),
  Appointment(id:25,patientName:'Robert Martin',   patientEmail:'robert@gmail.com', avatarUrl:'https://randomuser.me/api/portraits/men/52.jpg',  dateTime:DateTime(2026,2,10,14,0), service:'Joint Replacement',    price:200, status:AppStatus.completed,payStatus:PayStatus.paid),
  Appointment(id:24,patientName:'Emma Davis',      patientEmail:'emma@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/women/68.jpg',dateTime:DateTime(2026,2,9,11,30), service:'Ophthalmology',        price:120, status:AppStatus.cancelled,payStatus:PayStatus.failed),
  Appointment(id:23,patientName:'Mohamed Mahmoud', patientEmail:'john@gmail.com',   avatarUrl:'https://randomuser.me/api/portraits/men/44.jpg',  dateTime:DateTime(2026,2,8,10,0),  service:'Cardiac Consult',      price:150, status:AppStatus.completed,payStatus:PayStatus.paid),
];

// ══════════════════════════════════════════════════════════════
//  PAGE STATE
// ══════════════════════════════════════════════════════════════
class AppointmentListPage extends StatefulWidget {
  const AppointmentListPage({super.key});
  @override
  State<AppointmentListPage> createState() => _PageState();
}

class _PageState extends State<AppointmentListPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _searchCtrl  = TextEditingController();

  // ✅ Direct reference to the shared global list — NOT a copy.
  // Any inserts done by ServicesPage are immediately visible here.
  late List<Appointment> _appointments;

  String _search     = '';
  int    _page       = 1;
  int    _perPage    = 10;
  bool   _showFilter = false;
  String _fStatus    = 'All';
  String _fService   = 'All';

  @override
  void initState() {
    super.initState();
    // ✅ KEY FIX: assign the global list by reference, not by copy.
    // Do NOT use List.from(...) here — that would break the sync.
    _appointments = kSharedAppointments;
  }

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  List<Appointment> get _filtered => _appointments.where((a) {
    final q  = _search.toLowerCase();
    final ms = q.isEmpty || a.patientName.toLowerCase().contains(q) || '#${a.id}'.contains(q) || a.service.toLowerCase().contains(q);
    final mst = _fStatus  == 'All' || _statusLabel(a.status) == _fStatus;
    final msv = _fService == 'All' || a.service.toLowerCase().contains(_fService.toLowerCase());
    return ms && mst && msv;
  }).toList();

  List<Appointment> get _pageRows {
    final l = _filtered;
    if (l.isEmpty) return [];
    final s = (_page - 1) * _perPage;
    if (s >= l.length) return [];
    return l.sublist(s, (s + _perPage).clamp(0, l.length));
  }

  int get _totalPages => (_filtered.length / _perPage).ceil().clamp(1, 999);

  void _openView(Appointment a) => showDialog(context: context, builder: (_) => _ViewDialog(a));

  void _openDelete(Appointment a) => showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text('Delete Appointment', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
      content: Text('Delete appointment #${a.id} for ${a.patientName}?', style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: TextStyle(color: Colors.grey.shade500))),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            setState(() => _appointments.removeWhere((apt) => apt.id == a.id));
            _toast('Appointment #${a.id} deleted', Colors.red.shade400);
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade400, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
          child: const Text('Delete'),
        ),
      ],
    ),
  );

  void _toast(String msg, Color bg) => ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: bg, behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))));

  void _openNew() => showModalBottomSheet(
    context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
    builder: (_) => _NewSheet(
      nextId: _appointments.isEmpty ? 1 : (_appointments.map((a) => a.id).reduce((a, b) => a > b ? a : b) + 1),
      onCreated: (newAppointment) {
        setState(() {
          _appointments.insert(0, newAppointment);
        });
        _toast('Appointment #${newAppointment.id} created!', const Color(0xFF22C55E));
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 1024;
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _kBg,
      drawer: !isDesktop
          ? Drawer(width: 240, child: _Sidebar(active: 'Appointment List', onNav: _handleNav))
          : null,
      body: Row(children: [
        if (isDesktop) SizedBox(width: 220, child: _Sidebar(active: 'Appointment List', onNav: _handleNav)),
        Expanded(
          child: Column(children: [
            _TopBar(isDesktop: isDesktop, onMenu: () => _scaffoldKey.currentState?.openDrawer()),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                  // Breadcrumb
                  Row(children: [
                    Text('Home', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Icon(Icons.chevron_right, size: 14, color: Colors.grey.shade400)),
                    const Text('Appointment', style: TextStyle(fontSize: 12, color: _kPrimary, fontWeight: FontWeight.w600)),
                  ]),
                  const SizedBox(height: 14),

                  // Action bar
                  _ActionBar(
                    showFilter: _showFilter,
                    ctrl: _searchCtrl,
                    onSearch:  (v) => setState(() { _search = v; _page = 1; }),
                    onExport:  ()  => _toast('Exporting...', Colors.blue.shade400),
                    onFilter:  ()  => setState(() => _showFilter = !_showFilter),
                    onNew:     _openNew,
                  ),

                  // Advance filter
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    child: _showFilter ? Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: _FilterPanel(
                        status: _fStatus, service: _fService,
                        onStatus:  (v) => setState(() { _fStatus  = v!; _page = 1; }),
                        onService: (v) => setState(() { _fService = v!; _page = 1; }),
                        onReset:   ()  => setState(() { _fStatus = 'All'; _fService = 'All'; _page = 1; }),
                      ),
                    ) : const SizedBox.shrink(),
                  ),
                  const SizedBox(height: 14),

                  _AppTable(rows: _pageRows, onView: _openView, onDelete: _openDelete),
                  const SizedBox(height: 12),

                  _Footer(
                    total: _filtered.length,
                    page: _page, perPage: _perPage,
                    totalPages: _totalPages,
                    onPerPage: (v) => setState(() { _perPage = v; _page = 1; }),
                    onPage:    (p) => setState(() => _page = p),
                  ),
                  const SizedBox(height: 32),
                ]),
              ),
            ),
          ]),
        ),
      ]),
    );
  }

  void _handleNav(BuildContext context, String label) {
    if (label == 'Appointment List') { Navigator.pop(context); return; }
    if (label == '__logout__') {
      Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
      return;
    }
    final route = _kRoutes[label];
    if (route == null) { Navigator.pop(context); return; }
    Navigator.of(context).pushReplacementNamed(route);
  }
}

// ══════════════════════════════════════════════════════════════
//  TABLE
// ══════════════════════════════════════════════════════════════
const double _cId  = 44.0;
const double _cPat = 148.0;
const double _cDt  = 132.0;
const double _cSvc = 148.0;
const double _cPrc = 60.0;
const double _cSts = 84.0;
const double _cPay = 68.0;
const double _cAct = 66.0;

class _AppTable extends StatelessWidget {
  final List<Appointment> rows;
  final Function(Appointment) onView, onDelete;
  const _AppTable({required this.rows, required this.onView, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 14, offset: const Offset(0, 4))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: IntrinsicWidth(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  color: _kHeader,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                  child: const Row(children: [
                    _TH('ID',          _cId),
                    _TH('Patient',     _cPat),
                    _TH('Date & Time', _cDt),
                    _TH('Service',     _cSvc),
                    _TH('Price',       _cPrc),
                    _TH('Status',      _cSts),
                    _TH('Payment',     _cPay),
                    _TH('Action',      _cAct),
                  ]),
                ),
                rows.isEmpty
                    ? Container(
                  width: _cId+_cPat+_cDt+_cSvc+_cPrc+_cSts+_cPay+_cAct+24,
                  height: 160,
                  alignment: Alignment.center,
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.calendar_today_outlined, size: 38, color: Colors.grey.shade300),
                    const SizedBox(height: 10),
                    Text('No appointments found', style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
                  ]),
                )
                    : Column(children: rows.asMap().entries.map((e) =>
                    _TableRow(apt: e.value, isEven: e.key.isEven, onView: onView, onDelete: onDelete)
                ).toList()),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class _TH extends StatelessWidget {
  final String t;
  final double w;
  const _TH(this.t, this.w);
  @override
  Widget build(BuildContext context) => SizedBox(
    width: w,
    child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
        overflow: TextOverflow.clip, maxLines: 1),
  );
}

class _TableRow extends StatefulWidget {
  final Appointment apt;
  final bool isEven;
  final Function(Appointment) onView, onDelete;
  const _TableRow({required this.apt, required this.isEven, required this.onView, required this.onDelete});
  @override
  State<_TableRow> createState() => _TRState();
}
class _TRState extends State<_TableRow> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final a = widget.apt;
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        color: _hov ? _kHeader.withOpacity(0.05)
            : widget.isEven ? Colors.white : const Color(0xFFFAFBFF),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          SizedBox(width: _cId,
              child: Text('#${a.id}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _kHeader))),
          SizedBox(width: _cPat,
            child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              CircleAvatar(
                radius: 14,
                backgroundImage: NetworkImage(a.avatarUrl),
                onBackgroundImageError: (_, __) {},
                backgroundColor: _kHeader.withOpacity(0.15),
                child: Text(a.patientName[0],
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 6),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(a.patientName,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF111827)),
                    overflow: TextOverflow.ellipsis, maxLines: 1),
                Text(a.patientEmail,
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
                    overflow: TextOverflow.ellipsis, maxLines: 1),
              ])),
            ]),
          ),
          SizedBox(width: _cDt,
              child: Text(_fmtDate(a.dateTime),
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  overflow: TextOverflow.ellipsis, maxLines: 2)),
          SizedBox(width: _cSvc,
              child: Text(a.service,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
                  overflow: TextOverflow.ellipsis, maxLines: 1)),
          SizedBox(width: _cPrc,
              child: Text('\$${a.price.toInt()}',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF111827)))),
          SizedBox(width: _cSts, child: _StatusBadge(a.status)),
          SizedBox(width: _cPay, child: _PayBadge(a.payStatus)),
          SizedBox(width: _cAct,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              _IBtn(icon: Icons.visibility_outlined, color: _kHeader,           tip: 'View',   onTap: () => widget.onView(a)),
              const SizedBox(width: 6),
              _IBtn(icon: Icons.delete_outline,      color: Colors.red.shade400, tip: 'Delete', onTap: () => widget.onDelete(a)),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  BADGES
// ══════════════════════════════════════════════════════════════
class _StatusBadge extends StatelessWidget {
  final AppStatus s;
  const _StatusBadge(this.s);
  @override
  Widget build(BuildContext context) {
    final (bg, fg, lbl) = switch (s) {
      AppStatus.completed => (const Color(0xFFDCFCE7), const Color(0xFF16A34A), 'Completed'),
      AppStatus.pending   => (const Color(0xFFF3F4F6), const Color(0xFF6B7280), 'Pending'),
      AppStatus.checkIn   => (const Color(0xFFDBEAFE), const Color(0xFF2563EB), 'Check In'),
      AppStatus.cancelled => (const Color(0xFFFEE2E2), const Color(0xFFDC2626), 'Cancelled'),
    };
    return _Pill(label: lbl, bg: bg, fg: fg);
  }
}

class _PayBadge extends StatelessWidget {
  final PayStatus s;
  const _PayBadge(this.s);
  @override
  Widget build(BuildContext context) {
    final (bg, fg, lbl) = switch (s) {
      PayStatus.paid    => (const Color(0xFFDCFCE7), const Color(0xFF16A34A), 'Paid'),
      PayStatus.pending => (const Color(0xFFF3F4F6), const Color(0xFF6B7280), 'Pending'),
      PayStatus.failed  => (const Color(0xFFFEE2E2), const Color(0xFFDC2626), 'Failed'),
    };
    return _Pill(label: lbl, bg: bg, fg: fg);
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color bg, fg;
  const _Pill({required this.label, required this.bg, required this.fg});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(5)),
    child: Text(label, softWrap: false, overflow: TextOverflow.clip,
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: fg)),
  );
}

// ══════════════════════════════════════════════════════════════
//  ICON BUTTON
// ══════════════════════════════════════════════════════════════
class _IBtn extends StatefulWidget {
  final IconData icon;
  final Color color;
  final String tip;
  final VoidCallback onTap;
  const _IBtn({required this.icon, required this.color, required this.tip, required this.onTap});
  @override
  State<_IBtn> createState() => _IBtnState();
}
class _IBtnState extends State<_IBtn> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => Tooltip(
    message: widget.tip,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 28, height: 28,
          decoration: BoxDecoration(
            color: _hov ? widget.color.withOpacity(0.12) : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(widget.icon, size: 16, color: widget.color),
        ),
      ),
    ),
  );
}

// ══════════════════════════════════════════════════════════════
//  ACTION BAR
// ══════════════════════════════════════════════════════════════
class _ActionBar extends StatelessWidget {
  final bool showFilter;
  final TextEditingController ctrl;
  final ValueChanged<String> onSearch;
  final VoidCallback onExport, onFilter, onNew;
  const _ActionBar({required this.showFilter, required this.ctrl,
    required this.onSearch, required this.onExport, required this.onFilter, required this.onNew});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 520;

    final exportBtn = ElevatedButton.icon(
      onPressed: onExport,
      icon: const Icon(Icons.upload_outlined, size: 14),
      label: const Text('Export', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        backgroundColor: _kHeader, foregroundColor: Colors.white, elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

    final newBtn = ElevatedButton.icon(
      onPressed: onNew,
      icon: const Icon(Icons.add, size: 15),
      label: const Text('New', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF22C55E), foregroundColor: Colors.white, elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

    final searchBar = SizedBox(
      height: 38,
      child: TextField(
        controller: ctrl, onChanged: onSearch,
        decoration: InputDecoration(
          hintText: 'Search...', hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
          prefixIcon: Icon(Icons.search, size: 15, color: Colors.grey.shade400),
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade200)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: _kPrimary, width: 1.5)),
          filled: true, fillColor: Colors.white,
        ),
        style: const TextStyle(fontSize: 12),
      ),
    );

    final filterBtn = OutlinedButton.icon(
      onPressed: onFilter,
      icon: Icon(Icons.filter_alt_outlined, size: 14, color: _kHeader),
      label: const Text('Advance Filter', style: TextStyle(fontSize: 12, color: _kHeader, fontWeight: FontWeight.w600)),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: _kHeader),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: Colors.white,
      ),
    );

    if (isWide) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [exportBtn, const Spacer(), newBtn]),
        const SizedBox(height: 10),
        Row(children: [Expanded(child: searchBar), const SizedBox(width: 10), filterBtn]),
      ]);
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [exportBtn, const Spacer(), newBtn]),
      const SizedBox(height: 10),
      searchBar,
      const SizedBox(height: 8),
      filterBtn,
    ]);
  }
}

// ══════════════════════════════════════════════════════════════
//  FILTER PANEL
// ══════════════════════════════════════════════════════════════
class _FilterPanel extends StatelessWidget {
  final String status, service;
  final ValueChanged<String?> onStatus, onService;
  final VoidCallback onReset;
  const _FilterPanel({required this.status, required this.service,
    required this.onStatus, required this.onService, required this.onReset});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white, borderRadius: BorderRadius.circular(12),
      border: Border.all(color: _kHeader.withOpacity(0.2)),
    ),
    child: Wrap(spacing: 12, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
      const Text('Filters:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
      SizedBox(width: 155, child: _FDrop(label: 'Status', value: status,
          items: const ['All', 'Completed', 'Pending', 'Check In', 'Cancelled'], onChanged: onStatus)),
      SizedBox(width: 185, child: _FDrop(label: 'Service', value: service,
          items: const ['All', 'Cardiac Consult', 'Echocardiography', 'Angioplasty', 'XRAY', 'CT Scan'], onChanged: onService)),
      TextButton(onPressed: onReset,
          child: const Text('Reset', style: TextStyle(fontSize: 12, color: _kHeader, fontWeight: FontWeight.w600))),
    ]),
  );
}

class _FDrop extends StatelessWidget {
  final String label, value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  const _FDrop({required this.label, required this.value, required this.items, required this.onChanged});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
    Text(label, style: TextStyle(fontSize: 10, color: Colors.grey.shade500, fontWeight: FontWeight.w600)),
    const SizedBox(height: 4),
    Container(
      height: 34, padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: _kBg, borderRadius: BorderRadius.circular(7), border: Border.all(color: Colors.grey.shade200)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value, isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, size: 14, color: Colors.grey.shade500),
          style: const TextStyle(fontSize: 12, color: Color(0xFF374151)),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, overflow: TextOverflow.ellipsis))).toList(),
          onChanged: onChanged,
        ),
      ),
    ),
  ]);
}

// ══════════════════════════════════════════════════════════════
//  FOOTER PAGINATION
// ══════════════════════════════════════════════════════════════
class _Footer extends StatelessWidget {
  final int total, page, perPage, totalPages;
  final ValueChanged<int> onPerPage, onPage;
  const _Footer({required this.total, required this.page, required this.perPage,
    required this.totalPages, required this.onPerPage, required this.onPage});

  @override
  Widget build(BuildContext context) {
    final start  = total == 0 ? 0 : (page - 1) * perPage + 1;
    final end    = (page * perPage).clamp(0, total);
    final isWide = MediaQuery.of(context).size.width > 580;

    final left = Wrap(spacing: 6, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
      Text('Show', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
      Container(
        height: 28, padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(6)),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: perPage, isDense: true,
            icon: Icon(Icons.keyboard_arrow_down, size: 13, color: Colors.grey.shade400),
            style: const TextStyle(fontSize: 12, color: Color(0xFF374151), fontWeight: FontWeight.w600),
            items: [5, 10, 15, 25].map((n) => DropdownMenuItem(value: n, child: Text('$n'))).toList(),
            onChanged: (v) => v != null ? onPerPage(v) : null,
          ),
        ),
      ),
      Text('entries   Showing $start to $end of $total entries',
          style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
    ]);

    final right = Row(mainAxisSize: MainAxisSize.min, children: [
      _PgWord(label: 'Previous', onTap: page > 1 ? () => onPage(page - 1) : null),
      const SizedBox(width: 4),
      ..._buildNums(page, totalPages).map((p) {
        if (p == -1) {
          return Padding(
            padding: const EdgeInsets.only(right: 4),
            child: SizedBox(width: 26, height: 26, child: Center(child: Text('...', style: TextStyle(color: Colors.grey.shade400, fontSize: 12)))),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: _PgNum(n: p, active: p == page, onTap: () => onPage(p)),
        );
      }),
      _PgWord(label: 'Next', onTap: page < totalPages ? () => onPage(page + 1) : null),
    ]);

    if (isWide) return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [left, right]);
    return Column(crossAxisAlignment: CrossAxisAlignment.center, children: [left, const SizedBox(height: 10), right]);
  }

  List<int> _buildNums(int cur, int tot) {
    if (tot <= 5) return List.generate(tot, (i) => i + 1);
    if (cur <= 3) return [1, 2, 3, -1, tot];
    if (cur >= tot - 2) return [1, -1, tot - 2, tot - 1, tot];
    return [1, -1, cur - 1, cur, cur + 1, -1, tot];
  }
}

class _PgWord extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  const _PgWord({required this.label, this.onTap});
  @override
  State<_PgWord> createState() => _PgWordState();
}
class _PgWordState extends State<_PgWord> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final en = widget.onTap != null;
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: _hov && en ? _kHeader.withOpacity(0.07) : Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Text(widget.label,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500,
                  color: en ? const Color(0xFF374151) : Colors.grey.shade300)),
        ),
      ),
    );
  }
}

class _PgNum extends StatefulWidget {
  final int n;
  final bool active;
  final VoidCallback onTap;
  const _PgNum({required this.n, required this.active, required this.onTap});
  @override
  State<_PgNum> createState() => _PgNumState();
}
class _PgNumState extends State<_PgNum> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        width: 28, height: 28,
        decoration: BoxDecoration(
          color: widget.active ? _kHeader : _hov ? _kHeader.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: widget.active ? _kHeader : Colors.grey.shade200),
        ),
        child: Center(child: Text('${widget.n}',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                color: widget.active ? Colors.white : const Color(0xFF374151)))),
      ),
    ),
  );
}

// ══════════════════════════════════════════════════════════════
//  SIDEBAR
// ══════════════════════════════════════════════════════════════
class _Sidebar extends StatelessWidget {
  final String active;
  final Function(BuildContext, String) onNav;
  const _Sidebar({required this.active, required this.onNav});

  @override
  Widget build(BuildContext context) => Container(
    color: _kSidebar,
    child: SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
        child: Row(children: [
          Container(width: 33, height: 33,
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)]), borderRadius: BorderRadius.circular(9)),
              child: const Icon(Icons.local_hospital, color: Colors.white, size: 19)),
          const SizedBox(width: 9),
          const Text('MediCare', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
        ]),
      ),
      Container(
        margin: const EdgeInsets.fromLTRB(10, 0, 10, 14),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.07), borderRadius: BorderRadius.circular(10)),
        child: Row(children: [
          CircleAvatar(radius: 16, backgroundColor: const Color(0xFF3B82F6).withOpacity(0.2),
              child: const Icon(Icons.person, color: Color(0xFF3B82F6), size: 18)),
          const SizedBox(width: 8),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Dr. Siddharth Sharma', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
            Text('Cardiologist', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
          ])),
        ]),
      ),
      const _Sec('MAIN'),
      _SI(icon: Icons.dashboard_outlined,              label: 'Dashboard',        active: active, onNav: onNav),
      _SI(icon: Icons.calendar_month_outlined,         label: 'Appointment List', active: active, onNav: onNav),
      _SI(icon: Icons.people_outline,                  label: 'Doctors',          active: active, onNav: onNav),
      const _Sec('CLINIC CENTERS'),
      _SI(icon: Icons.local_hospital_outlined,         label: 'Clinics',          active: active, onNav: onNav),
      _SI(icon: Icons.category_outlined,               label: 'Categories',       active: active, onNav: onNav),
      _SI(icon: Icons.medical_services_outlined,       label: 'Services',         active: active, onNav: onNav),
      const _Sec('USERS'),
      _SI(icon: Icons.personal_injury_outlined,        label: 'Patient',          active: active, onNav: onNav),
      _SI(icon: Icons.help_outline,                    label: 'FAQ',              active: active, onNav: onNav),
      _SI(icon: Icons.admin_panel_settings_outlined,   label: 'Clinic Admin',     active: active, onNav: onNav),
      _SI(icon: Icons.book_outlined,                   label: 'Billing Record',   active: active, onNav: onNav),
      const Spacer(),
      Padding(
        padding: const EdgeInsets.all(10),
        child: GestureDetector(
          onTap: () => onNav(context, '__logout__'),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 13),
            decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(9)),
            child: Row(children: [
              Icon(Icons.logout, color: Colors.red.shade300, size: 16),
              const SizedBox(width: 8),
              Text('Logout', style: TextStyle(color: Colors.red.shade300, fontSize: 12, fontWeight: FontWeight.w500)),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 10),
    ])),
  );
}

class _Sec extends StatelessWidget {
  final String l;
  const _Sec(this.l);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 10, 18, 3),
    child: Text(l, style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1.4)),
  );
}

class _SI extends StatefulWidget {
  final IconData icon;
  final String label, active;
  final Function(BuildContext, String) onNav;
  const _SI({required this.icon, required this.label, required this.active, required this.onNav});
  @override
  State<_SI> createState() => _SIState();
}
class _SIState extends State<_SI> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final isA = widget.active == widget.label;
    return MouseRegion(
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: GestureDetector(
        onTap: () => widget.onNav(context, widget.label),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 130),
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: isA ? const Color(0xFF3B82F6) : _hov ? Colors.white.withOpacity(0.07) : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(children: [
            Icon(widget.icon, size: 16, color: isA ? Colors.white : Colors.white.withOpacity(0.5)),
            const SizedBox(width: 10),
            Expanded(child: Text(widget.label, style: TextStyle(
                color: isA ? Colors.white : Colors.white.withOpacity(0.5),
                fontSize: 12, fontWeight: isA ? FontWeight.w600 : FontWeight.w400))),
          ]),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  TOP BAR
// ══════════════════════════════════════════════════════════════
class _TopBar extends StatelessWidget {
  final bool isDesktop;
  final VoidCallback onMenu;
  const _TopBar({required this.isDesktop, required this.onMenu});
  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
    child: Container(
      height: 52, padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(children: [
        if (!isDesktop) IconButton(icon: const Icon(Icons.menu, size: 20, color: Color(0xFF374151)), onPressed: onMenu, padding: EdgeInsets.zero),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children:
            ['Dashboard', 'Clinics', 'Appointment List', 'Encounter']
                .map((t) => _Tab(label: t, active: t == 'Appointment List')).toList()),
          ),
        ),
        IconButton(icon: Icon(Icons.settings_outlined, size: 17, color: Colors.grey.shade400), onPressed: () {}, padding: EdgeInsets.zero),
        Stack(clipBehavior: Clip.none, children: [
          IconButton(icon: Icon(Icons.notifications_outlined, size: 17, color: Colors.grey.shade400), onPressed: () {}, padding: EdgeInsets.zero),
          Positioned(top: 9, right: 9, child: Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle))),
        ]),
        Text('EN', style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
        Icon(Icons.keyboard_arrow_down, size: 12, color: Colors.grey.shade400),
        const SizedBox(width: 8),
        CircleAvatar(radius: 13, backgroundColor: _kPrimary.withOpacity(0.15),
            child: const Icon(Icons.person, color: _kPrimary, size: 14)),
      ]),
    ),
  );
}

class _Tab extends StatelessWidget {
  final String label;
  final bool active;
  const _Tab({required this.label, required this.active});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(right: 3),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: active ? _kPrimary.withOpacity(0.08) : Colors.transparent,
      borderRadius: BorderRadius.circular(6),
      border: active ? Border.all(color: _kPrimary.withOpacity(0.2)) : null,
    ),
    child: Text(label, style: TextStyle(fontSize: 11,
        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
        color: active ? _kPrimary : Colors.grey.shade500)),
  );
}

// ══════════════════════════════════════════════════════════════
//  VIEW DIALOG
// ══════════════════════════════════════════════════════════════
class _ViewDialog extends StatelessWidget {
  final Appointment a;
  const _ViewDialog(this.a);
  @override
  Widget build(BuildContext context) => Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    child: Container(
      width: 360, padding: const EdgeInsets.all(20),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(a.avatarUrl), onBackgroundImageError: (_, __) {},
              backgroundColor: _kHeader.withOpacity(0.15)),
          const SizedBox(width: 11),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(a.patientName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            Text(a.patientEmail, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
          ])),
          IconButton(icon: const Icon(Icons.close, size: 18), onPressed: () => Navigator.pop(context), padding: EdgeInsets.zero),
        ]),
        const Divider(height: 20),
        _DR(Icons.tag,                       'ID',      '#${a.id}'),
        _DR(Icons.calendar_today_outlined,   'Date',    _fmtDate(a.dateTime)),
        _DR(Icons.medical_services_outlined, 'Service', a.service),
        _DR(Icons.attach_money,              'Price',   '\$${a.price.toInt()}'),
        _DR(Icons.info_outline,              'Status',  _statusLabel(a.status)),
        _DR(Icons.payment_outlined,          'Payment', _payLabel(a.payStatus)),
        const SizedBox(height: 16),
        SizedBox(width: double.infinity, child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(backgroundColor: _kPrimary, foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(vertical: 10)),
          child: const Text('Close'),
        )),
      ]),
    ),
  );
}

class _DR extends StatelessWidget {
  final IconData ic;
  final String l, v;
  const _DR(this.ic, this.l, this.v);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(children: [
      Icon(ic, size: 13, color: Colors.grey.shade400),
      const SizedBox(width: 7),
      Text('$l:  ', style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontWeight: FontWeight.w500)),
      Expanded(child: Text(v, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF111827)))),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  NEW APPOINTMENT SHEET
// ══════════════════════════════════════════════════════════════
class _NewSheet extends StatefulWidget {
  final int nextId;
  final void Function(Appointment) onCreated;
  const _NewSheet({required this.nextId, required this.onCreated});
  @override
  State<_NewSheet> createState() => _NewSheetState();
}
class _NewSheetState extends State<_NewSheet> {
  final _nameCtrl  = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _priceCtrl = TextEditingController(text: '150');
  String _service  = 'Cardiac Consult';
  String _status   = 'Pending';

  static const _avatars = [
    'https://randomuser.me/api/portraits/men/10.jpg',
    'https://randomuser.me/api/portraits/women/10.jpg',
    'https://randomuser.me/api/portraits/men/20.jpg',
    'https://randomuser.me/api/portraits/women/20.jpg',
  ];

  @override
  void dispose() { _nameCtrl.dispose(); _emailCtrl.dispose(); _priceCtrl.dispose(); super.dispose(); }

  AppStatus _parseStatus(String s) => switch (s) {
    'Completed' => AppStatus.completed,
    'Check In'  => AppStatus.checkIn,
    'Cancelled' => AppStatus.cancelled,
    _           => AppStatus.pending,
  };

  void _submit() {
    final name  = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    if (name.isEmpty) return;

    final newAppt = Appointment(
      id:          widget.nextId,
      patientName: name,
      patientEmail: email.isEmpty ? 'N/A' : email,
      avatarUrl:   _avatars[widget.nextId % _avatars.length],
      dateTime:    DateTime.now(),
      service:     _service,
      price:       double.tryParse(_priceCtrl.text) ?? 150,
      status:      _parseStatus(_status),
      payStatus:   PayStatus.pending,
    );

    Navigator.pop(context);
    widget.onCreated(newAppt);
  }

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(22))),
    padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(context).viewInsets.bottom + 20),
    child: SingleChildScrollView(
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Container(width: 34, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)))),
        const SizedBox(height: 14),
        Row(children: [
          const Text('New Appointment', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(icon: const Icon(Icons.close, size: 19), onPressed: () => Navigator.pop(context), padding: EdgeInsets.zero),
        ]),
        const SizedBox(height: 16),
        _SF(ctrl: _nameCtrl,  label: 'Patient Name *', hint: 'John Doe',       icon: Icons.person_outline),
        const SizedBox(height: 11),
        _SF(ctrl: _emailCtrl, label: 'Email',           hint: 'john@gmail.com', icon: Icons.email_outlined, type: TextInputType.emailAddress),
        const SizedBox(height: 11),
        _SF(ctrl: _priceCtrl, label: 'Price (\$)',       hint: '150',            icon: Icons.attach_money, type: TextInputType.number),
        const SizedBox(height: 11),
        _SD(label: 'Service', value: _service,
            items: const ['Cardiac Consult','Echocardiography','XRAY','CT Scan','Cataract Surgery','Angioplasty','Dental Cleaning','Primary Care'],
            onChanged: (v) => setState(() => _service = v!)),
        const SizedBox(height: 11),
        _SD(label: 'Status',  value: _status,
            items: const ['Pending','Completed','Check In','Cancelled'],
            onChanged: (v) => setState(() => _status = v!)),
        const SizedBox(height: 18),
        SizedBox(width: double.infinity, height: 44,
          child: ElevatedButton(
            onPressed: _submit,
            style: ElevatedButton.styleFrom(backgroundColor: _kPrimary, foregroundColor: Colors.white, elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11))),
            child: const Text('Create Appointment', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
          ),
        ),
      ]),
    ),
  );
}

class _SF extends StatelessWidget {
  final TextEditingController ctrl;
  final String label, hint;
  final IconData icon;
  final TextInputType? type;
  const _SF({required this.ctrl, required this.label, required this.hint, required this.icon, this.type});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF374151))),
    const SizedBox(height: 5),
    TextField(
      controller: ctrl, keyboardType: type,
      decoration: InputDecoration(
        hintText: hint, hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
        prefixIcon: Icon(icon, size: 16, color: Colors.grey.shade400),
        contentPadding: const EdgeInsets.symmetric(vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: BorderSide(color: Colors.grey.shade200)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: BorderSide(color: Colors.grey.shade200)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(9), borderSide: const BorderSide(color: _kPrimary, width: 1.5)),
        filled: true, fillColor: _kBg,
      ),
      style: const TextStyle(fontSize: 13),
    ),
  ]);
}

class _SD extends StatelessWidget {
  final String label, value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  const _SD({required this.label, required this.value, required this.items, required this.onChanged});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF374151))),
    const SizedBox(height: 5),
    Container(
      height: 42, padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: _kBg, borderRadius: BorderRadius.circular(9), border: Border.all(color: Colors.grey.shade200)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value, isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, size: 15, color: Colors.grey.shade500),
          style: const TextStyle(fontSize: 13, color: Color(0xFF374151)),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ),
    ),
  ]);
}

// ══════════════════════════════════════════════════════════════
//  HELPERS
// ══════════════════════════════════════════════════════════════
String _fmtDate(DateTime d) {
  final h = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final m = d.minute.toString().padLeft(2, '0');
  return '${d.year}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}\n$h:$m ${d.hour < 12 ? 'AM' : 'PM'}';
}
String _statusLabel(AppStatus s) => switch(s) {
  AppStatus.completed => 'Completed', AppStatus.pending => 'Pending',
  AppStatus.checkIn   => 'Check In',  AppStatus.cancelled => 'Cancelled',
};
String _payLabel(PayStatus s) => switch(s) {
  PayStatus.paid => 'Paid', PayStatus.pending => 'Pending', PayStatus.failed => 'Failed',
};