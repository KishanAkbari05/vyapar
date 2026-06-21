import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vyapar/features/party/presentation/pages/dashboard_page.dart';
import 'package:vyapar/features/business/presentation/pages/business_gateway_page.dart';
import 'package:vyapar/features/party/presentation/controllers/customer_controller.dart';
import 'package:vyapar/features/auth/domain/usecases/auth_usecases.dart';
import 'package:vyapar/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:vyapar/features/business/domain/usecases/business_usecases.dart';
import 'package:vyapar/features/business/data/repositories/business_repository_impl.dart';
import 'package:vyapar/core/usecase/usecase.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Vyapar App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff1E40AF)),
        useMaterial3: true,
      ),
      home: const InitialRouterScreen(),
    );
  }
}

class InitialRouterScreen extends StatelessWidget {
  const InitialRouterScreen({super.key});

  Future<Widget> _determineInitialScreen() async {
    try {
      final authRepo = AuthRepositoryImpl();
      final businessRepo = BusinessRepositoryImpl();
      
      final GetCurrentUserUseCase getCurrentUser = GetCurrentUserUseCase(authRepo);
      final GetUserBusinessesUseCase getUserBusinesses = GetUserBusinessesUseCase(businessRepo);
      
      final user = await getCurrentUser(NoParams());
      if (user != null) {
        final businesses = await getUserBusinesses(user.userId);
        if (businesses.isNotEmpty) {
          // Find active business or fallback to first
          final activeBiz = businesses.firstWhereOrNull((b) => b.isActive) ?? businesses.first;
          
          // Initialize CustomerController dynamically with active business context
          final customerController = Get.put(CustomerController());
          customerController.businessId.value = activeBiz.businessId;
          customerController.businessName.value = activeBiz.businessName;
          
          return DashboardScreen();
        }
      }
    } catch (e) {
      // Return gateway on failure
    }
    return BusinessGatewayScreen();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _determineInitialScreen(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Color(0xffF8FAFC),
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xff1E40AF),
              ),
            ),
          );
        }
        return snapshot.data ?? BusinessGatewayScreen();
      },
    );
  }
}
