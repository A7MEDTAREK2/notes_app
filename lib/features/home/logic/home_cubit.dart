import 'package:app_notes/features/home/logic/home_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/models/model_note.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());

  // 1️⃣ دالة جلب الملاحظات
  Future<void> getNotes() async {
    emit(HomeLoadingState());
    try {
      final String userId = FirebaseAuth.instance.currentUser!.uid;
      final response = await FirebaseFirestore.instance
          .collection("notes")
          .where('userId', isEqualTo: userId)
          .get();

      final result = response.docs
          .map((e) => NoteModel.fromJson({...e.data(), "noteId": e.id}))
          .toList();

      // ترتيب النوتس من الأحدث للأقدم
      result.sort((a, b) => b.createAt.compareTo(a.createAt));

      emit(HomeSuccessState(notes: result));
    } catch (e) {
      emit(HomeErrorState(em: e.toString()));
      print("========= Home Error: $e");
    } // 👈 هنا قفلنا قوس الـ catch اللي كان ناقص
  }

  // 2️⃣ دالة الحذف السحرية
  Future<void> deleteNote({required String noteId}) async {
    emit(HomeLoadingState());
    try {

      await FirebaseFirestore.instance.collection("notes").doc(noteId).delete();


      await getNotes();
    } catch (e) {
      emit(HomeErrorState(em: e.toString()));
      print("========= Delete Error: $e");
    }
  }
}