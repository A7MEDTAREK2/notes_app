import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/logic/cubit.dart';
import '../../../auth/presentation/screens/login.dart';
import '../../../../core/theme/theming.dart';
import '../../../../core/utils/colors manegments.dart';
import '../../../../core/utils/txt_style.dart';

class Setting extends StatelessWidget {
   Setting({super.key});
  final user = FirebaseAuth.instance.currentUser;
  late final String uName = user?.displayName ?? "User";
  late final String uEmail = user?.email ?? "example@email.com";
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeData>(
      builder: (context, currentTheme) {
        bool isDark = currentTheme.brightness == Brightness.dark;

        Color currentBg = isDark
            ? const Color(0xFF181614)
            : Colorsmanegments.backgroundapp3;
        Color currentCard = isDark ? const Color(0xFF24211E) : Colors.white;
        Color currentBorder = isDark
            ? const Color(0xFF36322E)
            : const Color(0xFFFFF1DC);

        Color subTextColor = isDark ? Colors.white60 : Colors.grey;

        return Scaffold(
          backgroundColor: currentBg,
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
                        Text("settings_title".tr(), style: TxtStyle.settingsTitle(isDark)),
                        const SizedBox(height: 4),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // === كارد الملف الشخصي ===
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: currentCard,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: currentBorder),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 16,
                            color: subTextColor,
                          ),
                          const Spacer(),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text("${context.tr("profile_now")}: $uName", style: TxtStyle.cardTitle(isDark)),
                              const SizedBox(height: 6),

                              Text(uEmail, style: TxtStyle.emailText(isDark)),
                            ],
                          ),
                          const SizedBox(width: 16),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // === مجموعة إعدادات: عـام ===
                    Padding(
                      padding: const EdgeInsets.only(right: 4.0, bottom: 8.0),
                      child: Text("section_general".tr(), style: TxtStyle.sectionTitle(isDark)),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: currentCard,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: currentBorder.withOpacity(0.7)),
                      ),
                      child: Column(
                        children: [
                          _buildSettingItem(
                            title: "setting_theme".tr(),
                            trailingText: isDark ? "theme_dark".tr() : "theme_light".tr(),
                            icon: isDark ? Icons.nightlight_round : Icons.wb_sunny_outlined,
                            iconColor: isDark ? Colors.amber : const Color(0xFF2D2D2D),
                            textStyle: TxtStyle.settingItem(isDark),
                            subColor: subTextColor,
                            onTap: () {
                              context.read<ThemeCubit>().toggleTheme();
                            },
                          ),
                          Divider(
                            height: 1,
                            thickness: 1,
                            color: currentBorder.withOpacity(0.4),
                            indent: 16,
                            endIndent: 16,
                          ),
                          _buildSettingItem(
                            title: "setting_lang".tr(),
                            trailingText: "lang_name".tr(),
                            icon: Icons.language_rounded,
                            iconColor: isDark ? Colors.white : const Color(0xFF2D2D2D),
                            textStyle: TxtStyle.settingItem(isDark),
                            subColor: subTextColor,
                            onTap: () {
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
                    Column(
                      children: [
                        Center(
                          child: Text(
                            "app_version".tr(),
                            style: TxtStyle.versionText(isDark),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Center(
                          child: Text(
                            "Developed by Mr.Ahmed Tarek",
                            style: TxtStyle.versionText(isDark).copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                              color: subTextColor.withOpacity(0.5), // لون هادي جداً عشان ميخطفش العين
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // === زرار تسجيل الخروج ===
                    InkWell(
                      onTap: () async {
                        await context.read<AuthCubit>().logOut();
                        if (context.mounted) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => Login()),
                                (route) => false,
                          );
                        }
                      },
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        width: double.infinity,
                        height: 54,
                        decoration: BoxDecoration(
                          color: currentCard,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: isDark ? const Color(0xFF36322E) : const Color(0xFFFFEAD2),
                            width: 1.5,
                          ),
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
      },
    );
  }

  Widget _buildSettingItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    required TextStyle textStyle,
    required Color subColor,
    String? trailingText,
    Color iconColor = const Color(0xFF2D2D2D),
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            const Icon(Icons.arrow_back_ios_new_rounded, size: 14, color: Colors.black26),
            if (trailingText != null) ...[
              const SizedBox(width: 8),
              Text(trailingText, style: TextStyle(fontSize: 13, color: subColor)),
            ],
            const Spacer(),
            Text(title, style: textStyle),
            const SizedBox(width: 12),
            Icon(icon, color: iconColor, size: 22),
          ],
        ),
      ),
    );
  }
}