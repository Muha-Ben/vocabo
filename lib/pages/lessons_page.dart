// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:vocabo/components/my_fab.dart';
import 'package:vocabo/pages/bottom_sheet.dart';

class LessonsPage extends StatefulWidget {
  LessonsPage({super.key});

  @override
  State<LessonsPage> createState() => _LessonsPageState();
}

class _LessonsPageState extends State<LessonsPage> {
  final _formKey = GlobalKey<FormState>();

  final _scaffoldKey = GlobalKey<ScaffoldState>();

  final languageController = TextEditingController();

  final lessonDateController = TextEditingController();

  final lessonNameController = TextEditingController();

  final reasonController = TextEditingController();

  // Add lesson
  void _addLesson(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Lesson Added successfully')));
      languageController.clear();
      lessonDateController.clear();
      lessonNameController.clear();
      reasonController.clear();
    }
  }

  // FAB pressed
  void _fabPressed() {
    _scaffoldKey.currentState!.showBottomSheet(
      (context) => bottomSheet(
        languageController: languageController,
        lessonDateController: lessonDateController,
        lessonNameController: lessonNameController,
        reasonController: reasonController,
        formKey: _formKey,
        onPressed: () => _addLesson(context),
        onClosing: () => Navigator.pop(context),
      ),
    );
  }

  @override
  void dispose() {
    languageController.dispose();
    lessonDateController.dispose();
    lessonNameController.dispose();
    reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(title: Text('Lessons page')),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: MyFab(
        icon: Icons.add,
        fabPressed: () => _fabPressed(),
      ),
    );
  }
}
