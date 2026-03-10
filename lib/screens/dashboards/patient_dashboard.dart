import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hospital_management/core/app_routes.dart';

// ══════════════════════════════════════════════════════════════
//  PATIENT DASHBOARD  —  MedPortal / MediCare HMS
//  ✅ UPDATED: View History, Add to Calendar, Request Refill
//             buttons are now fully functional.
// ══════════════════════════════════════════════════════════════

const _kDrawerBg         = Color(0xFF0F1B2D);
const _kDrawerActiveBg   = Color(0xFF1A3A5C);
const _kDrawerActiveText = Color(0xFF4FC3F7);
const _kDrawerText       = Color(0xFFB0BEC5);
const _kDrawerSection    = Color(0xFF546E7A);

const _kPrimary  = Color(0xFF1A6FD4);
const _kDarkText = Color(0xFF1A3557);
const _kSubText  = Color(0xFF6B8BAD);

// ── Drawer navigation route map ───────────────────────────────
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
//  VITALS HISTORY DATA MODEL
// ══════════════════════════════════════════════════════════════
class VitalRecord {
  final String date;
  final String bp;
  final String heartRate;
  final String temp;
  final String status;
  const VitalRecord({
    required this.date,
    required this.bp,
    required this.heartRate,
    required this.temp,
    required this.status,
  });
}

const _kVitalHistory = [
  VitalRecord(date: 'Mar 2, 2026',  bp: '120/80', heartRate: '72 bpm', temp: '98.6°F', status: 'Normal'),
  VitalRecord(date: 'Feb 23, 2026', bp: '122/82', heartRate: '75 bpm', temp: '98.4°F', status: 'Normal'),
  VitalRecord(date: 'Feb 16, 2026', bp: '118/78', heartRate: '70 bpm', temp: '98.7°F', status: 'Normal'),
  VitalRecord(date: 'Feb 9, 2026',  bp: '130/86', heartRate: '80 bpm', temp: '99.1°F', status: 'Elevated'),
  VitalRecord(date: 'Feb 2, 2026',  bp: '125/83', heartRate: '77 bpm', temp: '98.9°F', status: 'Elevated'),
  VitalRecord(date: 'Jan 26, 2026', bp: '119/79', heartRate: '71 bpm', temp: '98.5°F', status: 'Normal'),
  VitalRecord(date: 'Jan 19, 2026', bp: '121/81', heartRate: '73 bpm', temp: '98.6°F', status: 'Normal'),
];

// ══════════════════════════════════════════════════════════════
//  ✅  VITALS HISTORY BOTTOM SHEET
// ══════════════════════════════════════════════════════════════
void showVitalsHistory(BuildContext context, bool privacyMode) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _VitalsHistorySheet(privacyMode: privacyMode),
  );
}

class _VitalsHistorySheet extends StatelessWidget {
  final bool privacyMode;
  const _VitalsHistorySheet({required this.privacyMode});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.78,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, controller) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFFF8FAFB),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(children: [
          // Handle
          Center(child: Container(
            width: 38, height: 4,
            margin: const EdgeInsets.only(top: 12, bottom: 4),
            decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2)),
          )),

          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFEEF2F7))),
            ),
            child: Row(children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                    color: const Color(0xFFDCEEFD),
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.monitor_heart_rounded,
                    color: _kPrimary, size: 20),
              ),
              const SizedBox(width: 12),
              const Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Vitals History',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800,
                          color: _kDarkText)),
                  Text('Last 7 recorded sessions',
                      style: TextStyle(fontSize: 11, color: _kSubText)),
                ],
              )),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(Icons.close, size: 16,
                      color: Colors.grey.shade500),
                ),
              ),
            ]),
          ),

          // Trend Banner
          Container(
            margin: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1A6FD4), Color(0xFF2E86DE)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(children: [
              const Icon(Icons.trending_down_rounded,
                  color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('BP Trending Normal',
                      style: TextStyle(color: Colors.white, fontSize: 13,
                          fontWeight: FontWeight.w700)),
                  Text('Avg: 122/81 over last 7 visits',
                      style: TextStyle(color: Colors.white.withOpacity(0.8),
                          fontSize: 11)),
                ],
              )),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20)),
                child: const Text('↓ Improving',
                    style: TextStyle(color: Colors.white,
                        fontSize: 10, fontWeight: FontWeight.w700)),
              ),
            ]),
          ),

          // Table Header
          Container(
            margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1A6FD4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(children: [
              Expanded(flex: 3, child: Text('Date',
                  style: TextStyle(color: Colors.white, fontSize: 11,
                      fontWeight: FontWeight.w700))),
              Expanded(flex: 2, child: Text('BP',
                  style: TextStyle(color: Colors.white, fontSize: 11,
                      fontWeight: FontWeight.w700))),
              Expanded(flex: 2, child: Text('Heart',
                  style: TextStyle(color: Colors.white, fontSize: 11,
                      fontWeight: FontWeight.w700))),
              Expanded(flex: 2, child: Text('Temp',
                  style: TextStyle(color: Colors.white, fontSize: 11,
                      fontWeight: FontWeight.w700))),
              Expanded(flex: 2, child: Text('Status',
                  style: TextStyle(color: Colors.white, fontSize: 11,
                      fontWeight: FontWeight.w700))),
            ]),
          ),

          // Records
          Expanded(
            child: ListView.builder(
              controller: controller,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              itemCount: _kVitalHistory.length,
              itemBuilder: (_, i) {
                final r = _kVitalHistory[i];
                final isNormal = r.status == 'Normal';
                final isFirst  = i == 0;
                return Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: isFirst
                        ? const Color(0xFFEBF4FF)
                        : (i.isEven ? Colors.white : const Color(0xFFFAFBFF)),
                    borderRadius: BorderRadius.circular(10),
                    border: isFirst
                        ? Border.all(color: const Color(0xFFBDD7F6))
                        : Border.all(color: const Color(0xFFEEF2F7)),
                  ),
                  child: Row(children: [
                    Expanded(flex: 3, child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.date,
                            style: TextStyle(fontSize: 11,
                                fontWeight: isFirst ? FontWeight.w700 : FontWeight.w500,
                                color: _kDarkText)),
                        if (isFirst)
                          const Text('Latest',
                              style: TextStyle(fontSize: 9, color: _kPrimary,
                                  fontWeight: FontWeight.w600)),
                      ],
                    )),
                    Expanded(flex: 2,
                      child: privacyMode
                          ? ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: Text(r.bp,
                            style: const TextStyle(fontSize: 11,
                                fontWeight: FontWeight.w600, color: _kPrimary)),
                      )
                          : Text(r.bp,
                          style: const TextStyle(fontSize: 11,
                              fontWeight: FontWeight.w600, color: _kPrimary)),
                    ),
                    Expanded(flex: 2,
                      child: privacyMode
                          ? ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: Text(r.heartRate,
                            style: const TextStyle(fontSize: 11,
                                color: Color(0xFFE53E3E))),
                      )
                          : Text(r.heartRate,
                          style: const TextStyle(fontSize: 11,
                              color: Color(0xFFE53E3E))),
                    ),
                    Expanded(flex: 2,
                      child: privacyMode
                          ? ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: Text(r.temp,
                            style: const TextStyle(fontSize: 11,
                                color: Color(0xFFED8936))),
                      )
                          : Text(r.temp,
                          style: const TextStyle(fontSize: 11,
                              color: Color(0xFFED8936))),
                    ),
                    Expanded(flex: 2, child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: isNormal
                            ? const Color(0xFFE8F5E9)
                            : const Color(0xFFFFF3CD),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(r.status,
                          style: TextStyle(
                              fontSize: 9, fontWeight: FontWeight.w700,
                              color: isNormal
                                  ? const Color(0xFF2E7D32)
                                  : const Color(0xFFB7791F))),
                    )),
                  ]),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  ✅  ADD TO CALENDAR BOTTOM SHEET
// ══════════════════════════════════════════════════════════════
void showAddToCalendar(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _AddToCalendarSheet(),
  );
}

class _AddToCalendarSheet extends StatefulWidget {
  const _AddToCalendarSheet();
  @override
  State<_AddToCalendarSheet> createState() => _AddToCalendarSheetState();
}

class _AddToCalendarSheetState extends State<_AddToCalendarSheet> {
  bool _reminderDay   = true;
  bool _reminder1Hour = true;
  bool _added         = false;
  String _selected    = 'Device Calendar';

  final _options = ['Device Calendar', 'Google Calendar', 'Outlook'];

  void _confirm() async {
    setState(() => _added = true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_added) {
      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(40),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 72, height: 72,
            decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9), shape: BoxShape.circle),
            child: const Icon(Icons.check_circle_outline_rounded,
                color: Color(0xFF38A169), size: 40),
          ),
          const SizedBox(height: 16),
          const Text('Added to Calendar!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800,
                  color: _kDarkText)),
          const SizedBox(height: 6),
          const Text('Your appointment reminder has been saved.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: _kSubText)),
          const SizedBox(height: 10),
        ]),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFB),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
          20, 12, 20, MediaQuery.of(context).viewInsets.bottom + 24),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Handle
              Center(child: Container(
                width: 38, height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2)),
              )),

              // Header
              Row(children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                      color: const Color(0xFFDEF7EC),
                      borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.calendar_month_rounded,
                      color: Color(0xFF38A169), size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Add to Calendar',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800,
                            color: _kDarkText)),
                    Text('Save appointment with reminders',
                        style: TextStyle(fontSize: 11, color: _kSubText)),
                  ],
                )),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8)),
                    child: Icon(Icons.close, size: 16, color: Colors.grey.shade500),
                  ),
                ),
              ]),

              const SizedBox(height: 18),

              // Appointment Summary
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FFF4),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFC6F6D5)),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Row(children: [
                    Icon(Icons.person_rounded, size: 14, color: Color(0xFF276749)),
                    SizedBox(width: 6),
                    Text('Dr. Sarah Chen  •  Cardiologist',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                            color: Color(0xFF276749))),
                  ]),
                  const SizedBox(height: 8),
                  _CalInfoRow(Icons.access_time_rounded,
                      'Fri, Mar 7, 2026  •  10:30 AM'),
                  const SizedBox(height: 4),
                  _CalInfoRow(Icons.location_on_rounded,
                      'Metro Hospital, Room 4B'),
                  const SizedBox(height: 4),
                  _CalInfoRow(Icons.medical_services_outlined, 'Follow-up Visit'),
                ]),
              ),

              const SizedBox(height: 18),

              // Calendar picker
              const Text('Add to',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                      color: _kDarkText)),
              const SizedBox(height: 10),
              Row(children: _options.map((opt) {
                final active = opt == _selected;
                return Expanded(child: GestureDetector(
                  onTap: () => setState(() => _selected = opt),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: active
                          ? const Color(0xFF38A169)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: active
                              ? const Color(0xFF38A169)
                              : Colors.grey.shade200),
                    ),
                    child: Center(child: Text(opt,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: active ? Colors.white : _kSubText))),
                  ),
                ));
              }).toList()),

              const SizedBox(height: 18),

              // Reminders
              const Text('Reminders',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                      color: _kDarkText)),
              const SizedBox(height: 10),
              _ReminderToggle(
                label: '1 day before',
                subLabel: 'Mar 6, 2026 at 10:30 AM',
                value: _reminderDay,
                onChanged: (v) => setState(() => _reminderDay = v),
              ),
              const SizedBox(height: 8),
              _ReminderToggle(
                label: '1 hour before',
                subLabel: 'Mar 7, 2026 at 9:30 AM',
                value: _reminder1Hour,
                onChanged: (v) => setState(() => _reminder1Hour = v),
              ),

              const SizedBox(height: 20),

              // Confirm button
              SizedBox(
                width: double.infinity, height: 48,
                child: ElevatedButton.icon(
                  onPressed: _confirm,
                  icon: const Icon(Icons.check_rounded, size: 18),
                  label: Text('Add to $_selected',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38A169),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ]),
      ),
    );
  }
}

class _CalInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _CalInfoRow(this.icon, this.text);
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, size: 12, color: const Color(0xFF276749)),
    const SizedBox(width: 6),
    Text(text, style: const TextStyle(fontSize: 11, color: Color(0xFF276749))),
  ]);
}

class _ReminderToggle extends StatelessWidget {
  final String label, subLabel;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ReminderToggle({
    required this.label, required this.subLabel,
    required this.value,  required this.onChanged,
  });
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: value ? const Color(0xFFF0FFF4) : Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(
          color: value ? const Color(0xFFC6F6D5) : Colors.grey.shade200),
    ),
    child: Row(children: [
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: TextStyle(
            fontSize: 12, fontWeight: FontWeight.w600,
            color: value ? const Color(0xFF276749) : _kDarkText)),
        Text(subLabel, style: TextStyle(
            fontSize: 10, color: value ? const Color(0xFF276749) : _kSubText)),
      ]),
      const Spacer(),
      Switch(
        value: value, onChanged: onChanged,
        activeColor: const Color(0xFF38A169),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  ✅  REQUEST REFILL BOTTOM SHEET
// ══════════════════════════════════════════════════════════════
void showRequestRefill(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _RequestRefillSheet(),
  );
}

class _RefillMed {
  final String name, dose, frequency, lastFilled, remaining;
  bool selected;
  _RefillMed({
    required this.name, required this.dose,
    required this.frequency, required this.lastFilled,
    required this.remaining, this.selected = true,
  });
}

class _RequestRefillSheet extends StatefulWidget {
  const _RequestRefillSheet();
  @override
  State<_RequestRefillSheet> createState() => _RequestRefillSheetState();
}

class _RequestRefillSheetState extends State<_RequestRefillSheet> {
  final _meds = [
    _RefillMed(name: 'Lisinopril',   dose: '10mg', frequency: 'Once daily',
        lastFilled: 'Feb 2, 2026',   remaining: '7 days left'),
    _RefillMed(name: 'Metformin',    dose: '500mg', frequency: 'Twice daily',
        lastFilled: 'Feb 10, 2026',  remaining: '15 days left'),
    _RefillMed(name: 'Atorvastatin', dose: '20mg', frequency: 'At bedtime',
        lastFilled: 'Jan 28, 2026',  remaining: '3 days left', selected: true),
  ];

  String _pharmacy = 'Metro Pharmacy – Main St';
  bool _submitted  = false;
  bool _submitting = false;

  final _pharmacies = [
    'Metro Pharmacy – Main St',
    'City Health Pharmacy',
    'HomeDelivery (2–3 days)',
  ];

  final _noteCtrl = TextEditingController();

  @override
  void dispose() { _noteCtrl.dispose(); super.dispose(); }

  Future<void> _submit() async {
    if (!_meds.any((m) => m.selected)) return;
    setState(() => _submitting = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    setState(() { _submitting = false; _submitted = true; });
    await Future.delayed(const Duration(milliseconds: 1600));
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) {
      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(40),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 72, height: 72,
            decoration: const BoxDecoration(
                color: Color(0xFFF3E8FF), shape: BoxShape.circle),
            child: const Icon(Icons.medication_rounded,
                color: Color(0xFF805AD5), size: 38),
          ),
          const SizedBox(height: 16),
          const Text('Refill Requested!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800,
                  color: _kDarkText)),
          const SizedBox(height: 6),
          const Text('Your pharmacist will be notified.\nExpect a call within 24 hours.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: _kSubText, height: 1.5)),
          const SizedBox(height: 10),
        ]),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFB),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
          20, 12, 20, MediaQuery.of(context).viewInsets.bottom + 24),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Handle
              Center(child: Container(
                width: 38, height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2)),
              )),

              // Header
              Row(children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                      color: const Color(0xFFF3E8FF),
                      borderRadius: BorderRadius.circular(10)),
                  child: const Icon(Icons.medication_rounded,
                      color: Color(0xFF805AD5), size: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Request Refill',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800,
                            color: _kDarkText)),
                    Text('Select medications to refill',
                        style: TextStyle(fontSize: 11, color: _kSubText)),
                  ],
                )),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8)),
                    child: Icon(Icons.close, size: 16, color: Colors.grey.shade500),
                  ),
                ),
              ]),

              const SizedBox(height: 18),

              // Medication list
              const Text('Select Medications',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                      color: _kDarkText)),
              const SizedBox(height: 10),

              ..._meds.map((m) {
                final lowStock = m.remaining.contains('3') || m.remaining.contains('7');
                return GestureDetector(
                  onTap: () => setState(() => m.selected = !m.selected),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: m.selected
                          ? const Color(0xFFF9F0FF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: m.selected
                              ? const Color(0xFFD6BCFA)
                              : Colors.grey.shade200,
                          width: m.selected ? 1.5 : 1),
                    ),
                    child: Row(children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 22, height: 22,
                        decoration: BoxDecoration(
                          color: m.selected
                              ? const Color(0xFF805AD5)
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: m.selected
                            ? const Icon(Icons.check_rounded,
                            size: 14, color: Colors.white)
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Text(m.name,
                                style: const TextStyle(fontSize: 13,
                                    fontWeight: FontWeight.w700, color: _kDarkText)),
                            const SizedBox(width: 6),
                            Text(m.dose,
                                style: const TextStyle(fontSize: 11,
                                    color: _kSubText)),
                            const Spacer(),
                            if (lowStock)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                    color: const Color(0xFFFFF3CD),
                                    borderRadius: BorderRadius.circular(5)),
                                child: const Text('Low Stock',
                                    style: TextStyle(fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFFB7791F))),
                              ),
                          ]),
                          const SizedBox(height: 3),
                          Row(children: [
                            Text(m.frequency,
                                style: const TextStyle(fontSize: 11,
                                    color: _kSubText)),
                            Text('  •  ',
                                style: TextStyle(color: Colors.grey.shade400,
                                    fontSize: 11)),
                            Text(m.remaining,
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: lowStock
                                        ? const Color(0xFFC62828)
                                        : const Color(0xFF276749))),
                          ]),
                          const SizedBox(height: 2),
                          Text('Last filled: ${m.lastFilled}',
                              style: TextStyle(fontSize: 10,
                                  color: Colors.grey.shade400)),
                        ],
                      )),
                    ]),
                  ),
                );
              }),

              const SizedBox(height: 12),

              // Pharmacy
              const Text('Pickup Pharmacy',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                      color: _kDarkText)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _pharmacy, isExpanded: true,
                    icon: Icon(Icons.keyboard_arrow_down,
                        color: Colors.grey.shade500, size: 18),
                    style: const TextStyle(fontSize: 12, color: _kDarkText),
                    items: _pharmacies.map((p) =>
                        DropdownMenuItem(value: p, child: Text(p))).toList(),
                    onChanged: (v) => setState(() => _pharmacy = v!),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Notes
              const Text('Notes (optional)',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                      color: _kDarkText)),
              const SizedBox(height: 8),
              TextField(
                controller: _noteCtrl,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'Any special instructions for the pharmacist...',
                  hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
                  contentPadding: const EdgeInsets.all(12),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade200)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey.shade200)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                          color: Color(0xFF805AD5), width: 1.5)),
                  filled: true,
                  fillColor: Colors.white,
                ),
                style: const TextStyle(fontSize: 12),
              ),

              const SizedBox(height: 20),

              // Submit
              SizedBox(
                width: double.infinity, height: 48,
                child: ElevatedButton(
                  onPressed: (_meds.any((m) => m.selected) && !_submitting)
                      ? _submit
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF805AD5),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    disabledBackgroundColor:
                    const Color(0xFF805AD5).withOpacity(0.5),
                  ),
                  child: _submitting
                      ? const SizedBox(width: 20, height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                      : Text(
                    'Request Refill for ${_meds.where((m) => m.selected).length} Medication(s)',
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  SIDE DRAWER
// ══════════════════════════════════════════════════════════════
class _NavEntry {
  final IconData icon;
  final String label;
  const _NavEntry({required this.icon, required this.label});
}

const _mainEntries = [
  _NavEntry(icon: Icons.dashboard_outlined,   label: 'Dashboard'),
  _NavEntry(icon: Icons.list_alt_outlined,     label: 'Appointment List'),
  _NavEntry(icon: Icons.people_outline,        label: 'Doctors'),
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
  const AppSideDrawer({super.key, this.activeItem = 'Patient', this.onClose});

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
                  child: const Icon(Icons.close,
                      color: _kDrawerText, size: 18)),
          ]),
        ),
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
                color: const Color(0xFF1E3A5F), shape: BoxShape.circle,
                border: Border.all(
                    color: _kDrawerActiveText.withOpacity(0.4), width: 1.5),
              ),
              child: const Icon(Icons.person,
                  color: _kDrawerActiveText, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Siddharth Sharma',
                  style: TextStyle(color: Colors.white, fontSize: 12,
                      fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text('Patient  •  #SS-2024',
                  style: TextStyle(
                      color: _kDrawerText.withOpacity(0.7), fontSize: 10),
                  overflow: TextOverflow.ellipsis),
            ])),
          ]),
        ),
        const SizedBox(height: 8),
        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
          ]),
        )),
        Container(
          margin: const EdgeInsets.all(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              onClose?.call();
              Navigator.of(context).pushNamedAndRemoveUntil(
                  AppRoutes.login, (route) => false);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A0A0A),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.withOpacity(0.2)),
              ),
              child: const Row(children: [
                Icon(Icons.logout_rounded,
                    color: Color(0xFFEF5350), size: 18),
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

class _DrawerNavTile extends StatefulWidget {
  final _NavEntry item;
  final bool isActive;
  final VoidCallback? onClose;
  const _DrawerNavTile({
    required this.item, required this.isActive, this.onClose,
  });
  @override
  State<_DrawerNavTile> createState() => _DrawerNavTileState();
}

class _DrawerNavTileState extends State<_DrawerNavTile> {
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
            color: active ? _kDrawerActiveBg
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
//  APP
// ══════════════════════════════════════════════════════════════
class PatientDashboardApp extends StatelessWidget {
  const PatientDashboardApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Patient Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _kPrimary),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const PatientDashboardScreen(),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  MAIN SCREEN
// ══════════════════════════════════════════════════════════════
class PatientDashboardScreen extends StatefulWidget {
  const PatientDashboardScreen({super.key});
  @override
  State<PatientDashboardScreen> createState() =>
      _PatientDashboardScreenState();
}

class _PatientDashboardScreenState extends State<PatientDashboardScreen>
    with SingleTickerProviderStateMixin {

  static const double _drawerWidth  = 240.0;
  static const double _edgeHitWidth = 24.0;
  late AnimationController _ctrl;
  late Animation<double>   _anim;
  bool   _isDragging  = false;
  double _dragStartX  = 0, _dragStartY = 0;
  bool   _dragDecided = false;

  bool _privacyMode       = false;
  int  _notificationCount = 3;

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
  void _toggleDrawer() =>
      _ctrl.value > 0.5 ? _closeDrawer() : _openDrawer();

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
    _ctrl.value =
        (_ctrl.value + e.delta.dx / _drawerWidth).clamp(0.0, 1.0);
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
      backgroundColor: const Color(0xFFF0F4FA),
      body: SafeArea(child: Stack(children: [

        // ══ Main content ═══════════════════════════════════
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _DashboardHeader(
            notificationCount: _notificationCount,
            onMenuTap: _toggleDrawer,
            onNotificationTap: () =>
                setState(() => _notificationCount = 0),
          ),
          Expanded(child: Listener(
            onPointerDown:   _onPointerDown,
            onPointerMove:   _onPointerMove,
            onPointerUp:     _onPointerUp,
            onPointerCancel: _onPointerCancel,
            child: DashboardBody(
              privacyMode: _privacyMode,
              // ✅ Pass context so cards can open their sheets
              pageContext: context,
            ),
          )),
          PrivacyModeBar(
            privacyMode: _privacyMode,
            onChanged: (val) => setState(() => _privacyMode = val),
          ),
        ]),

        // ══ Scrim + sliding drawer ══════════════════════════
        AnimatedBuilder(
          animation: _anim,
          builder: (_, __) {
            final p = _anim.value;
            if (p == 0.0) return const SizedBox.shrink();
            return Stack(children: [
              GestureDetector(
                onTap: _closeDrawer,
                child: Container(
                    color: Colors.black.withOpacity(0.52 * p)),
              ),
              Positioned(
                top: 0, bottom: 0, left: 0, width: _drawerWidth,
                child: Transform.translate(
                  offset: Offset(_drawerWidth * (p - 1.0), 0),
                  child: AppSideDrawer(
                      activeItem: 'Patient', onClose: _closeDrawer),
                ),
              ),
            ]);
          },
        ),

        // ══ Left-edge swipe zone ════════════════════════════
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
      ])),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  HEADER
// ══════════════════════════════════════════════════════════════
class _DashboardHeader extends StatelessWidget {
  final int notificationCount;
  final VoidCallback onMenuTap;
  final VoidCallback onNotificationTap;

  const _DashboardHeader({
    required this.notificationCount,
    required this.onMenuTap,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(children: [
        GestureDetector(
          onTap: onMenuTap, behavior: HitTestBehavior.opaque,
          child: Container(width: 40, height: 40, alignment: Alignment.center,
              child: const Icon(Icons.menu_rounded,
                  color: Color(0xFF4A6FA5), size: 24)),
        ),
        const SizedBox(width: 6),
        Container(
          width: 30, height: 30,
          decoration: BoxDecoration(
              color: _kPrimary, borderRadius: BorderRadius.circular(8)),
          child: const Icon(Icons.local_hospital_rounded,
              color: Colors.white, size: 17),
        ),
        const SizedBox(width: 6),
        const Text('MedPortal',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700,
                color: _kDarkText, letterSpacing: 0.2)),
        const SizedBox(width: 8),
        Expanded(child: Row(children: [
          const CircleAvatar(
            radius: 15, backgroundColor: _kPrimary,
            child: Text('SS', style: TextStyle(color: Colors.white,
                fontWeight: FontWeight.bold, fontSize: 10)),
          ),
          const SizedBox(width: 7),
          Flexible(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text('Siddharth Sharma',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                      color: _kDarkText),
                  overflow: TextOverflow.ellipsis, maxLines: 1),
              Text('Age 21  •  Patient',
                  style: TextStyle(fontSize: 10, color: _kSubText),
                  overflow: TextOverflow.ellipsis, maxLines: 1),
            ],
          )),
        ])),
        const SizedBox(width: 6),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.phone_in_talk_rounded, size: 12),
          label: const Text('Nurse'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _kPrimary, foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)),
            elevation: 1,
            textStyle: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 11),
          ),
        ),
        const SizedBox(width: 2),
        Stack(clipBehavior: Clip.none, children: [
          GestureDetector(
            onTap: onNotificationTap, behavior: HitTestBehavior.opaque,
            child: Container(width: 34, height: 34, alignment: Alignment.center,
                child: const Icon(Icons.notifications_rounded,
                    color: Color(0xFF4A6FA5), size: 20)),
          ),
          if (notificationCount > 0)
            Positioned(right: 3, top: 3,
              child: Container(
                width: 14, height: 14,
                decoration: const BoxDecoration(
                    color: Color(0xFFE53E3E), shape: BoxShape.circle),
                child: Center(child: Text('$notificationCount',
                    style: const TextStyle(color: Colors.white,
                        fontSize: 8, fontWeight: FontWeight.bold))),
              ),
            ),
        ]),
        GestureDetector(
          onTap: () {}, behavior: HitTestBehavior.opaque,
          child: Container(width: 34, height: 34, alignment: Alignment.center,
              child: const Icon(Icons.settings_rounded,
                  color: Color(0xFF4A6FA5), size: 20)),
        ),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  DASHBOARD BODY  — now receives pageContext for sheet callbacks
// ══════════════════════════════════════════════════════════════
class DashboardBody extends StatelessWidget {
  final bool privacyMode;
  // ✅ pageContext is passed down so cards can open sheets using
  //    the Scaffold's context (avoids modal bottom sheet issues).
  final BuildContext pageContext;

  const DashboardBody({
    super.key,
    required this.privacyMode,
    required this.pageContext,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Dashboard Overview',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700,
                color: _kDarkText)),
        const SizedBox(height: 4),
        Text('Monday, March 2, 2026  •  Room 214',
            style: TextStyle(fontSize: 12, color: Colors.grey[500])),
        const SizedBox(height: 20),
        LayoutBuilder(builder: (context, constraints) {
          final isWide = constraints.maxWidth > 660;
          if (isWide) {
            return Column(children: [
              IntrinsicHeight(child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: VitalsSummaryCard(
                      privacyMode: privacyMode,
                      pageContext: pageContext)),
                  const SizedBox(width: 16),
                  Expanded(child: NextAppointmentCard(
                      privacyMode: privacyMode,
                      pageContext: pageContext)),
                ],
              )),
              const SizedBox(height: 16),
              IntrinsicHeight(child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: ActiveMedsCard(
                      privacyMode: privacyMode,
                      pageContext: pageContext)),
                  const SizedBox(width: 16),
                  Expanded(child: LabResultsCard(privacyMode: privacyMode)),
                ],
              )),
            ]);
          } else {
            return Column(children: [
              VitalsSummaryCard(privacyMode: privacyMode,
                  pageContext: pageContext),
              const SizedBox(height: 14),
              NextAppointmentCard(privacyMode: privacyMode,
                  pageContext: pageContext),
              const SizedBox(height: 14),
              ActiveMedsCard(privacyMode: privacyMode,
                  pageContext: pageContext),
              const SizedBox(height: 14),
              LabResultsCard(privacyMode: privacyMode),
            ]);
          }
        }),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  CARD BASE
// ══════════════════════════════════════════════════════════════
class DashboardCard extends StatelessWidget {
  final Widget child;
  final Color? accentColor;
  const DashboardCard({super.key, required this.child, this.accentColor});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: accentColor != null
          ? Border(left: BorderSide(color: accentColor!, width: 4))
          : null,
      boxShadow: const [
        BoxShadow(color: Color(0x10000000),
            blurRadius: 14, offset: Offset(0, 4)),
      ],
    ),
    child: child,
  );
}

Widget _blurredText(String text, bool privacyMode, TextStyle style) {
  if (!privacyMode) return Text(text, style: style);
  return ImageFiltered(
    imageFilter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
    child: Text(text, style: style),
  );
}

// ══════════════════════════════════════════════════════════════
//  CARD 1 – VITALS SUMMARY  ✅ View History now functional
// ══════════════════════════════════════════════════════════════
class VitalsSummaryCard extends StatelessWidget {
  final bool privacyMode;
  final BuildContext pageContext;
  const VitalsSummaryCard({
    super.key, required this.privacyMode, required this.pageContext,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      accentColor: _kPrimary,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Icon(Icons.monitor_heart_rounded,
                    color: Colors.blue[600], size: 18),
                const SizedBox(width: 8),
                const Text('Vitals Summary',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                        color: _kDarkText)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(20)),
                  child: const Text('● Normal',
                      style: TextStyle(color: Color(0xFF2E7D32),
                          fontSize: 10, fontWeight: FontWeight.w600)),
                ),
              ]),
              const SizedBox(height: 14),
              _blurredText('120/80', privacyMode,
                  const TextStyle(fontSize: 36, fontWeight: FontWeight.w800,
                      color: _kPrimary, letterSpacing: -1)),
              const SizedBox(height: 2),
              const Text('Blood Pressure (mmHg)',
                  style: TextStyle(fontSize: 11, color: _kSubText)),
              const SizedBox(height: 12),
              Row(children: [
                _VitalChip(icon: Icons.favorite_rounded, value: '72 bpm',
                    color: const Color(0xFFE53E3E), privacyMode: privacyMode),
                const SizedBox(width: 8),
                _VitalChip(icon: Icons.thermostat_rounded, value: '98.6°F',
                    color: const Color(0xFFED8936), privacyMode: privacyMode),
              ]),
              const SizedBox(height: 12),
              // ✅ FUNCTIONAL: Opens Vitals History sheet
              TextButton(
                onPressed: () => showVitalsHistory(pageContext, privacyMode),
                style: TextButton.styleFrom(
                    padding: EdgeInsets.zero, minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                child: const Text('View History →',
                    style: TextStyle(color: _kPrimary,
                        fontWeight: FontWeight.w600, fontSize: 12)),
              ),
            ]),
      ),
    );
  }
}

class _VitalChip extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color color;
  final bool privacyMode;
  const _VitalChip({required this.icon, required this.value,
    required this.color, required this.privacyMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 13),
        const SizedBox(width: 5),
        privacyMode
            ? ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Text(value, style: TextStyle(color: color, fontSize: 12,
              fontWeight: FontWeight.w600)),
        )
            : Text(value, style: TextStyle(color: color, fontSize: 12,
            fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  CARD 2 – NEXT APPOINTMENT  ✅ Add to Calendar now functional
// ══════════════════════════════════════════════════════════════
class NextAppointmentCard extends StatelessWidget {
  final bool privacyMode;
  final BuildContext pageContext;
  const NextAppointmentCard({
    super.key, required this.privacyMode, required this.pageContext,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      accentColor: const Color(0xFF38A169),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Icon(Icons.calendar_today_rounded,
                    color: Colors.green[700], size: 18),
                const SizedBox(width: 8),
                const Text('Next Appointment',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                        color: _kDarkText)),
              ]),
              const SizedBox(height: 14),
              _blurredText('Dr. Sarah Chen', privacyMode,
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.w700,
                      color: _kDarkText)),
              const SizedBox(height: 4),
              const Text('Cardiologist  •  Follow-up',
                  style: TextStyle(fontSize: 11, color: _kSubText)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
                decoration: BoxDecoration(
                    color: const Color(0xFFF0FFF4),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFC6F6D5))),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.access_time_rounded,
                      size: 14, color: Color(0xFF276749)),
                  const SizedBox(width: 7),
                  Flexible(child: _blurredText(
                    'Fri, Mar 7, 2026  •  10:30 AM', privacyMode,
                    const TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                        color: Color(0xFF276749)),
                  )),
                ]),
              ),
              const SizedBox(height: 14),
              // ✅ FUNCTIONAL: Opens Add to Calendar sheet
              ElevatedButton.icon(
                onPressed: () => showAddToCalendar(pageContext),
                icon: const Icon(Icons.add_rounded, size: 15),
                label: const Text('Add to Calendar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38A169),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9)),
                  textStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  CARD 3 – ACTIVE MEDICATIONS  ✅ Request Refill now functional
// ══════════════════════════════════════════════════════════════
class ActiveMedsCard extends StatelessWidget {
  final bool privacyMode;
  final BuildContext pageContext;
  const ActiveMedsCard({
    super.key, required this.privacyMode, required this.pageContext,
  });

  @override
  Widget build(BuildContext context) {
    const meds = [
      ('Lisinopril',   '10mg',  'Once daily'),
      ('Metformin',    '500mg', 'Twice daily'),
      ('Atorvastatin', '20mg',  'At bedtime'),
    ];
    return DashboardCard(
      accentColor: const Color(0xFF805AD5),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Icon(Icons.medication_rounded,
                    color: Colors.purple[600], size: 18),
                const SizedBox(width: 8),
                const Text('Active Medications',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                        color: _kDarkText)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFFF3E8FF),
                      borderRadius: BorderRadius.circular(20)),
                  child: const Text('3 active',
                      style: TextStyle(color: Color(0xFF6B21A8),
                          fontSize: 10, fontWeight: FontWeight.w600)),
                ),
              ]),
              const SizedBox(height: 12),
              for (final m in meds) ...[
                _MedRow(med: m, privacyMode: privacyMode),
                const SizedBox(height: 7),
              ],
              const SizedBox(height: 4),
              // ✅ FUNCTIONAL: Opens Request Refill sheet
              OutlinedButton.icon(
                onPressed: () => showRequestRefill(pageContext),
                icon: const Icon(Icons.refresh_rounded, size: 14),
                label: const Text('Request Refill'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF805AD5),
                  side: const BorderSide(color: Color(0xFF805AD5)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9)),
                  textStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ]),
      ),
    );
  }
}

class _MedRow extends StatelessWidget {
  final (String, String, String) med;
  final bool privacyMode;
  const _MedRow({required this.med, required this.privacyMode});

  @override
  Widget build(BuildContext context) {
    Widget row = Row(children: [
      Container(width: 7, height: 7,
          decoration: const BoxDecoration(
              color: Color(0xFF805AD5), shape: BoxShape.circle)),
      const SizedBox(width: 10),
      Text(med.$1, style: const TextStyle(fontSize: 12,
          fontWeight: FontWeight.w600, color: _kDarkText)),
      const SizedBox(width: 5),
      Text(med.$2, style: const TextStyle(fontSize: 11, color: _kSubText)),
      const Spacer(),
      Text(med.$3, style: const TextStyle(fontSize: 11,
          color: Color(0xFF805AD5), fontWeight: FontWeight.w500)),
    ]);
    if (privacyMode) {
      return ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), child: row);
    }
    return row;
  }
}

// ══════════════════════════════════════════════════════════════
//  CARD 4 – LAB RESULTS
// ══════════════════════════════════════════════════════════════
class LabResultsCard extends StatelessWidget {
  final bool privacyMode;
  const LabResultsCard({super.key, required this.privacyMode});

  @override
  Widget build(BuildContext context) {
    return DashboardCard(
      accentColor: const Color(0xFFDD6B20),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Icon(Icons.science_rounded, color: Colors.orange[700], size: 18),
                const SizedBox(width: 8),
                const Text('Lab Results',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700,
                        color: _kDarkText)),
                const Spacer(),
                const Text('Mar 1, 2026',
                    style: TextStyle(fontSize: 10, color: _kSubText)),
              ]),
              const SizedBox(height: 12),
              _LabRow(label: 'Blood Panel', value: 'Normal',
                  isNormal: true,  privacyMode: privacyMode),
              const SizedBox(height: 7),
              _LabRow(label: 'Glucose',     value: '142 mg/dL',
                  isNormal: false, privacyMode: privacyMode),
              const SizedBox(height: 7),
              _LabRow(label: 'Cholesterol', value: 'Normal',
                  isNormal: true,  privacyMode: privacyMode),
              const SizedBox(height: 7),
              _LabRow(label: 'HbA1c',       value: '7.2%',
                  isNormal: false, privacyMode: privacyMode),
              const SizedBox(height: 10),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download_rounded, size: 14),
                label: const Text('Download Full Report'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFDD6B20),
                  padding: EdgeInsets.zero, minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  textStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ]),
      ),
    );
  }
}

class _LabRow extends StatelessWidget {
  final String label, value;
  final bool isNormal, privacyMode;
  const _LabRow({required this.label, required this.value,
    required this.isNormal, required this.privacyMode});

  @override
  Widget build(BuildContext context) {
    final statusColor = isNormal
        ? const Color(0xFF2E7D32) : const Color(0xFFC62828);
    final statusBg    = isNormal
        ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
          color: statusBg, borderRadius: BorderRadius.circular(8)),
      child: Row(children: [
        Text(label, style: TextStyle(fontSize: 12,
            fontWeight: FontWeight.w500, color: statusColor)),
        const Spacer(),
        privacyMode
            ? ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Text(value, style: TextStyle(fontSize: 11,
              fontWeight: FontWeight.w700, color: statusColor)),
        )
            : Text(value, style: TextStyle(fontSize: 11,
            fontWeight: FontWeight.w700, color: statusColor)),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  PRIVACY MODE BAR
// ══════════════════════════════════════════════════════════════
class PrivacyModeBar extends StatelessWidget {
  final bool privacyMode;
  final ValueChanged<bool> onChanged;
  const PrivacyModeBar({
    super.key, required this.privacyMode, required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Icon(
            privacyMode
                ? Icons.visibility_off_rounded
                : Icons.visibility_rounded,
            key: ValueKey(privacyMode),
            color: privacyMode
                ? const Color(0xFFE53E3E)
                : const Color(0xFF6B8BAD),
            size: 16,
          ),
        ),
        const SizedBox(width: 7),
        Text('Privacy Mode',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                color: privacyMode
                    ? const Color(0xFFE53E3E)
                    : const Color(0xFF4A6FA5))),
        Switch(
          value: privacyMode, onChanged: onChanged,
          activeColor: const Color(0xFFE53E3E),
          inactiveTrackColor: const Color(0xFFDCEEFD),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ]),
    );
  }
}