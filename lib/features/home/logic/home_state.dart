
 import '../../../core/models/model_note.dart';

class HomeState {}

 class HomeInitialState extends HomeState {}

 class HomeLoadingState extends HomeState {}

 class HomeSuccessState extends HomeState {
   List<NoteModel> notes;

   HomeSuccessState({required this.notes});
 }

 class HomeErrorState extends HomeState {
   final String em;

   HomeErrorState({required this.em});
 }
 class DeleteSuccessState extends HomeState {}
