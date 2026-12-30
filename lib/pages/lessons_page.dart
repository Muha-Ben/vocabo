// ignore_for_file: deprecated_member_use
import 'package:cloud_firestore/cloud_firestore.dart';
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

  final _languageController = TextEditingController();

  final _lessonDateController = TextEditingController();

  final _lessonNameController = TextEditingController();

  final _reasonController = TextEditingController();

  // loading data
  bool _isLoading = false;
  // reference
  CollectionReference lessons = FirebaseFirestore.instance.collection(
    'lessons',
  );
  // Clear controllers
  void clearControllers() {
    _languageController.clear();
    _lessonDateController.clear();
    _lessonNameController.clear();
    _reasonController.clear();
  }

  // snackbar for messages
  void showSnackBar(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  // Add lesson
  void _addLesson(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        await lessons.add({
          'language': _languageController.text.trim(),
          'lessonName': _lessonNameController.text.trim(),
          'lessonDate': _lessonDateController.text.trim(),
          'reason': _reasonController.text.trim(),
        });
        // .timeout(Duration(seconds: 15));
        if (!mounted) return;
        Navigator.pop(context);

        setState(() => _isLoading = false);

        showSnackBar('Lesson added successfully');
        clearControllers();
      } catch (e) {
        if (!mounted) return;
        setState(() => _isLoading = false);
        showSnackBar(e.toString());
        clearControllers();
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  // FAB pressed
  void _fabPressed() {
    _scaffoldKey.currentState!.showBottomSheet(
      (context) => bottomSheet(
        languageController: _languageController,
        lessonDateController: _lessonDateController,
        lessonNameController: _lessonNameController,
        reasonController: _reasonController,
        formKey: _formKey,
        isLoading: _isLoading,
        addLesson: () => _addLesson(context),
        onClosing: () => Navigator.pop(context),
      ),
    );
  }

  @override
  void dispose() {
    _languageController.dispose();
    _lessonDateController.dispose();
    _lessonNameController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  final Stream<QuerySnapshot> _queryStream = FirebaseFirestore.instance
      .collection('lessons')
      .snapshots();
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
      body: StreamBuilder<QuerySnapshot>(
        stream: _queryStream,
        builder: ((context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: const Text('Error!'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: const SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(),
              ),
            );
          }
          final data = snapshot.data!.docs;
          if (data.isEmpty) {
            return Center(child: const Text('No lesson exists yet'));
          }
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  tileColor: const Color.fromARGB(255, 249, 201, 138),
                  leading: Text(data[index]['language']),
                  title: Text(data[index]['lessonName']),
                  subtitle: Text(data[index]['lessonDate']),
                  trailing: Text(data[index]['reason']),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
