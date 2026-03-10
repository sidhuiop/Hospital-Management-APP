import 'package:flutter/material.dart';
import 'package:hospital_management/core/app_routes.dart';

// ✅ Import the shared global list + Appointment model from appointment_list_page
import '../categories/appointment_list_page.dart'
    show kSharedAppointments, Appointment, AppStatus, PayStatus;

// ══════════════════════════════════════════════════════════════
//  SERVICES PAGE  —  MediCare HMS
//  ✅ FIXED: Bookings are now inserted into kSharedAppointments
//  so AppointmentListPage shows them immediately on navigation.
// ══════════════════════════════════════════════════════════════

// ── Service Model ─────────────────────────────────────────────
class ServiceModel {
  final String id;
  final String title;
  final double price;
  final int durationMinutes;
  final String category;
  final String clinic;
  final String imageUrl;
  final bool hasVideo;
  final bool isFeatured;
  final String description;
  final List<String> includes;
  final double rating;
  final int reviewCount;

  const ServiceModel({
    required this.id,
    required this.title,
    required this.price,
    required this.durationMinutes,
    required this.category,
    required this.clinic,
    required this.imageUrl,
    this.hasVideo = false,
    this.isFeatured = false,
    this.description = '',
    this.includes = const [],
    this.rating = 4.5,
    this.reviewCount = 0,
  });
}

// ── Booked Appointment Model ──────────────────────────────────
class BookedAppointment {
  final String id;
  final String serviceName;
  final String clinic;
  final String patientName;
  final String patientPhone;
  final String patientEmail;
  final String date;
  final String timeSlot;
  final double price;
  final DateTime bookedAt;

  BookedAppointment({
    required this.id,
    required this.serviceName,
    required this.clinic,
    required this.patientName,
    required this.patientPhone,
    required this.patientEmail,
    required this.date,
    required this.timeSlot,
    required this.price,
    required this.bookedAt,
  });
}

// ── Sample Data ───────────────────────────────────────────────
final List<ServiceModel> _kServices = [
  ServiceModel(
    id: '1', title: 'Tooth Extraction', price: 500,
    durationMinutes: 30, category: 'Oral Surgery', clinic: 'City Dental',
    imageUrl: 'https://images.unsplash.com/photo-1609840114035-3c981b782dfe?w=400&q=80',
    hasVideo: true, rating: 4.8, reviewCount: 124,
    description: 'Professional tooth extraction performed by expert oral surgeons using the latest techniques for minimal discomfort and fast recovery.',
    includes: ['Initial consultation', 'Local anesthesia', 'Post-op care kit', 'Follow-up visit'],
  ),
  ServiceModel(
    id: '2', title: 'CT Scan', price: 3500,
    durationMinutes: 20, category: 'Cardiology', clinic: 'Metro Hospital',
    imageUrl: 'https://images.unsplash.com/photo-1530026186672-2cd00ffc50fe?w=400&q=80',
    rating: 4.6, reviewCount: 89,
    description: 'High-resolution CT scan with advanced imaging technology providing detailed cross-sectional views for accurate diagnosis.',
    includes: ['Full body scan', 'Radiologist report', 'Digital CD copy', 'Same-day results'],
  ),
  ServiceModel(
    id: '3', title: 'XRAY', price: 2500,
    durationMinutes: 15, category: 'Joint Replacement', clinic: 'City Hospital',
    imageUrl: 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=400&q=80',
    rating: 4.4, reviewCount: 67,
    description: 'Digital X-ray imaging service providing quick and accurate bone and tissue analysis with minimal radiation exposure.',
    includes: ['Digital X-ray', 'Radiologist review', 'Printed report', 'Digital copy'],
  ),
  ServiceModel(
    id: '4', title: 'Cataract Surgery', price: 100,
    durationMinutes: 30, category: 'Ophthalmology', clinic: 'Eye Care Center',
    imageUrl: 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=400&q=80',
    isFeatured: true, rating: 4.9, reviewCount: 203,
    description: 'Advanced cataract removal surgery using phacoemulsification technique with premium intraocular lens implant for crystal clear vision.',
    includes: ['Pre-op evaluation', 'Premium IOL', 'Surgery fee', '3 follow-up visits'],
  ),
  ServiceModel(
    id: '5', title: 'Laser Eye Surgery', price: 1200,
    durationMinutes: 45, category: 'Ophthalmology', clinic: 'Eye Care Center',
    imageUrl: 'https://images.unsplash.com/photo-1588776814546-1ffbb172ef4f?w=400&q=80',
    hasVideo: true, rating: 4.7, reviewCount: 156,
    description: 'LASIK laser vision correction for permanent freedom from glasses and contact lenses with 99% success rate.',
    includes: ['Eye examination', 'LASIK procedure', 'Protective eyewear', '1-year aftercare'],
  ),
  ServiceModel(
    id: '6', title: 'Chemical Peel', price: 350,
    durationMinutes: 60, category: 'Cosmetic Dermatology', clinic: 'Skin Clinic',
    imageUrl: 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?w=400&q=80',
    rating: 4.3, reviewCount: 45,
    description: 'Professional chemical peel treatment to rejuvenate skin, reduce fine lines, and improve overall skin texture and tone.',
    includes: ['Skin analysis', 'Peel treatment', 'Hydrating mask', 'Aftercare kit'],
  ),
  ServiceModel(
    id: '7', title: 'Botox Treatment', price: 800,
    durationMinutes: 30, category: 'Cosmetic Dermatology', clinic: 'Skin Clinic',
    imageUrl: 'https://images.unsplash.com/photo-1616394584738-fc6e612e71b9?w=400&q=80',
    rating: 4.5, reviewCount: 98,
    description: 'FDA-approved Botox injections administered by certified dermatologists for wrinkle reduction and facial rejuvenation.',
    includes: ['Consultation', 'Botox injection', 'Touch-up session', '2-week follow-up'],
  ),
  ServiceModel(
    id: '8', title: 'Mohs Surgery', price: 2200,
    durationMinutes: 120, category: 'Mohs Surgery', clinic: 'Metro Hospital',
    imageUrl: 'https://images.unsplash.com/photo-1551190822-a9333d879b1f?w=400&q=80',
    rating: 4.8, reviewCount: 32,
    description: 'Highly precise skin cancer removal surgery with the highest cure rate, preserving maximum healthy tissue.',
    includes: ['Pre-surgical consult', 'Mohs procedure', 'Pathology', 'Wound closure'],
  ),
  ServiceModel(
    id: '9', title: 'Cardiac Stress Test', price: 950,
    durationMinutes: 60, category: 'Cardiology', clinic: 'Metro Hospital',
    imageUrl: 'https://images.unsplash.com/photo-1628348070889-cb656235b4eb?w=400&q=80',
    hasVideo: true, rating: 4.6, reviewCount: 77,
    description: 'Comprehensive cardiac stress test to evaluate heart function under exertion and detect coronary artery disease.',
    includes: ['ECG monitoring', 'Exercise protocol', 'Cardiologist review', 'Detailed report'],
  ),
  ServiceModel(
    id: '10', title: 'Knee Replacement', price: 15000,
    durationMinutes: 180, category: 'Joint Replacement', clinic: 'City Hospital',
    imageUrl: 'https://images.unsplash.com/photo-1579684453423-f84349ef60b0?w=400&q=80',
    rating: 4.9, reviewCount: 61,
    description: 'Total knee replacement surgery using robotic-assisted technology for precise implant placement and faster recovery.',
    includes: ['Pre-op assessment', 'Surgery & implant', 'Physiotherapy', '6-month follow-up'],
  ),
  ServiceModel(
    id: '11', title: 'Teeth Whitening', price: 250,
    durationMinutes: 60, category: 'Oral Surgery', clinic: 'City Dental',
    imageUrl: 'https://images.unsplash.com/photo-1581594693702-fbdc51b2763b?w=400&q=80',
    rating: 4.2, reviewCount: 189,
    description: 'Professional in-office teeth whitening treatment achieving up to 8 shades brighter smile in a single session.',
    includes: ['Teeth cleaning', 'Whitening treatment', 'Custom trays', 'Home kit'],
  ),
  ServiceModel(
    id: '12', title: 'Echocardiography', price: 1800,
    durationMinutes: 45, category: 'Cardiology', clinic: 'Metro Hospital',
    imageUrl: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=400&q=80',
    isFeatured: true, rating: 4.7, reviewCount: 114,
    description: 'Advanced ultrasound imaging of the heart to assess cardiac structure and function with real-time visualization.',
    includes: ['2D echo imaging', 'Doppler study', 'Cardiologist report', 'Same-day results'],
  ),
];

// ── Filter helpers ────────────────────────────────────────────
const _clinics     = ['All Clinic',    'City Hospital', 'City Dental', 'Metro Hospital', 'Eye Care Center', 'Skin Clinic'];
const _priceRanges = ['All Price',     'Under \$500', '\$500 – \$1,000', '\$1,000 – \$5,000', 'Above \$5,000'];
const _categories  = ['All Category', 'Oral Surgery', 'Cardiology', 'Joint Replacement', 'Ophthalmology', 'Cosmetic Dermatology', 'Mohs Surgery'];

// Colors
const _kCoral   = Color(0xFFF07167);
const _kPrimary = Color(0xFF1565C0);
const _kBg      = Color(0xFFF5F7FA);
const _kGreen   = Color(0xFF22C55E);

const _kDrawerBg         = Color(0xFF0F1B2D);
const _kDrawerActiveBg   = Color(0xFF1A3A5C);
const _kDrawerActiveText = Color(0xFF4FC3F7);
const _kDrawerText       = Color(0xFFB0BEC5);
const _kDrawerSection    = Color(0xFF546E7A);

const Map<String, String> _kRoutes = {
  'Dashboard':        AppRoutes.adminDashboard,
  'Appointment List': AppRoutes.appointments,
  'Doctors':          AppRoutes.doctorDashboard,
  'Clinics':          AppRoutes.clinics,
  'Categories':       AppRoutes.categories,
  'Services':         AppRoutes.services,
  'Patient':          AppRoutes.patientDashboard,
};

// Avatar pool for service-booked appointments
const _kAvatarPool = [
  'https://randomuser.me/api/portraits/men/10.jpg',
  'https://randomuser.me/api/portraits/women/10.jpg',
  'https://randomuser.me/api/portraits/men/20.jpg',
  'https://randomuser.me/api/portraits/women/20.jpg',
  'https://randomuser.me/api/portraits/men/30.jpg',
  'https://randomuser.me/api/portraits/women/30.jpg',
];

// ══════════════════════════════════════════════════════════════
//  ✅ HELPER: Convert BookedAppointment → Appointment
//  and insert into the shared global list so AppointmentListPage
//  can see it without any state management library.
// ══════════════════════════════════════════════════════════════
void _syncToSharedList(BookedAppointment booked) {
  // Compute the next ID from the current global list
  final nextId = kSharedAppointments.isEmpty
      ? 1
      : kSharedAppointments.map((a) => a.id).reduce((a, b) => a > b ? a : b) + 1;

  final appt = Appointment(
    id:           nextId,
    patientName:  booked.patientName,
    patientEmail: booked.patientEmail.isEmpty ? 'N/A' : booked.patientEmail,
    avatarUrl:    _kAvatarPool[nextId % _kAvatarPool.length],
    dateTime:     booked.bookedAt,
    service:      booked.serviceName,
    price:        booked.price,
    status:       AppStatus.pending,
    payStatus:    PayStatus.pending,
  );

  // Insert at the top so it's the first row on AppointmentListPage
  kSharedAppointments.insert(0, appt);
}

// ══════════════════════════════════════════════════════════════
//  ✅ BOOK APPOINTMENT BOTTOM SHEET
// ══════════════════════════════════════════════════════════════
class _BookAppointmentSheet extends StatefulWidget {
  final ServiceModel service;
  final String selectedDate;
  final String selectedSlot;
  final void Function(BookedAppointment) onBooked;

  const _BookAppointmentSheet({
    required this.service,
    required this.selectedDate,
    required this.selectedSlot,
    required this.onBooked,
  });

  @override
  State<_BookAppointmentSheet> createState() => _BookAppointmentSheetState();
}

class _BookAppointmentSheetState extends State<_BookAppointmentSheet> {
  final _nameCtrl  = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _formKey   = GlobalKey<FormState>();
  bool _submitting = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _submitting = true);
    await Future.delayed(const Duration(milliseconds: 800));

    final appt = BookedAppointment(
      id:           'APT-${DateTime.now().millisecondsSinceEpoch}',
      serviceName:  widget.service.title,
      clinic:       widget.service.clinic,
      patientName:  _nameCtrl.text.trim(),
      patientPhone: _phoneCtrl.text.trim(),
      patientEmail: _emailCtrl.text.trim(),
      date:         widget.selectedDate,
      timeSlot:     widget.selectedSlot,
      price:        widget.service.price,
      bookedAt:     DateTime.now(),
    );

    if (mounted) {
      Navigator.pop(context);
      widget.onBooked(appt);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(
        20, 12, 20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [

            // Drag handle
            Center(child: Container(
              width: 36, height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)),
            )),

            // Header
            Row(children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: const Color(0xFFEBF0FF), borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.event_available_outlined, color: _kPrimary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Book Appointment',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
                Text('Fill in your details to confirm',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
              ])),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                  child: Icon(Icons.close, size: 16, color: Colors.grey.shade500),
                ),
              ),
            ]),

            const SizedBox(height: 18),

            // ── Service Summary Card ────────────────────────
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 56, height: 56,
                    child: Image.network(
                      s.imageUrl, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey.shade200,
                        child: Icon(Icons.medical_services_outlined, color: Colors.grey.shade400, size: 24),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.title,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                  const SizedBox(height: 3),
                  Text(s.clinic,
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                  const SizedBox(height: 6),
                  Row(children: [
                    _SummaryChip(icon: Icons.calendar_today_outlined, label: widget.selectedDate),
                    const SizedBox(width: 6),
                    _SummaryChip(icon: Icons.access_time_outlined,    label: widget.selectedSlot),
                  ]),
                ])),
                Text(
                  '\$${s.price % 1 == 0 ? s.price.toInt() : s.price}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _kCoral),
                ),
              ]),
            ),

            const SizedBox(height: 20),

            // ── Patient Details ─────────────────────────────
            const Text('Patient Details',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
            const SizedBox(height: 12),

            _BookField(
              controller: _nameCtrl,
              label: 'Full Name *',
              hint: 'John Doe',
              icon: Icons.person_outline,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null,
            ),
            const SizedBox(height: 10),
            _BookField(
              controller: _phoneCtrl,
              label: 'Phone Number *',
              hint: '+1 (555) 000-0000',
              icon: Icons.phone_outlined,
              type: TextInputType.phone,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Phone is required' : null,
            ),
            const SizedBox(height: 10),
            _BookField(
              controller: _emailCtrl,
              label: 'Email Address',
              hint: 'john@gmail.com',
              icon: Icons.email_outlined,
              type: TextInputType.emailAddress,
            ),

            const SizedBox(height: 20),

            // ── Total & Confirm ─────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFEBF0FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(children: [
                const Icon(Icons.receipt_long_outlined, size: 16, color: _kPrimary),
                const SizedBox(width: 8),
                const Text('Total Amount:',
                    style: TextStyle(fontSize: 13, color: Color(0xFF374151), fontWeight: FontWeight.w500)),
                const Spacer(),
                Text(
                  '\$${s.price % 1 == 0 ? s.price.toInt() : s.price}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _kPrimary),
                ),
              ]),
            ),

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity, height: 48,
              child: ElevatedButton(
                onPressed: _submitting ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kPrimary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  disabledBackgroundColor: _kPrimary.withOpacity(0.6),
                ),
                child: _submitting
                    ? const SizedBox(
                  width: 20, height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
                    : const Text('Confirm Appointment',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SummaryChip({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(5),
      border: Border.all(color: const Color(0xFFE2E8F0)),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 10, color: _kPrimary),
      const SizedBox(width: 4),
      Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Color(0xFF374151))),
    ]),
  );
}

class _BookField extends StatelessWidget {
  final TextEditingController controller;
  final String label, hint;
  final IconData icon;
  final TextInputType? type;
  final String? Function(String?)? validator;

  const _BookField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.type,
    this.validator,
  });

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF374151))),
    const SizedBox(height: 5),
    TextFormField(
      controller: controller,
      keyboardType: type,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 12, color: Colors.grey.shade400),
        prefixIcon: Icon(icon, size: 16, color: Colors.grey.shade400),
        contentPadding: const EdgeInsets.symmetric(vertical: 11),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade200)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade200)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _kPrimary, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _kCoral)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: _kCoral, width: 1.5)),
        filled: true, fillColor: _kBg,
      ),
      style: const TextStyle(fontSize: 13),
    ),
  ]);
}

// ══════════════════════════════════════════════════════════════
//  ✅ SUCCESS DIALOG — shown after booking confirmed
// ══════════════════════════════════════════════════════════════
class _BookingSuccessDialog extends StatelessWidget {
  final BookedAppointment appt;
  const _BookingSuccessDialog({required this.appt});

  @override
  Widget build(BuildContext context) => Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [

        // Green checkmark
        Container(
          width: 64, height: 64,
          decoration: const BoxDecoration(color: Color(0xFFDCFCE7), shape: BoxShape.circle),
          child: const Icon(Icons.check_circle_outline_rounded, color: _kGreen, size: 36),
        ),
        const SizedBox(height: 14),

        const Text('Appointment Booked!',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF111827))),
        const SizedBox(height: 6),
        Text('Your appointment has been confirmed successfully.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500, height: 1.5)),

        const SizedBox(height: 18),

        // Details card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7FA),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(children: [
            _SuccessRow(Icons.medical_services_outlined, 'Service',  appt.serviceName),
            _SuccessRow(Icons.local_hospital_outlined,   'Clinic',   appt.clinic),
            _SuccessRow(Icons.person_outline,            'Patient',  appt.patientName),
            _SuccessRow(Icons.calendar_today_outlined,   'Date',     appt.date),
            _SuccessRow(Icons.access_time_outlined,      'Time',     appt.timeSlot),
            _SuccessRow(Icons.attach_money,              'Amount',
                '\$${appt.price % 1 == 0 ? appt.price.toInt() : appt.price}', isLast: true),
          ]),
        ),

        const SizedBox(height: 8),

        // Booking ID
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFFEBF0FF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.tag, size: 13, color: _kPrimary),
            const SizedBox(width: 5),
            Text('Booking ID: ${appt.id.split('-').last.substring(0, 8)}',
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _kPrimary)),
          ]),
        ),

        const SizedBox(height: 20),

        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.grey.shade600,
                side: BorderSide(color: Colors.grey.shade200),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('Close', style: TextStyle(fontSize: 13)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.of(context).pushNamed(AppRoutes.appointments);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _kPrimary, foregroundColor: Colors.white, elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('View All', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
      ]),
    ),
  );
}

class _SuccessRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final bool isLast;
  const _SuccessRow(this.icon, this.label, this.value, {this.isLast = false});
  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: isLast ? 0 : 8),
    child: Row(children: [
      Icon(icon, size: 13, color: Colors.grey.shade400),
      const SizedBox(width: 7),
      Text('$label:  ', style: TextStyle(fontSize: 11, color: Colors.grey.shade500, fontWeight: FontWeight.w500)),
      Expanded(child: Text(value,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
          overflow: TextOverflow.ellipsis)),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  LEFT NAV DRAWER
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
  const AppSideDrawer({super.key, this.activeItem = 'Services', this.onClose});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240, color: _kDrawerBg,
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
            const Text('MediCare',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.3)),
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
            ..._mainNavItems.map((i) => _DrawerNavItem(item: i, isActive: i.label == activeItem, onClose: onClose)),
            const SizedBox(height: 8),
            _DrawerSection(label: 'CLINIC CENTERS'),
            ..._clinicNavItems.map((i) => _DrawerNavItem(item: i, isActive: i.label == activeItem, onClose: onClose)),
            const SizedBox(height: 8),
            _DrawerSection(label: 'USERS'),
            ..._userNavItems.map((i) => _DrawerNavItem(item: i, isActive: i.label == activeItem, onClose: onClose)),
            const SizedBox(height: 16),
          ]),
        )),
        Container(
          margin: const EdgeInsets.all(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              onClose?.call();
              Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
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
                Text('Logout', style: TextStyle(color: Color(0xFFEF5350), fontSize: 13, fontWeight: FontWeight.w600)),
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
    child: Text(label, style: const TextStyle(
        color: _kDrawerSection, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.2)),
  );
}

class _DrawerNavItem extends StatefulWidget {
  final _DrawerItem item;
  final bool isActive;
  final VoidCallback? onClose;
  const _DrawerNavItem({required this.item, required this.isActive, this.onClose});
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
            color: active ? _kDrawerActiveBg : _hovered ? const Color(0xFF162236) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: active ? const Border(left: BorderSide(color: _kDrawerActiveText, width: 3)) : null,
          ),
          child: Row(children: [
            Icon(widget.item.icon, size: 18, color: active ? _kDrawerActiveText : _kDrawerText),
            const SizedBox(width: 12),
            Expanded(child: Text(widget.item.label,
                style: TextStyle(
                    color: active ? Colors.white : _kDrawerText, fontSize: 13,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w400),
                overflow: TextOverflow.ellipsis)),
          ]),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  RIGHT DETAIL PANEL
// ══════════════════════════════════════════════════════════════
class ServiceDetailPanel extends StatefulWidget {
  final ServiceModel? service;
  final double panelWidth;
  final VoidCallback onClose;
  final void Function(ServiceModel, String, String) onBook;

  const ServiceDetailPanel({
    super.key,
    required this.service,
    required this.panelWidth,
    required this.onClose,
    required this.onBook,
  });

  @override
  State<ServiceDetailPanel> createState() => _ServiceDetailPanelState();
}

class _ServiceDetailPanelState extends State<ServiceDetailPanel> {
  final ScrollController _scrollCtrl = ScrollController();

  int _selectedDay  = 0;
  int _selectedSlot = 0;

  final _days  = ['Mon\n03', 'Tue\n04', 'Wed\n05', 'Thu\n06', 'Fri\n07'];
  final _slots = ['9:00 AM', '10:30 AM', '12:00 PM', '2:30 PM', '4:00 PM', '5:30 PM'];

  String get _dateLabel {
    final parts = _days[_selectedDay].split('\n');
    return '${parts[0]}, Mar ${parts[1]}';
  }
  String get _slotLabel => _slots[_selectedSlot];

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    if (s == null) return const SizedBox.shrink();

    return Container(
      width: widget.panelWidth,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Color(0x22000000), blurRadius: 32, offset: Offset(-8, 0))],
      ),
      child: Column(children: [

        // Panel Header
        Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
          ),
          child: Row(children: [
            Container(
              width: 34, height: 34,
              decoration: BoxDecoration(color: const Color(0xFFEBF0FF), borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.medical_services_outlined, color: _kPrimary, size: 18),
            ),
            const SizedBox(width: 10),
            const Expanded(child: Text('Service Details',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF111827)))),
            GestureDetector(
              onTap: widget.onClose,
              child: Container(
                width: 30, height: 30,
                decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                child: Icon(Icons.close, size: 16, color: Colors.grey.shade500),
              ),
            ),
          ]),
        ),

        // Scrollable Body
        Expanded(
          child: Scrollbar(
            controller: _scrollCtrl,
            thumbVisibility: true,
            trackVisibility: true,
            thickness: 4,
            radius: const Radius.circular(4),
            child: SingleChildScrollView(
              controller: _scrollCtrl,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Stack(children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.network(
                      s.imageUrl, fit: BoxFit.cover,
                      loadingBuilder: (_, child, progress) {
                        if (progress == null) return child;
                        return Container(color: Colors.grey.shade100,
                          child: Center(child: CircularProgressIndicator(
                            strokeWidth: 2, color: _kPrimary.withOpacity(0.4),
                            value: progress.expectedTotalBytes != null
                                ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                                : null,
                          )),
                        );
                      },
                      errorBuilder: (_, __, ___) => Container(color: Colors.grey.shade100,
                          child: Icon(Icons.medical_services_outlined, size: 48, color: Colors.grey.shade300)),
                    ),
                  ),
                  Positioned(top: 10, left: 10, child: Row(children: [
                    if (s.hasVideo) ...[
                      _PanelBadge(label: 'Video', icon: Icons.videocam,
                          bg: const Color(0xFF22C55E), text: Colors.white),
                      const SizedBox(width: 6),
                    ],
                    _PanelBadge(label: s.category, bg: const Color(0xFFFFF0EF), text: _kCoral),
                  ])),
                  if (s.isFeatured)
                    Positioned(top: 10, right: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: _kPrimary, borderRadius: BorderRadius.circular(6)),
                          child: const Text('Featured',
                              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                        )),
                ]),

                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Expanded(child: Text(s.title,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF111827)))),
                      const SizedBox(width: 8),
                      Text('\$${s.price % 1 == 0 ? s.price.toInt() : s.price}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: _kCoral)),
                    ]),
                    const SizedBox(height: 10),
                    Row(children: [
                      ...List.generate(5, (i) {
                        final filled = i < s.rating.floor();
                        final half   = !filled && i < s.rating;
                        return Icon(
                          half ? Icons.star_half : filled ? Icons.star : Icons.star_border,
                          size: 15, color: const Color(0xFFFBBF24),
                        );
                      }),
                      const SizedBox(width: 6),
                      Text('${s.rating}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF374151))),
                      const SizedBox(width: 4),
                      Text('(${s.reviewCount} reviews)', style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                    ]),
                    const SizedBox(height: 14),
                    Wrap(spacing: 8, runSpacing: 8, children: [
                      _InfoChip(
                        icon: Icons.access_time_outlined,
                        label: s.durationMinutes >= 60
                            ? '${s.durationMinutes ~/ 60}h${s.durationMinutes % 60 > 0 ? ' ${s.durationMinutes % 60}m' : ''}'
                            : '${s.durationMinutes}m',
                        sub: 'Duration',
                      ),
                      _InfoChip(icon: Icons.local_hospital_outlined, label: s.clinic,    sub: 'Clinic'),
                      _InfoChip(icon: Icons.category_outlined,        label: s.category, sub: 'Category'),
                    ]),
                    const SizedBox(height: 18),
                    Divider(color: Colors.grey.shade100, height: 1),
                    const SizedBox(height: 18),
                    const Text('About this Service',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                    const SizedBox(height: 8),
                    Text(s.description,
                        style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600, height: 1.6)),
                    if (s.includes.isNotEmpty) ...[
                      const SizedBox(height: 18),
                      Divider(color: Colors.grey.shade100, height: 1),
                      const SizedBox(height: 18),
                      const Text("What's Included",
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                      const SizedBox(height: 10),
                      ...s.includes.map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(children: [
                          Container(
                            width: 18, height: 18,
                            decoration: const BoxDecoration(color: Color(0xFFDCFCE7), shape: BoxShape.circle),
                            child: const Icon(Icons.check, size: 11, color: Color(0xFF16A34A)),
                          ),
                          const SizedBox(width: 10),
                          Text(item, style: const TextStyle(fontSize: 12.5, color: Color(0xFF374151),
                              fontWeight: FontWeight.w500)),
                        ]),
                      )),
                    ],
                    const SizedBox(height: 20),
                    Divider(color: Colors.grey.shade100, height: 1),
                    const SizedBox(height: 16),
                    const Text('Choose Date & Time',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF111827))),
                    const SizedBox(height: 10),

                    // ── Inline Date & Slot Selector ─────────
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      SizedBox(
                        height: 54,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _days.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (_, i) {
                            final selected = i == _selectedDay;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedDay = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: 48,
                                decoration: BoxDecoration(
                                  color: selected ? _kPrimary : const Color(0xFFF5F7FA),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: selected ? _kPrimary : Colors.grey.shade200),
                                ),
                                child: Center(child: Text(_days[i],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700,
                                        color: selected ? Colors.white : const Color(0xFF374151)))),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(spacing: 8, runSpacing: 8, children: List.generate(_slots.length, (i) {
                        final selected = i == _selectedSlot;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedSlot = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: selected ? const Color(0xFFEBF0FF) : const Color(0xFFF5F7FA),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: selected ? _kPrimary.withOpacity(0.4) : Colors.grey.shade200),
                            ),
                            child: Text(_slots[i], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
                                color: selected ? _kPrimary : const Color(0xFF374151))),
                          ),
                        );
                      })),
                    ]),
                    const SizedBox(height: 20),
                  ]),
                ),
              ]),
            ),
          ),
        ),

        // Footer CTA
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Colors.grey.shade100)),
          ),
          child: Column(children: [
            SizedBox(
              width: double.infinity, height: 44,
              child: ElevatedButton(
                onPressed: () => widget.onBook(s, _dateLabel, _slotLabel),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _kPrimary, foregroundColor: Colors.white, elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Book Appointment',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity, height: 40,
              child: OutlinedButton(
                onPressed: widget.onClose,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.grey.shade600,
                  side: BorderSide(color: Colors.grey.shade200),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Close', style: TextStyle(fontSize: 13)),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label, sub;
  const _InfoChip({required this.icon, required this.label, required this.sub});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(
      color: const Color(0xFFF5F7FA), borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 14, color: _kPrimary),
      const SizedBox(width: 6),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(sub, style: TextStyle(fontSize: 9, color: Colors.grey.shade400, fontWeight: FontWeight.w500)),
        Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF374151), fontWeight: FontWeight.w700),
            overflow: TextOverflow.ellipsis),
      ]),
    ]),
  );
}

class _PanelBadge extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color bg, text;
  const _PanelBadge({required this.label, this.icon, required this.bg, required this.text});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 4, offset: const Offset(0, 1))]),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      if (icon != null) ...[Icon(icon, color: text, size: 11), const SizedBox(width: 4)],
      Text(label, style: TextStyle(color: text, fontSize: 10, fontWeight: FontWeight.w700),
          overflow: TextOverflow.ellipsis),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  MAIN PAGE
// ══════════════════════════════════════════════════════════════
class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});
  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> with TickerProviderStateMixin {

  static const double _leftDrawerWidth = 240.0;
  static const double _edgeHitWidth    = 24.0;
  static const double _rightPanelWidth = 340.0;

  late AnimationController _leftCtrl;
  late Animation<double>   _leftAnim;
  late AnimationController _rightCtrl;
  late Animation<double>   _rightAnim;

  bool   _leftDragging = false;
  double _dragStartX   = 0;
  double _dragStartY   = 0;
  bool   _dragDecided  = false;

  ServiceModel? _selectedService;

  String _clinic   = 'All Clinic';
  String _price    = 'All Price';
  String _category = 'All Category';
  String _search   = '';
  int    _page     = 1;
  final int _perPage = 8;

  // Local list for the badge counter in the top nav
  final List<BookedAppointment> _bookedAppointments = [];

  @override
  void initState() {
    super.initState();
    _leftCtrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 260));
    _leftAnim  = CurvedAnimation(parent: _leftCtrl,  curve: Curves.easeInOutCubic);
    _rightCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _rightAnim = CurvedAnimation(parent: _rightCtrl, curve: Curves.easeInOutCubic);
  }

  @override
  void dispose() {
    _leftCtrl.dispose();
    _rightCtrl.dispose();
    super.dispose();
  }

  void _openLeft()   => _leftCtrl.fling(velocity:  1.0);
  void _closeLeft()  => _leftCtrl.fling(velocity: -1.0);
  void _toggleLeft() => _leftCtrl.value > 0.5 ? _closeLeft() : _openLeft();

  void _openRightPanel(ServiceModel service) {
    setState(() => _selectedService = service);
    _rightCtrl.fling(velocity: 1.0);
  }
  void _closeRightPanel() => _rightCtrl.fling(velocity: -1.0);

  // ✅ Called when "Book Appointment" is tapped in the detail panel
  void _handleBook(ServiceModel service, String date, String slot) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _BookAppointmentSheet(
        service: service,
        selectedDate: date,
        selectedSlot: slot,
        onBooked: (appt) {
          // ✅ 1. Update local badge counter
          setState(() => _bookedAppointments.insert(0, appt));

          // ✅ 2. KEY FIX: Insert into the SHARED GLOBAL LIST so
          //    AppointmentListPage sees it immediately on navigation.
          _syncToSharedList(appt);

          // ✅ 3. Close the detail panel
          _closeRightPanel();

          // ✅ 4. Show success dialog
          showDialog(
            context: context,
            builder: (_) => _BookingSuccessDialog(appt: appt),
          );
        },
      ),
    );
  }

  void _onPointerDown(PointerDownEvent e) {
    _dragStartX   = e.position.dx;
    _dragStartY   = e.position.dy;
    _leftDragging = false;
    _dragDecided  = false;
  }

  void _onPointerMove(PointerMoveEvent e) {
    final dx = e.position.dx - _dragStartX;
    final dy = e.position.dy - _dragStartY;
    if (!_dragDecided) {
      if (dx.abs() < 6 && dy.abs() < 6) return;
      _dragDecided  = true;
      _leftDragging = dx.abs() > dy.abs() &&
          (_dragStartX < _edgeHitWidth || _leftCtrl.value > 0.1);
    }
    if (!_leftDragging) return;
    _leftCtrl.value = (_leftCtrl.value + e.delta.dx / _leftDrawerWidth).clamp(0.0, 1.0);
  }

  void _onPointerUp(PointerUpEvent e) {
    if (!_leftDragging) return;
    _leftDragging = false;
    _dragDecided  = false;
    final totalDx = e.position.dx - _dragStartX;
    if      (totalDx >  40)             _openLeft();
    else if (totalDx < -40)             _closeLeft();
    else if (_leftCtrl.value > 0.5)     _openLeft();
    else                                _closeLeft();
  }

  void _onPointerCancel(PointerCancelEvent e) {
    _leftDragging = false;
    _dragDecided  = false;
    if (_leftCtrl.value > 0.5) _openLeft(); else _closeLeft();
  }

  List<ServiceModel> get _filtered {
    return _kServices.where((s) {
      final matchClinic   = _clinic   == 'All Clinic'    || s.clinic    == _clinic;
      final matchCategory = _category == 'All Category'  || s.category  == _category;
      final matchSearch   = _search.isEmpty ||
          s.title.toLowerCase().contains(_search.toLowerCase()) ||
          s.category.toLowerCase().contains(_search.toLowerCase());
      bool matchPrice = true;
      if      (_price == 'Under \$500')       matchPrice = s.price < 500;
      else if (_price == '\$500 – \$1,000')   matchPrice = s.price >= 500  && s.price <= 1000;
      else if (_price == '\$1,000 – \$5,000') matchPrice = s.price > 1000  && s.price <= 5000;
      else if (_price == 'Above \$5,000')     matchPrice = s.price > 5000;
      return matchClinic && matchCategory && matchPrice && matchSearch;
    }).toList();
  }

  List<ServiceModel> get _paginated {
    final list = _filtered;
    if (list.isEmpty) return [];
    final start = (_page - 1) * _perPage;
    if (start >= list.length) return [];
    return list.sublist(start, (start + _perPage).clamp(0, list.length));
  }

  int  get _totalPages => (_filtered.length / _perPage).ceil().clamp(1, 999);
  void _resetPage()    => setState(() => _page = 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,
      body: SafeArea(
        child: Stack(children: [

          // Main content
          AnimatedBuilder(
            animation: _rightAnim,
            builder: (_, child) => Transform.translate(
              offset: Offset(-_rightPanelWidth * _rightAnim.value * 0.15, 0),
              child: child,
            ),
            child: Column(children: [
              _TopNav(onMenuTap: _toggleLeft, bookedCount: _bookedAppointments.length),
              _Breadcrumb(active: 'Services'),
              Expanded(child: Listener(
                onPointerDown:   _onPointerDown,
                onPointerMove:   _onPointerMove,
                onPointerUp:     _onPointerUp,
                onPointerCancel: _onPointerCancel,
                child: LayoutBuilder(builder: (ctx, constraints) {
                  final isDesktop = constraints.maxWidth > 900;
                  final isTablet  = constraints.maxWidth > 600;
                  final cols = isDesktop ? 4 : isTablet ? 2 : 1;
                  final hPad = isDesktop ? 48.0 : 16.0;

                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 28),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      _FilterRow(
                        isDesktop: isDesktop,
                        clinic: _clinic, price: _price, category: _category,
                        onClinic: (v) { setState(() => _clinic   = v!); _resetPage(); },
                        onPrice:  (v) { setState(() => _price    = v!); _resetPage(); },
                        onCat:    (v) { setState(() => _category = v!); _resetPage(); },
                        onSearch: (v) { setState(() => _search   = v);  _resetPage(); },
                      ),
                      const SizedBox(height: 28),
                      _paginated.isEmpty
                          ? _EmptyState()
                          : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 20, mainAxisSpacing: 20,
                          childAspectRatio: isDesktop ? 0.72 : isTablet ? 0.75 : 0.80,
                        ),
                        itemCount: _paginated.length,
                        itemBuilder: (_, i) => ServiceCard(
                          service: _paginated[i],
                          onTap:   () => _openRightPanel(_paginated[i]),
                        ),
                      ),
                      const SizedBox(height: 28),
                      _FooterRow(
                        total: _filtered.length, page: _page,
                        perPage: _perPage, totalPages: _totalPages,
                        isDesktop: isDesktop,
                        onPageChanged: (p) => setState(() => _page = p),
                      ),
                      const SizedBox(height: 32),
                    ]),
                  );
                }),
              )),
            ]),
          ),

          // Right panel scrim + slide-in
          AnimatedBuilder(
            animation: _rightAnim,
            builder: (_, __) {
              final p = _rightAnim.value;
              if (p == 0.0) return const SizedBox.shrink();
              return Stack(children: [
                GestureDetector(
                  onTap: _closeRightPanel,
                  child: Container(color: Colors.black.withOpacity(0.40 * p)),
                ),
                Positioned(
                  top: 0, bottom: 0, right: 0, width: _rightPanelWidth,
                  child: Transform.translate(
                    offset: Offset(_rightPanelWidth * (1.0 - p), 0),
                    child: ServiceDetailPanel(
                      service: _selectedService,
                      panelWidth: _rightPanelWidth,
                      onClose: _closeRightPanel,
                      onBook: _handleBook,
                    ),
                  ),
                ),
              ]);
            },
          ),

          // Left drawer scrim + panel
          AnimatedBuilder(
            animation: _leftAnim,
            builder: (_, __) {
              final p = _leftAnim.value;
              if (p == 0.0) return const SizedBox.shrink();
              return Stack(children: [
                GestureDetector(
                  onTap: _closeLeft,
                  child: Container(color: Colors.black.withOpacity(0.52 * p)),
                ),
                Positioned(
                  top: 0, bottom: 0, left: 0, width: _leftDrawerWidth,
                  child: Transform.translate(
                    offset: Offset(_leftDrawerWidth * (p - 1.0), 0),
                    child: AppSideDrawer(activeItem: 'Services', onClose: _closeLeft),
                  ),
                ),
              ]);
            },
          ),

          // Left edge hit zone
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
  final int bookedCount;
  const _TopNav({this.onMenuTap, this.bookedCount = 0});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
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
          width: 28, height: 28,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
            borderRadius: BorderRadius.circular(7),
          ),
          child: const Icon(Icons.local_hospital, color: Colors.white, size: 16),
        ),
        const SizedBox(width: 7),
        const Text('MediCare',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: _kPrimary)),
        if (isWide) ...[
          const SizedBox(width: 40),
          ..._navItems.map((item) => _NavLink(label: item, active: item == 'Services')),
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
          if (bookedCount > 0)
            Stack(children: [
              Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBF0FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.event_available_outlined, size: 14, color: _kPrimary),
                  const SizedBox(width: 5),
                  Text('$bookedCount Booked',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _kPrimary)),
                ]),
              ),
            ]),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: _kCoral, foregroundColor: Colors.white, elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Login', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          ),
        ] else ...[
          const Spacer(),
          if (bookedCount > 0)
            Container(
              margin: const EdgeInsets.only(right: 4),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xFFEBF0FF), borderRadius: BorderRadius.circular(6)),
              child: Text('$bookedCount', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _kPrimary)),
            ),
          Icon(Icons.notifications_none_rounded, color: Colors.grey.shade500, size: 22),
          const SizedBox(width: 8),
          CircleAvatar(radius: 16, backgroundColor: const Color(0xFFDEEAFF),
              child: const Icon(Icons.person_outline, color: _kPrimary, size: 18)),
        ],
      ]),
    );
  }
}

const _navItems = ['Home', 'Category', 'Services', 'Clinics', 'Doctors'];

class _NavLink extends StatelessWidget {
  final String label;
  final bool active;
  const _NavLink({required this.label, required this.active});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(label, style: TextStyle(fontSize: 13,
          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          color: active ? _kPrimary : const Color(0xFF4A5568))),
      const SizedBox(height: 2),
      if (active) Container(height: 2, width: 24,
          decoration: BoxDecoration(color: _kPrimary, borderRadius: BorderRadius.circular(2))),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  BREADCRUMB
// ══════════════════════════════════════════════════════════════
class _Breadcrumb extends StatelessWidget {
  final String active;
  const _Breadcrumb({required this.active});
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
        Text(active, style: const TextStyle(fontSize: 13, color: _kPrimary, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  FILTER ROW
// ══════════════════════════════════════════════════════════════
class _FilterRow extends StatelessWidget {
  final bool isDesktop;
  final String clinic, price, category;
  final ValueChanged<String?> onClinic, onPrice, onCat;
  final ValueChanged<String> onSearch;

  const _FilterRow({
    required this.isDesktop,
    required this.clinic, required this.price, required this.category,
    required this.onClinic, required this.onPrice, required this.onCat,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    final dropdowns = Row(children: [
      Expanded(child: _Dropdown(value: clinic,   items: _clinics,     onChanged: onClinic)),
      const SizedBox(width: 12),
      Expanded(child: _Dropdown(value: price,    items: _priceRanges, onChanged: onPrice)),
      const SizedBox(width: 12),
      Expanded(child: _Dropdown(value: category, items: _categories,  onChanged: onCat)),
    ]);

    final searchBox = SizedBox(height: 44,
      child: TextField(
        onChanged: onSearch,
        decoration: InputDecoration(
          hintText: 'Search services...', hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 12),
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

    if (isDesktop) {
      return Row(children: [
        Text('Filter By:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
        const SizedBox(width: 16),
        Expanded(child: dropdowns),
        const SizedBox(width: 16),
        SizedBox(width: 240, child: searchBox),
      ]);
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Filter By:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
      const SizedBox(height: 10),
      dropdowns,
      const SizedBox(height: 10),
      searchBox,
    ]);
  }
}

class _Dropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  const _Dropdown({required this.value, required this.items, required this.onChanged});
  @override
  Widget build(BuildContext context) => Container(
    height: 44, padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white, borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey.shade200),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 4, offset: const Offset(0, 2))],
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: value, isExpanded: true,
        icon: Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey.shade500),
        style: const TextStyle(fontSize: 12, color: Color(0xFF4A5568)),
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, overflow: TextOverflow.ellipsis))).toList(),
        onChanged: onChanged,
      ),
    ),
  );
}

// ══════════════════════════════════════════════════════════════
//  SERVICE CARD
// ══════════════════════════════════════════════════════════════
class ServiceCard extends StatefulWidget {
  final ServiceModel service;
  final VoidCallback? onTap;
  const ServiceCard({super.key, required this.service, this.onTap});
  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final s = widget.service;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: _hovered ? (Matrix4.identity()..translate(0.0, -5.0)) : Matrix4.identity(),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(
              color: _hovered ? const Color(0xFF1565C0).withOpacity(0.14) : Colors.black.withOpacity(0.07),
              blurRadius: _hovered ? 24 : 10,
              offset: const Offset(0, 4),
              spreadRadius: _hovered ? 2 : 0,
            )],
            border: Border.all(
              color: _hovered ? _kPrimary.withOpacity(0.18) : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 5, child: Stack(children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                child: SizedBox(width: double.infinity, height: double.infinity,
                  child: Image.network(s.imageUrl, fit: BoxFit.cover,
                    loadingBuilder: (_, child, progress) {
                      if (progress == null) return child;
                      return Container(color: Colors.grey.shade100,
                          child: Center(child: CircularProgressIndicator(strokeWidth: 2,
                              color: Colors.blue.shade200,
                              value: progress.expectedTotalBytes != null
                                  ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                                  : null)));
                    },
                    errorBuilder: (_, __, ___) => Container(color: Colors.grey.shade100,
                        child: Icon(Icons.medical_services_outlined, size: 48, color: Colors.grey.shade300)),
                  ),
                ),
              ),
              Positioned(top: 10, left: 10, child: Row(children: [
                if (s.hasVideo) ...[
                  _Badge(label: 'Video', icon: Icons.videocam,
                      bg: const Color(0xFF22C55E), text: Colors.white),
                  const SizedBox(width: 6),
                ],
                _Badge(label: s.category, bg: const Color(0xFFFFF0EF), text: _kCoral),
              ])),
              if (s.isFeatured)
                Positioned(top: 10, right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: const Color(0xFF1565C0), borderRadius: BorderRadius.circular(6)),
                      child: const Text('Featured',
                          style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                    )),
            ])),
            Expanded(flex: 4, child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(s.title,
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF111827)),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 6),
                      Text('\$${s.price % 1 == 0 ? s.price.toInt() : s.price}',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _kCoral)),
                      const SizedBox(height: 6),
                      Row(children: [
                        Icon(Icons.access_time_outlined, size: 13, color: Colors.grey.shade500),
                        const SizedBox(width: 5),
                        Text('Duration:  ', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
                        Text(
                          s.durationMinutes >= 60
                              ? '${s.durationMinutes ~/ 60}h${s.durationMinutes % 60 > 0 ? ' ${s.durationMinutes % 60}m' : ''}'
                              : '${s.durationMinutes}m',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF374151)),
                        ),
                      ]),
                    ]),
                    SizedBox(
                      width: double.infinity, height: 36,
                      child: ElevatedButton(
                        onPressed: widget.onTap,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _hovered ? _kPrimary : const Color(0xFFDEEAFF),
                          foregroundColor: _hovered ? Colors.white : _kPrimary,
                          elevation: 0, padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('View Details', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ]),
            )),
          ]),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color bg, text;
  const _Badge({required this.label, this.icon, required this.bg, required this.text});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 4, offset: const Offset(0, 1))]),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      if (icon != null) ...[Icon(icon, color: text, size: 11), const SizedBox(width: 4)],
      Text(label, style: TextStyle(color: text, fontSize: 10, fontWeight: FontWeight.w700),
          overflow: TextOverflow.ellipsis),
    ]),
  );
}

// ══════════════════════════════════════════════════════════════
//  EMPTY STATE
// ══════════════════════════════════════════════════════════════
class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 240,
    child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.medical_services_outlined, size: 52, color: Colors.grey.shade300),
      const SizedBox(height: 12),
      Text('No services found', style: TextStyle(fontSize: 15, color: Colors.grey.shade400, fontWeight: FontWeight.w500)),
      const SizedBox(height: 4),
      Text('Try adjusting your filters', style: TextStyle(fontSize: 12, color: Colors.grey.shade300)),
    ])),
  );
}

// ══════════════════════════════════════════════════════════════
//  FOOTER  (pagination)
// ══════════════════════════════════════════════════════════════
class _FooterRow extends StatelessWidget {
  final int total, page, perPage, totalPages;
  final bool isDesktop;
  final ValueChanged<int> onPageChanged;

  const _FooterRow({
    required this.total, required this.page, required this.perPage,
    required this.totalPages, required this.isDesktop,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final start = total == 0 ? 0 : (page - 1) * perPage + 1;
    final end   = (page * perPage).clamp(0, total);

    final info = Text('Showing $start to $end of $total entries',
        style: TextStyle(fontSize: 12, color: Colors.grey.shade500));

    final pagination = Row(mainAxisSize: MainAxisSize.min, children: [
      _PgBtn(child: const Icon(Icons.chevron_left, size: 16),
          onTap: page > 1 ? () => onPageChanged(page - 1) : null),
      const SizedBox(width: 4),
      ..._pageNums(page, totalPages).map((p) {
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
      _PgBtn(child: const Icon(Icons.chevron_right, size: 16),
          onTap: page < totalPages ? () => onPageChanged(page + 1) : null),
    ]);

    if (isDesktop) return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [info, pagination]);
    return Column(crossAxisAlignment: CrossAxisAlignment.center, children: [info, const SizedBox(height: 12), pagination]);
  }

  List<int> _pageNums(int cur, int tot) {
    if (tot <= 5) return List.generate(tot, (i) => i + 1);
    if (cur <= 3) return [1, 2, 3, 4, -1, tot];
    if (cur >= tot - 2) return [1, -1, tot - 3, tot - 2, tot - 1, tot];
    return [1, -1, cur - 1, cur, cur + 1, -1, tot];
  }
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
                size: 15),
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