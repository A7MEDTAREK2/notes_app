import 'package:app_notes/core/widgets/app_botton.dart';
import 'package:app_notes/core/widgets/main_layout.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/theming.dart';
import '../../../../core/utils/colors manegments.dart';
import '../../../../core/widgets/txtfield.dart';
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
    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) async {
        if (state is AuthSuccessState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MainLayout()),
          );
        } else if (state is AuthErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.em.tr()), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        return BlocBuilder<ThemeCubit, ThemeData>(
          builder: (context, currentTheme) {
            final isDark = currentTheme.brightness == Brightness.dark;

            final bgColor = isDark ? Colorsmanegments.bgDark : Colors.white;
            final cardBg = isDark ? Colorsmanegments.cardDark : Colors.white;
            final titleColor = isDark ? Colors.white : const Color(0xFF2D2D2D);
            final subColor = isDark ? Colors.white60 : const Color(0xFF888888);
            final circleColor = isDark
                ? const Color(0xFF4A3A1F)
                : const Color(0xFFFFE0A0);

            return Scaffold(
              backgroundColor: bgColor,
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
                              decoration: BoxDecoration(
                                color: circleColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          Positioned(
                            top: -20, left: -30,
                            child: Container(
                              width: 110, height: 110,
                              decoration: BoxDecoration(
                                color: circleColor.withOpacity(0.5),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20, right: 20,
                            child: Container(
                              width: 60, height: 60,
                              decoration: BoxDecoration(
                                color: circleColor.withOpacity(0.4),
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
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: titleColor,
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
                                      "signup_sub".tr(),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: subColor,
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
                      decoration: BoxDecoration(
                        color: cardBg,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(32),
                          topRight: Radius.circular(32),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Txtfield(
                            hintText: "full_name_hint",
                            prefixIcon: Icon(Icons.person_outline, color: isDark ? Colors.white60 : Colors.grey),
                            controller: nameController,
                          ),
                          const SizedBox(height: 16),

                          Txtfield(
                            hintText: "email_hint",
                            prefixIcon: Icon(Icons.mail_outline, color: isDark ? Colors.white60 : Colors.grey),
                            controller: emailController,
                          ),
                          const SizedBox(height: 16),

                          Txtfield(
                            hintText: "password_hint",
                            prefixIcon: Icon(Icons.lock_outline, color: isDark ? Colors.white60 : Colors.grey),
                            controller: passController,
                            isPassword: true,
                          ),
                          const SizedBox(height: 16),

                          Txtfield(
                            hintText: "confirm_password_hint",
                            prefixIcon: Icon(Icons.lock_outline, color: isDark ? Colors.white60 : Colors.grey),
                            controller: passConfirmController,
                            isPassword: true,
                          ),

                          const SizedBox(height: 32),

                          AppBotton(
                            width: double.infinity,
                            txt: state is AuthLoadingState
                                ? "creating_account"
                                : "sign_up",
                            onTap: state is AuthLoadingState
                                ? null
                                : () {
                              if (passController.text != passConfirmController.text) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("password_mismatch".tr()),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              context.read<AuthCubit>().signUp(
                                userEmail: emailController.text,
                                userPass: passController.text,
                                userName: nameController.text,
                              );
                            },
                          ),
                          const SizedBox(height: 24),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "already_have_account".tr(),
                                style: TextStyle(fontSize: 13, color: subColor),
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
      },
    );
  }
}