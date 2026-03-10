// ─── Data model ───────────────────────────────────────────────────────────────
class DoctorModel {
  final String name;
  final String specialization;
  final int patientsServed;
  final double rating;
  final bool isOnline;
  final String avatarUrl;

  const DoctorModel({
    required this.name,
    required this.specialization,
    required this.patientsServed,
    this.rating = 0,
    this.isOnline = true,
    required this.avatarUrl,
  });
}

const List<DoctorModel> _kDoctors = [
  DoctorModel(
    name: 'Dr. Ayman Waleed',
    specialization: 'Cardiology & Orthopedic',
    patientsServed: 4,
    avatarUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
  ),
  DoctorModel(
    name: 'Dr. Roro Evana',
    specialization: 'Dentistry',
    patientsServed: 2,
    avatarUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
  ),
  DoctorModel(
    name: 'Dr. Jorge Perez',
    specialization: 'Dentistry',
    patientsServed: 1,
    avatarUrl: 'https://randomuser.me/api/portraits/men/52.jpg',
  ),
  DoctorModel(
    name: 'Dr. Erica Mendiz',
    specialization: 'General Medicine',
    patientsServed: 1,
    avatarUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
  ),
  DoctorModel(
    name: 'Dr. Daniel Williams',
    specialization: 'Ophthalmology',
    patientsServed: 0,
    avatarUrl: 'https://randomuser.me/api/portraits/men/75.jpg',
  ),
];
