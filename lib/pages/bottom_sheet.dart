import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:vocabo/components/my_text_form_field.dart';

Widget bottomSheet({
  required void Function() onClosing,

  required TextEditingController languageController,
  required TextEditingController lessonNameController,
  required TextEditingController lessonDateController,
  required TextEditingController reasonController,
  required GlobalKey<FormState> formKey,
  required void Function()? addLesson,
  required bool isLoading,
}) {
  return BottomSheet(
    onClosing: onClosing,
    backgroundColor: const Color.fromARGB(255, 246, 210, 163),
    elevation: 0,
    shape: OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: Colors.black, width: 1),
    ),
    builder: ((context) => SizedBox(
      width: double.infinity,
      height: 400,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            children: [
              // language of lesson
              const Text(
                'Language Name',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 7),
              MyTextFormField(
                hintText: 'Language name',
                textFieldController: languageController,
                validator: (value) {
                  if (value == null) {
                    return 'Please type your language';
                  }
                  if (value.trim().isEmpty) {
                    return 'Please fill out this field';
                  }
                  return null;
                },
                preIcon: Icon(Icons.title),
              ),
              // lesson name
              const SizedBox(height: 10),
              const Text(
                'Lesson Name',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 7),
              MyTextFormField(
                hintText: 'Lesson name',
                textFieldController: lessonNameController,
                validator: (value) {
                  if (value == null) {
                    return 'Please type your lesson name';
                  }
                  if (value.trim().isEmpty) {
                    return 'Please fill out this field';
                  }
                  return null;
                },
              ),
              // date
              const SizedBox(height: 10),
              const Text(
                'Lesson Date',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 7),
              MyTextFormField(
                hintText: 'Lesson date',
                textFieldController: lessonDateController,
                validator: (value) {
                  if (value == null) {
                    return 'Please type your lesson date';
                  }
                  if (value.trim().isEmpty) {
                    return 'Please fill out this field';
                  }
                  return null;
                },
              ),
              // why do they need it
              const SizedBox(height: 10),
              const Text(
                'Your Reason',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 7),
              MyTextFormField(
                hintText: 'your reason ',
                textFieldController: reasonController,
                validator: (value) {
                  if (value == null) {
                    return 'Please type your goal of this lesson ';
                  }
                  if (value.trim().isEmpty) {
                    return 'Please fill out this field';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),
              Center(
                child: MaterialButton(
                  color: Colors.orangeAccent,
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.black, width: 1),
                  ),
                  onPressed: isLoading ? null : addLesson,
                  child: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(),
                        )
                      : Text('Add Lesson'),
                ),
              ),
            ],
          ),
        ),
      ),
    )),
  );
}
