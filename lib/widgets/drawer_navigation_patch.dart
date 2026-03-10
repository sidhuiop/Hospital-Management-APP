// // ════════════════════════════════════════════════════════════════════
// //  MEDICARE HMS — DRAWER NAVIGATION LOGIC
// //  Copy-paste each section into your existing admin_dashboard_page.dart
// //  ZERO redesign. ZERO architecture change. Navigation logic ONLY.
// // ════════════════════════════════════════════════════════════════════
//
// // ─────────────────────────────────────────────────────────────────────
// //  CHANGE 1 OF 3 — Add a `route` field to _NavEntry
// //
// //  Find your existing _NavEntry class and replace it with this.
// //  The only addition is the `route` string field.
// // ─────────────────────────────────────────────────────────────────────
//
// class _NavEntry {
//   final IconData icon;
//   final String   label;
//   final String   route; // ← NEW: the named route this item navigates to
//   const _NavEntry({required this.icon, required this.label, required this.route});
// }
//
// // ── Updated entry lists — add the route argument to every item ────────
// const _mainEntries = [
//   _NavEntry(
//     icon:  Icons.dashboard_outlined,
//     label: 'Dashboard',
//     route: '/admin-dashboard',      // AdminDashboardPage
//   ),
//   _NavEntry(
//     icon:  Icons.list_alt_outlined,
//     label: 'Appointment List',
//     route: '/appointments',         // AppointmentListPage
//   ),
//   _NavEntry(
//     icon:  Icons.people_outline,
//     label: 'Doctors',
//     route: '/doctor-dashboard',     // DoctorDashboardPage
//   ),
// ];
//
// const _clinicEntries = [
//   _NavEntry(
//     icon:  Icons.local_hospital_outlined,
//     label: 'Clinics',
//     route: '/doctors',              // DoctorsListingPage
//   ),
//   _NavEntry(
//     icon:  Icons.category_outlined,
//     label: 'Categories',
//     route: '/categories',           // MedicalCategoriesPage
//   ),
//   _NavEntry(
//     icon:  Icons.medical_services_outlined,
//     label: 'Services',
//     route: '/services',             // ServicesPage
//   ),
// ];
//
// const _userEntries = [
//   _NavEntry(
//     icon:  Icons.person_outline,
//     label: 'Patient',
//     route: '/patient-dashboard',    // PatientDashboardPage
//   ),
//   _NavEntry(
//     icon:  Icons.help_outline,
//     label: 'FAQ',
//     route: '/faq',
//   ),
//   _NavEntry(
//     icon:  Icons.admin_panel_settings_outlined,
//     label: 'Clinic Admin',
//     route: '/admin-dashboard',
//   ),
//   _NavEntry(
//     icon:  Icons.receipt_long_outlined,
//     label: 'Billing Record',
//     route: '/billing',
//   ),
// ];
//
//
// // ─────────────────────────────────────────────────────────────────────
// //  CHANGE 2 OF 3 — _DrawerNavTile  (the ONLY real change)
// //
// //  Replace your entire _DrawerNavTile + _DrawerNavTileState with this.
// //  Visual design is 100% identical. Only onTap is new.
// // ─────────────────────────────────────────────────────────────────────
//
// class _DrawerNavTile extends StatefulWidget {
//   final _NavEntry    item;
//   final bool         isActive;
//   final VoidCallback onClose;   // ← pass the drawer-close callback in
//
//   const _DrawerNavTile({
//     required this.item,
//     required this.isActive,
//     required this.onClose,       // ← new required param
//   });
//
//   @override
//   State<_DrawerNavTile> createState() => _DrawerNavTileState();
// }
//
// class _DrawerNavTileState extends State<_DrawerNavTile> {
//   bool _hovered = false;
//
//   // ── The only new method ─────────────────────────────────────────────
//   void _handleTap(BuildContext context) {
//     // 1. Already on this page → do nothing (no duplicate navigation)
//     if (widget.isActive) return;
//
//     // 2. Close the drawer first (smooth — happens before route transition)
//     widget.onClose();
//
//     // 3. Replace current route so Back never returns to the old page
//     Navigator.of(context).pushReplacementNamed(widget.item.route);
//   }
//   // ───────────────────────────────────────────────────────────────────
//
//   @override
//   Widget build(BuildContext context) {
//     final active = widget.isActive;
//     return MouseRegion(
//       onEnter: (_) => setState(() => _hovered = true),
//       onExit:  (_) => setState(() => _hovered = false),
//       child: GestureDetector(
//         onTap: () => _handleTap(context),   // ← was: onTap: () {}
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 150),
//           margin: const EdgeInsets.only(bottom: 2),
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//           decoration: BoxDecoration(
//             color: active
//                 ? _kDrawerActiveBg
//                 : _hovered ? const Color(0xFF162236) : Colors.transparent,
//             borderRadius: BorderRadius.circular(8),
//             border: active
//                 ? const Border(
//                 left: BorderSide(color: _kDrawerActiveText, width: 3))
//                 : null,
//           ),
//           child: Row(children: [
//             Icon(widget.item.icon,
//                 size: 18,
//                 color: active ? _kDrawerActiveText : _kDrawerText),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 widget.item.label,
//                 style: TextStyle(
//                     color: active ? Colors.white : _kDrawerText,
//                     fontSize: 13,
//                     fontWeight: active ? FontWeight.w600 : FontWeight.w400),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ]),
//         ),
//       ),
//     );
//   }
// }
//
//
// // ─────────────────────────────────────────────────────────────────────
// //  CHANGE 3 OF 3 — Pass onClose into every _DrawerNavTile call
// //
// //  Inside AppSideDrawer.build(), find the three map() calls that
// //  create _DrawerNavTile widgets and add `onClose: onClose ?? () {}`.
// //  Everything else in AppSideDrawer stays exactly the same.
// //
// //  Before (your current code):
// //
// //    ..._mainEntries.map((i) =>
// //        _DrawerNavTile(item: i, isActive: i.label == activeItem)),
// //
// //  After (replace all three map blocks with these):
// // ─────────────────────────────────────────────────────────────────────
//
// // Inside AppSideDrawer.build(), replace the three map() blocks:
//
// /*
//   ..._mainEntries.map((i) => _DrawerNavTile(
//         item:     i,
//         isActive: i.label == activeItem,
//         onClose:  onClose ?? () {},          // ← pass close callback
//       )),
//
//   ..._clinicEntries.map((i) => _DrawerNavTile(
//         item:     i,
//         isActive: i.label == activeItem,
//         onClose:  onClose ?? () {},
//       )),
//
//   ..._userEntries.map((i) => _DrawerNavTile(
//         item:     i,
//         isActive: i.label == activeItem,
//         onClose:  onClose ?? () {},
//       )),
// */
//
//
// // ─────────────────────────────────────────────────────────────────────
// //  ROUTE REGISTRATION  (main.dart)
// //
// //  Make sure these routes exist in your MaterialApp routes map.
// //  Match exactly what you put in _NavEntry.route above.
// // ─────────────────────────────────────────────────────────────────────
//
// /*
//   routes: {
//     '/login':             (_) => const LoginScreen(),
//     '/admin-dashboard':   (_) => const AdminDashboardPage(),
//     '/doctor-dashboard':  (_) => const DoctorDashboardPage(),
//     '/patient-dashboard': (_) => const PatientDashboardApp(),
//     '/appointments':      (_) => const AppointmentListPage(),
//     '/doctors':           (_) => const DoctorsListingPage(),
//     '/categories':        (_) => const MedicalCategoriesPage(),
//     '/services':          (_) => const ServicesPage(),
//     '/billing':           (_) => const BillingPage(),
//     '/faq':               (_) => const FaqPage(),
//   },
// */
//
//
// // ─────────────────────────────────────────────────────────────────────
// //  NOTHING ELSE CHANGES
// //
// //  AdminDashboardPage already passes activeItem: 'Dashboard' — keep it.
// //  Every other page already passes its own activeItem — keep those too.
// //  The active item highlight continues to work because:
// //    isActive: i.label == activeItem
// //  Each page owns its own activeItem string, so highlighting is correct
// //  the moment each page is pushed.
// //
// //  No animation changes. No widget tree changes. No state changes.
// //  The drawer closes → Navigator.pushReplacementNamed fires after.
// //  Flutter's default route transition handles the smooth animation.
// // ─────────────────────────────────────────────────────────────────────