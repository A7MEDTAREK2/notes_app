import 'package:app_notes/features/creat_note/logic/state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/model_note.dart';

class CreatNotecubit extends Cubit<CreatNoteState>{
  CreatNotecubit() : super(CreateNoteInitialState());

  Future creatnote(NoteModel notes)async{

    emit(CreateNoteLoadingState());

    try{await FirebaseFirestore.instance.collection("notes").add(notes.toJson());
      emit(CreateNoteSuccessState());



    }catch(e){
      emit(CreateNoteErrorState(em: e.toString()));
    }
  }


}