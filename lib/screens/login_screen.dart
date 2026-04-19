import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../config/theme_config.dart';
import '../controllers/auth_controller.dart';
import '../screens/search_screen.dart';
import '../screens/user_creation_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthController authController = Get.put(AuthController());
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF4FBFA),
              Color(0xFFEAF2FF),
              Color(0xFFD9EAFE),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.88),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.white.withOpacity(0.7)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1A0F172A),
                        blurRadius: 40,
                        offset: Offset(0, 20),
                      ),
                    ],
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final bool stacked = constraints.maxWidth < 820;

                      return Flex(
                        direction: stacked ? Axis.vertical : Axis.horizontal,
                        children: [
                          Expanded(
                            flex: stacked ? 0 : 6,
                            child: _buildBrandPanel(context, stacked),
                          ),
                          Container(
                            width: stacked ? double.infinity : 1,
                            height: stacked ? 1 : 560,
                            color: const Color(0xFFE2E8F0),
                          ),
                          Expanded(
                            flex: stacked ? 0 : 5,
                            child: _buildLoginPanel(context),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrandPanel(BuildContext context, bool stacked) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(32, 36, 32, 32),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          bottomLeft: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(
              Icons.local_hospital_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "MyDentLog 2.0",
            style: theme.textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary,
              fontSize: stacked ? 32 : 38,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            "Simple clinic operations for busy dental teams.",
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              _InfoChip(
                icon: Icons.people_alt_outlined,
                label: "Easy for staff",
              ),
              _InfoChip(
                icon: Icons.calendar_month_outlined,
                label: "Faster appointments",
              ),
              _InfoChip(
                icon: Icons.insights_outlined,
                label: "Business visibility",
              ),
            ],
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Why teams like it",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                const _FeatureRow(
                  icon: Icons.check_circle_outline_rounded,
                  text: "Clean patient records and treatment notes",
                ),
                const SizedBox(height: 12),
                const _FeatureRow(
                  icon: Icons.check_circle_outline_rounded,
                  text: "Quick search by name, phone, or OP number",
                ),
                const SizedBox(height: 12),
                const _FeatureRow(
                  icon: Icons.check_circle_outline_rounded,
                  text:
                      "Built to grow into reports, reminders, and multi-clinic use",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginPanel(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 36, 32, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Welcome back",
            style: theme.textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Sign in with your staff email or staff ID to continue.",
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Login details",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  cursorColor: AppColors.primary,
                  decoration: InputDecoration(
                    labelText: "Email or Staff ID",
                    hintText: "Enter your email or staff ID",
                    labelStyle: const TextStyle(color: AppColors.textMuted),
                    hintStyle: const TextStyle(color: AppColors.textMuted),
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    prefixIcon: const Icon(
                      Icons.badge_outlined,
                      color: AppColors.primary,
                    ),
                    suffixIcon: Container(
                      margin: const EdgeInsets.all(8),
                      width: 10,
                      decoration: BoxDecoration(
                        color: AppColors.secondarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.4,
                      ),
                    ),
                  ),
                  onSubmitted: (_) => _login(),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: Obx(() {
                    return authController.isLoading.value
                        ? const Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            ),
                          )
                        : FilledButton.icon(
                            onPressed: _login,
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 14),
                              child: Text("Login"),
                            ),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: AppColors.secondarySoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings_outlined,
                    color: AppColors.secondary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Admin access",
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Only admins can create new user accounts.",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => _showAdminVerificationDialog(context),
                  child: const Text("Signup"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _login() async {
    final String emailOrStaffId = _emailController.text.trim();

    if (emailOrStaffId.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter Email or Staff ID",
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
      return;
    }

    final bool loginSuccess = await authController.login(emailOrStaffId);

    if (loginSuccess) {
      Get.offAll(() => SearchScreen());
    } else {
      Get.snackbar(
        "Login Failed",
        "Invalid credentials. Please try again.",
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
    }
  }

  void _showAdminVerificationDialog(BuildContext context) {
    final TextEditingController adminEmailController = TextEditingController();

    Get.defaultDialog(
      title: "Admin Verification",
      radius: 18,
      titleStyle: const TextStyle(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
      content: Column(
        children: [
          TextField(
            controller: adminEmailController,
            decoration: const InputDecoration(
              labelText: "Enter Admin Email",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          Obx(() {
            return authController.isLoading.value
                ? const CircularProgressIndicator(color: AppColors.primary)
                : FilledButton(
                    onPressed: () async {
                      final bool isAdmin = await authController.verifyAdmin(
                        adminEmailController.text.trim(),
                      );
                      if (isAdmin) {
                        Get.back();
                        Get.to(() => UserManagementScreen());
                      } else {
                        Get.snackbar(
                          "Error",
                          "Access denied! Only admins can sign up new users.",
                          backgroundColor: AppColors.error,
                          colorText: Colors.white,
                        );
                      }
                    },
                    child: const Text("Verify"),
                  );
          }),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _FeatureRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Icon(
            Icons.check_circle_outline_rounded,
            color: AppColors.secondary,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textMuted,
                  height: 1.45,
                ),
          ),
        ),
      ],
    );
  }
}
