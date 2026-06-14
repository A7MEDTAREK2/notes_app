import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black, size: 18),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // === الـ Header والـ Title ===
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "settings_title".tr(),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                ),
                const SizedBox(width: 16),
                const SizedBox(height: 24),

                // === كارد الملف الشخصي (Profile Card) ===
                InkWell(
                  onTap: () {
                    // هنا لما يضغط عشان يغير الاسم
                  },
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFFFFF1DC)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: Colors.grey),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "profile_now".tr(),
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF2D2D2D)),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "profile_obsessed".tr(),
                              style: const TextStyle(fontSize: 13, color: Colors.grey),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              "hello@notesapp.com",
                              style: TextStyle(fontSize: 12, color: Colors.black26),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // === مجموعة إعدادات: عـام ===
                _buildSectionTitle("section_general".tr()),
                Container(
                  decoration: _buildGroupDecoration(),
                  child: Column(
                    children: [
                      _buildSettingItem(
                        title: "setting_theme".tr(),
                        trailingText: "theme_light".tr(),
                        icon: Icons.wb_sunny_outlined,
                        onTap: () {},
                      ),
                      _buildDivider(),

                      // 🟢 تشغيل زرار اللغة بالكامل 🟢
                      _buildSettingItem(
                        title: "setting_lang".tr(),
                        trailingText: "lang_name".tr(),
                        icon: Icons.language_rounded,
                        onTap: () {
                          // الأكشن اللي بيشيك على اللغة الحالية ويقلبها فوراً
                          if (context.locale.languageCode == 'ar') {
                            context.setLocale(const Locale('en'));
                          } else {
                            context.setLocale(const Locale('ar'));
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // الإصدار
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Center(
                    child: Text(
                      "app_version".tr(),
                      style: const TextStyle(color: Colors.black26, fontSize: 13),
                    ),
                  ),
                ),

                // === زرار تسجيل الخروج ===
                InkWell(
                  onTap: () {
                    // أكشن تسجيل الخروج
                  },
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: double.infinity,
                    height: 54,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFFFFEAD2), width: 1.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "logout_btn".tr(),
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ميثود مساعدة لبناء عنوان السكشن
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(right: 4.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF2D2D2D),
        ),
      ),
    );
  }

  // ميثود مساعدة لعمل الـ Decoration الموحد لكل مجموعة
  BoxDecoration _buildGroupDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFFFF1DC).withOpacity(0.7)),
    );
  }

  // ميثود مساعدة لبناء السطر الواحد جوه الإعدادات
  Widget _buildSettingItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    String? trailingText,
    Color? trailingColor,
    Color iconColor = const Color(0xFF2D2D2D),
    bool isLast = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(isLast ? 20 : 0),
        topRight: Radius.circular(isLast ? 20 : 0),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            const Icon(Icons.arrow_back_ios_new_rounded, size: 14, color: Colors.black26),
            if (trailingText != null) ...[
              const SizedBox(width: 8),
              Text(
                trailingText,
                style: TextStyle(
                  fontSize: 13,
                  color: trailingColor ?? Colors.black38,
                ),
              ),
            ],
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2D2D2D),
              ),
            ),
            const SizedBox(width: 12),
            Icon(icon, color: iconColor, size: 22),
          ],
        ),
      ),
    );
  }

  // خط فاصل رفيع بين الإعدادات
  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: const Color(0xFFFFF1DC).withOpacity(0.4),
      indent: 16,
      endIndent: 16,
    );
  }
}