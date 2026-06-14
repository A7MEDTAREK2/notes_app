import 'package:app_notes/core/widgets/app_botton.dart';
import 'package:app_notes/core/widgets/main_layout.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/txt_style.dart';
import '../../../../core/widgets/txtfield.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../../logic/cubit.dart';
import '../../logic/state.dart';
import 'login.dart';

class Signup extends StatelessWidget {
  Signup({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController passConfirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // 👈 السطر ده السحري عشان يعمل ريبيلد للشاشة لحظياً لما تغير اللغة وترجع لها
    final currentLocale = context.locale;

    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) async {
        if (state is AuthSuccessState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainLayout()),
          );
        } else if (state is AuthErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.em.tr()), backgroundColor: Colors.red), // 👈 ترجمة رسالة الخطأ
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                // === Header ===
                SizedBox(
                  height: 320,
                  child: Stack(
                    children: [
                      Positioned(
                        top: -50, right: -50,
                        child: Container(
                          width: 160, height: 160,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFE0A0),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        top: -20, left: -30,
                        child: Container(
                          width: 110, height: 110,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE0A0).withOpacity(0.5),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20, right: 20,
                        child: Container(
                          width: 60, height: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE0A0).withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),

                      Positioned.fill(
                        child: Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 60),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "create_account".tr(),
                                  style: const TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D2D2D),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  width: 140, height: 4,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFF8FA3),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  "signup_sub".tr(), // 👈 ويدجت عادية سيبنا الـ .tr()
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: Color(0xFF888888),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // === Form ===
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // حقل الاسم الكامل
                      Txtfield(
                        hintText: "full_name_hint",
                        prefixIcon: const Icon(Icons.person_outline, color: Colors.grey),
                        controller: nameController,
                      ),
                      const SizedBox(height: 16),

                      // حقل الإيميل
                      Txtfield(
                        hintText: "email_hint",
                        prefixIcon: const Icon(Icons.mail_outline, color: Colors.grey),
                        controller: emailController,
                      ),
                      const SizedBox(height: 16),

                      // حقل الباسورد
                      Txtfield(
                        hintText: "password_hint",
                        prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
                        controller: passController,
                        isPassword: true,
                      ),
                      const SizedBox(height: 16),

                      // حقل تأكيد الباسورد
                      Txtfield(
                        hintText: "confirm_password_hint",
                        prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
                        controller: passConfirmController,
                        isPassword: true,
                      ),

                      const SizedBox(height: 32),

                      // زرار إنشاء الحساب
                      AppBotton(
                        width: double.infinity,
                        txt: state is AuthLoadingState
                            ? "creating_account"
                            : "sign_up",
                        onTap: state is AuthLoadingState
                            ? null
                            : () {
                          context.read<AuthCubit>().signUp(
                            userEmail: emailController.text,
                            userPass: passController.text,
                            userName: nameController.text,
                          );
                        },
                      ),
                      const SizedBox(height: 24),

                      // سطر الـ Login Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "already_have_account".tr(),
                            style: const TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(builder: (context) => Login()),
                              );
                            },
                            child: Text(
                              "login_link".tr(),
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFFEF9F27),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}