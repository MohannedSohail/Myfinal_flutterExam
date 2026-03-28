import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/localeController.dart';
import '../../controller/themeController.dart';


class SettingsPopup extends StatelessWidget {
  const SettingsPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCtrl  = Get.find<ThemeController>();
    final localeCtrl = Get.find<LocaleController>();

    return Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // ── Header ─────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('settings'.tr,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E))),
                IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close)),
              ],
            ),
            const Divider(height: 24),

            // ── Theme ───────────────────────────────
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Icon(
                    themeCtrl.isDark.value
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    color: const Color(0xFF1A237E),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    themeCtrl.isDark.value
                        ? 'dark_mode'.tr
                        : 'light_mode'.tr,
                    style: const TextStyle(fontSize: 15),
                  ),
                ]),
                Obx(() => Switch(
                  value: themeCtrl.isDark.value,
                  onChanged: (_) => themeCtrl.toggle(),
                ))
                // Switch(
                //   value: themeCtrl.isDark.value,
                //   activeColor: const Color(0xFF1A237E),
                //   onChanged: (_) => themeCtrl.toggle(),
                // ),
              ],
            )),

            const SizedBox(height: 8),
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  const Icon(Icons.language,
                      color: Color(0xFF1A237E)),
                  const SizedBox(width: 10),
                  Text('language'.tr,
                      style: const TextStyle(fontSize: 15)),
                ]),
                Row(children: [
                  _LangBtn(
                    label: 'EN',
                    selected: localeCtrl.currentLang.value == 'en',
                    onTap: () => localeCtrl.change('en'),
                  ),
                  const SizedBox(width: 8),
                  _LangBtn(
                    label: 'AR',
                    selected: localeCtrl.currentLang.value == 'ar',
                    onTap: () => localeCtrl.change('ar'),
                  ),
                ]),
              ],
            )),
          ],
        ),
      ),
    );
  }
}

class _LangBtn extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _LangBtn(
      {required this.label,
        required this.selected,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF1A237E)
              : Colors.grey.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: TextStyle(
                color: selected ? Colors.white : Colors.grey[700],
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}