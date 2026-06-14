import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/models/model_note.dart';
import '../../../../core/widgets/txtfield.dart';
import '../../../home/logic/home_cubit.dart';
import '../../logic/uptade_cubit.dart';
import '../../logic/uptade_state.dart';

class UpdateNoteScreen extends StatefulWidget {
  final NoteModel noteModel;

  const UpdateNoteScreen({super.key, required this.noteModel});

  @override
  State<UpdateNoteScreen> createState() => _UpdateNoteScreenState();
}

class _UpdateNoteScreenState extends State<UpdateNoteScreen> {
  final TextEditingController headLineController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    headLineController.text = widget.noteModel.headline;
    descriptionController.text = widget.noteModel.description;
  }

  @override
  void dispose() {
    headLineController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateNotesCubit(),
      child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor: const Color(0xFFFFF8EE),
              body: BlocConsumer<UpdateNotesCubit, UpdateNoteStates>(
                listener: (context, state) {
                  if (state is UpdateNoteSuccessState) {
                    Navigator.pop(context, true);
                  } else if (state is UpdateNoteErrorState) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.em),
                        backgroundColor: Colors.red,
                        behavior: SnackBarBehavior.floating,
                        margin: const EdgeInsets.all(16),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return SafeArea(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // === Header ===
                          SizedBox(
                            height: 180,
                            child: Stack(
                              children: [
                                Positioned(
                                  top: -40, right: -40,
                                  child: Container(
                                    width: 140, height: 140,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFFFE0A0),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: -30, left: -40,
                                  child: Container(
                                    width: 100, height: 100,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFE0A0).withOpacity(0.5),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 40, height: 40,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: IconButton(
                                          icon: const Icon(Icons.arrow_back, size: 18),
                                          onPressed: () => Navigator.pop(context),
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        children: [
                                          Text(
                                            "update_note_title".tr(),
                                            style: const TextStyle(
                                              fontSize: 26,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF2D2D2D),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          const Text("✏️", style: TextStyle(fontSize: 22)),
                                        ],
                                      ),
                                      Container(
                                        margin: const EdgeInsets.only(top: 4),
                                        width: 100, height: 3,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFF8FA3),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        "update_note_sub".tr(),
                                        style: const TextStyle(fontSize: 13, color: Color(0xFF888888)),
                                      ),
                                    ],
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
                            padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                // العنوان
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "note_headline".tr(),
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2D2D2D),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Text("📌", style: TextStyle(fontSize: 16)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Txtfield(
                                  hintText: "note_headline_hint".tr(),
                                  prefixIcon: const Icon(Icons.title_rounded, color: Colors.grey),
                                  controller: headLineController,
                                ),
                                const SizedBox(height: 20),

                                // المحتوى
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "note_content".tr(), // 👈 تعديل الترجمة
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2D2D2D),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Text("📋", style: TextStyle(fontSize: 16)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Txtfield(
                                  hintText: "note_content_hint".tr(),
                                  prefixIcon: const Icon(Icons.menu_rounded, color: Colors.grey),
                                  controller: descriptionController,
                                  maxLines: 10,
                                  minLines: 8,
                                ),
                                const SizedBox(height: 48),

                                // 🟢 زرار حفظ التعديل
                                SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton.icon(
                                    onPressed: state is UpdateNoteLoadingState
                                        ? null
                                        : () {
                                      if (headLineController.text.isEmpty) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("err_empty_title".tr()),
                                            backgroundColor: Colors.red,
                                            behavior: SnackBarBehavior.floating,
                                            margin: const EdgeInsets.all(16),
                                          ),
                                        );
                                        return;
                                      }
                                      if (descriptionController.text.isEmpty) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("err_empty_desc".tr()),
                                            backgroundColor: Colors.red,
                                            behavior: SnackBarBehavior.floating,
                                            margin: const EdgeInsets.all(16),
                                          ),
                                        );
                                        return;
                                      }

                                      context.read<UpdateNotesCubit>().updateNote(
                                        noteId: widget.noteModel.noteId!,
                                        notes: NoteModel(
                                          noteId: widget.noteModel.noteId,
                                          userId: widget.noteModel.userId,
                                          headline: headLineController.text,
                                          description: descriptionController.text,
                                          createAt: DateTime.now(),
                                          uName: widget.noteModel.uName,
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.check_circle_rounded, color: Colors.white),
                                    label: Text(
                                      state is UpdateNoteLoadingState ? "saving_note".tr() : "save_note".tr(),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFEF9F27),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 16),

                                // 🔴 زرار الحذف
                                SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (dialogContext) => AlertDialog(
                                          title: Text(
                                            context.locale.languageCode == 'ar' ? "حذف الملاحظة؟" : "Delete Note?",
                                            style: const TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                          content: Text(
                                            context.locale.languageCode == 'ar'
                                                ? "هل أنت متأكد إنك عاوز تحذف النوت دي نهائياً؟"
                                                : "Are you sure you want to delete this note permanently?",
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(dialogContext),
                                              child: Text(context.locale.languageCode == 'ar' ? "إلغاء" : "Cancel"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(dialogContext);
                                                context.read<HomeCubit>().deleteNote(
                                                  noteId: widget.noteModel.noteId!,
                                                );
                                                Navigator.pop(context);
                                              },
                                              child: Text(
                                                context.locale.languageCode == 'ar' ? "حذف" : "Delete",
                                                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.delete_forever_rounded, color: Colors.white),
                                    label: Text(
                                      context.locale.languageCode == 'ar' ? "حذف الملاحظة نهائياً" : "Delete Note Permanently",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFD9383A),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }
      ),
    );
  }
}