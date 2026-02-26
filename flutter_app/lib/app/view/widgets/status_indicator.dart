
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wifi_mouse/app/controllers/touchpad_controller.dart';
import 'package:wifi_mouse/app/routes/app_routes.dart';

class StatusIndicator extends StatelessWidget {
  const StatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TouchpadController>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          return Row(
            children: [
              // Connected pill
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: controller.statusColor.value.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: controller.statusColor.value,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: controller.statusColor.value
                                  .withValues(alpha: 0.6),
                              blurRadius: 8,
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          controller.statusText.value,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Theme toggle
              InkWell(
                onTap: controller.toggleTheme,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    controller.isDarkTheme.value
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Mouse (home) icon
              InkWell(
                onTap: () {
                  if (Get.currentRoute != AppRoutes.TOUCHPAD) {
                    Get.offNamed(AppRoutes.TOUCHPAD);
                  }
                },
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.mouse,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Keyboard icon
              InkWell(
                onTap: () {
                  if (Get.currentRoute != AppRoutes.KEYBOARD) {
                    Get.toNamed(AppRoutes.KEYBOARD);
                  }
                },
                borderRadius: BorderRadius.circular(20),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.keyboard,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
