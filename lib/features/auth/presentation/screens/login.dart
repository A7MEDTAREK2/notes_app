import 'package:app_notes/core/widgets/main_layout.dart';
import 'package:app_notes/features/auth/presentation/screens/signup.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/theming.dart';
import '../../../../core/utils/colors manegments.dart';
import '../../../../core/utils/icons.dart';
import '../../../../core/widgets/app_botton.dart';
import '../../../../core/widgets/txtfield.dart';
import '../../logic/cubit.dart';
import '../../logic/state.dart';

class Login extends StatelessWidget {
  Login({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) {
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
            final labelColor = isDark ? Colors.white : const Color(0xFF2D2D2D);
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
                                      "welcome_back".tr(),
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: titleColor,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Container(
                                      width: 100, height: 4,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFF8FA3),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      "login_sub".tr(),
                                      style: TextStyle(fontSize: 14, color: subColor),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // === Form Container ===
                    Container(
                      height: MediaQuery.of(context).size.height - 320,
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
                          Text(
                            "email_label".tr(),
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: labelColor),
                          ),
                          const SizedBox(height: 6),
                          Txtfield(
                            hintText: "email_hint",
                            prefixIcon: Iconss.email,
                            controller: emailController,
                          ),
                          const SizedBox(height: 20),

                          Text(
                            "password_label".tr(),
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: labelColor),
                          ),
                          const SizedBox(height: 6),
                          Txtfield(
                            hintText: "password_hint",
                            prefixIcon: Iconss.pass,
                            controller: passController,
                            isPassword: true,
                          ),

                          const SizedBox(height: 32),

                          AppBotton(
                            width: double.infinity,
                            txt: state is AuthLoadingState ? 'logging_in' : 'sign_in',
                            onTap: state is AuthLoadingState ? null : () {
                              context.read<AuthCubit>().login(
                                userEmail: emailController.text,
                                userPass: passController.text,
                              );
                            },
                          ),
                          const SizedBox(height: 20),

                          AppBotton(
                            width: double.infinity,
                            txt: 'continue_with_google',
                            icon: Image.asset(
                              "assets/icon/google.png",
                              width: 24,
                              height: 24,
                            ),
                            onTap: () {
                              context.read<AuthCubit>().googleSignIn();
                            },

                          ),
                          const SizedBox(height: 24),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "dont_have_account".tr(),
                                style: TextStyle(fontSize: 13, color: subColor),
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(builder: (context) => Signup()),
                                  );
                                },
                                child: Text(
                                  "sign_up".tr(),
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