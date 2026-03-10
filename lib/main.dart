import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import 'package:hospital_management/core/app_routes.dart';

import 'providers/auth_provider.dart';
import 'models/user_model.dart';
import 'screens/login_screen.dart';
import 'screens/dashboards/admin_dashboard_page.dart';
import 'screens/dashboards/patient_dashboard.dart';
import 'screens/dashboards/doctor_dashboard_page.dart';

// ── Import all drawer-navigable pages ─────────────────────────
// Add / remove imports as pages are created
import 'screens/categories/appointment_list_page.dart';
import 'screens/doctors/doctors_listing_page.dart';
import 'screens/categories/medical_categories_page.dart';
import 'screens/categories/services_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const HospitalApp());
}

class HospitalApp extends StatelessWidget {
  const HospitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: MaterialApp(
        title: 'MediCare HMS',
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(),
        home: const LoginScreen(),

        // ── Named routes used by AppSideDrawer navigation ──
        routes: {
          AppRoutes.login:            (_) => const LoginScreen(),
          AppRoutes.adminDashboard:   (_) => const AdminDashboardPage(),
          AppRoutes.appointments:     (_) => const AppointmentListPage(),
          AppRoutes.doctorDashboard:  (_) => const DoctorDashboardPage(),
          AppRoutes.clinics:          (_) => const DoctorsListingPage(),
          AppRoutes.categories:       (_) => const MedicalCategoriesPage(),
          AppRoutes.services:         (_) => const ServicesPage(),
          AppRoutes.patientDashboard: (_) => const PatientDashboardApp(),
        },
      ),
    );
  }

  ThemeData _buildTheme() {
    const medicalBlue = Color(0xFF3B6FE0);

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: medicalBlue,
        brightness: Brightness.light,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

/// Handles routing based on authentication state
class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        if (auth.status == AuthStatus.initial) {
          return const SplashScreen();
        }

        if (auth.isAuthenticated && auth.currentUser != null) {
          switch (auth.currentUser!.role) {
            case UserRole.patient:
              return const PatientDashboardApp();
            case UserRole.doctor:
              return const DoctorDashboardPage();
            case UserRole.staff:
              return const AdminDashboardPage();
          }
        }

        return const LoginScreen();
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B6FE0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.local_hospital_rounded,
                size: 56,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'MediCare HMS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Hospital Management System',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}