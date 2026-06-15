import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/utils/txt_style.dart';
import '../../../update_note/presentation/screens/uptade.dart';
import '../../logic/home_cubit.dart';
import '../../logic/home_state.dart';
import 'note_card.dart';

class GridNote extends StatelessWidget {
  const GridNote({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoadingState) {
          return Center(
            child: Lottie.asset(
              "assets/animation/loding.json",
            ),
          );
        }

        if (state is HomeSuccessState) {
          if (state.notes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/icon/empty.png"),
                  const SizedBox(height: 20),

                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: AnimationLimiter(
              child: MasonryGridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                itemCount: state.notes.length,
                itemBuilder: (context, index) {
                  return AnimationConfiguration.staggeredGrid(
                    position: index,
                    duration: const Duration(milliseconds: 375),
                    columnCount: 2,
                    child: ScaleAnimation(
                      child: FadeInAnimation(
                        child: GestureDetector(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UpdateNoteScreen(
                                  noteModel: state.notes[index],
                                ),
                              ),
                            );

                            if (context.mounted) {
                              context.read<HomeCubit>().getNotes();
                            }
                          },
                          child: NoteCard(
                            index: index,
                            note: state.notes[index],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        }

        if (state is HomeErrorState) {
          return Center(
            child: Text(
              state.em,
              style: TxtStyle.size12w400white,
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}