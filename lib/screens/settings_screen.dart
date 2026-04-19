import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/theme_config.dart';
import '../controllers/settings_controller.dart';
import '../screens/search_screen.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});

  final SettingsController controller = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.white, size: 28),
                  onPressed: () => Get.off(() => SearchScreen()),
                ),
              ),
            ),
          ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: 350,
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.18)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.settings, size: 60, color: Colors.white),
                      SizedBox(height: 10),
                      Text(
                        "Application Settings",
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 20),
                      _buildSettingItem(
                        title: "Google Drive Link",
                        controller: controller.googleDriveController,
                        isEnabled: controller.isEditing,
                        hintText: "Enter Google Drive link",
                      ),
                      SizedBox(height: 10),
                      Obx(() => IconButton(
                            icon: Icon(controller.isEditing.value
                                ? Icons.check
                                : Icons.edit),
                            color: controller.isEditing.value
                                ? AppColors.secondary
                                : Colors.white,
                            onPressed: () => controller.toggleEditMode(),
                          )),
                      SizedBox(height: 10),
                      Obx(() => Visibility(
                            visible: controller.isEditing.value,
                            child: SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: controller.saveSettings,
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  padding: EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                ),
                                child: Text("Save Changes",
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ),
                          )),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required String title,
    required TextEditingController controller,
    required RxBool isEnabled,
    required String hintText,
  }) {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 0),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5),
            TextField(
              controller: controller,
              enabled: isEnabled.value,
              style: Theme.of(Get.context!)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: Colors.white),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: Theme.of(Get.context!)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Colors.white70),
                filled: true,
                fillColor: Colors.white.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ));
  }
}
