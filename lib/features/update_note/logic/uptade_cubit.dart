import 'package:app_notes/features/update_note/logic/uptade_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/model_note.dart';

class UpdateNotesCubit extends Cubit<UpdateNoteStates> {
  UpdateNotesCubit() : super(UpdateNoteInitialState());

  Future updateNote({required NoteModel notes, required String noteId}) async {
    emit(UpdateNoteLoadingState());
    try {
      await FirebaseFirestore.instance
          .collection("notes")
          .doc(noteId)
          .update(notes.toJson());
      emit(UpdateNoteSuccessState());
    } catch (e) {
      print("============ UPDATE ERROR $e");
      emit(UpdateNoteErrorState(em: e.toString()));



    }
  }
}