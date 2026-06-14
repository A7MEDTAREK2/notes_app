class CreatNoteState {}

class CreateNoteInitialState extends CreatNoteState {}

class CreateNoteLoadingState extends CreatNoteState {}

class CreateNoteSuccessState extends CreatNoteState {}

class CreateNoteErrorState extends CreatNoteState {
  final String em;

  CreateNoteErrorState({required this.em});
}