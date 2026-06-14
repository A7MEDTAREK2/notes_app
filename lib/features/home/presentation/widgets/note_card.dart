import 'package:app_notes/core/models/model_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../update_note/presentation/screens/uptade.dart';
import '../../logic/home_cubit.dart';

class NoteCard extends StatelessWidget {
  final int index;
  final NoteModel note;

  const NoteCard({super.key, required this.index, required this.note});

  @override
  Widget build(BuildContext context) {
    final List<Color> cardColors = [
      const Color(0xffFFE8A3),
      const Color(0xffFFD6DE),
      const Color(0xffDDF5E5),
      const Color(0xffE6D8FF),
    ];
    final color = cardColors[index % cardColors.length];

    return GestureDetector(onTap: () async {
      final homeCubit = context.read<HomeCubit>();

      final result = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: homeCubit,
            child: UpdateNoteScreen(noteModel: note),)
        ),
      );
      if (result == true && context.mounted) {
        context.read<HomeCubit>().getNotes();
      }



    },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header


            // Title
            Text(
              note.headline,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.cairo(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: const Color(0xff2D2D2D),
              ),
            ),
            const SizedBox(height: 10),

            // Description
            Text(
              note.description,
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.cairo(
                fontSize: 14,
                height: 1.6,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 12),

            // Date
            Text(
              DateFormat('dd MMM').format(note.createAt),
              style: GoogleFonts.cairo(
                fontSize: 11,
                color: Colors.black45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}