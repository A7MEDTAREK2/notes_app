import 'package:app_notes/features/auth/presentation/screens/login.dart';
import 'package:app_notes/features/auth/presentation/screens/signup.dart';
import 'package:app_notes/features/setting/presentation/screens/setting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/home/logic/home_cubit.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/widgets/nav_bar.dart';
import '../../features/creat_note/presentation/screens/creat_note.dart'; // 👈 استيراد شاشة كتابة النوت

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const Setting(),
  ];

@override
Widget build(BuildContext context) {
return BlocProvider(
create: (_) => HomeCubit()..getNotes(),
// 👈 ضفنا الـ Builder ده عشان يخلق Context جديد تحت الـ BlocProvider علطول
child: Builder(
builder: (context) { // 👈 الـ context ده هو اللي شايف الـ HomeCubit
return Scaffold(
body: IndexedStack(
index: _currentIndex,
children: _screens,
),

floatingActionButton: FloatingActionButton(
onPressed: () async {
final result = await Navigator.push(
context,
MaterialPageRoute(builder: (context) => CreatNoteScreen()),
);

// ✅ الـ context هنا دلوقتي بقى شايف الكيوبيت وهينفذ التحديث فوراً
if (result == true && context.mounted) {
context.read<HomeCubit>().getNotes();
}
},
shape: const CircleBorder(),
backgroundColor: const Color(0xFFEF9F27),
child: const Icon(Icons.add, size: 30, color: Colors.white),
),

floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

bottomNavigationBar: BottomNavBar(
currentIndex: _currentIndex,
onTap: (index) {
setState(() {
_currentIndex = index;
});
},
),
);
}
),
);
}}