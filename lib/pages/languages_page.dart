// ignore: deprecated_member_use
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LanguagesPage extends StatelessWidget {
  LanguagesPage({super.key});
  final Stream<QuerySnapshot> _stream = FirebaseFirestore.instance
      .collection('lessons')
      .snapshots();

  // Delete docement
  void deleteDocument(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (builder) => AlertDialog(
        content: Text(
          'Are you sure you want to delete this?',
          style: TextStyle(color: Colors.red, fontSize: 16),
        ),
        actions: [
          MaterialButton(
            shape: StadiumBorder(),
            color: Colors.grey,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Cancel'),
          ),
          MaterialButton(
            shape: StadiumBorder(),
            color: Colors.red,
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('lessons')
                  .doc(id)
                  .delete();
              Navigator.pop(context);
            },
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Languages page')),
      body: StreamBuilder<QuerySnapshot>(
        stream: _stream,
        builder: ((context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(),
              ),
            );
          }
          final data = snapshot.data?.docs ?? [];
          if (data.isEmpty) {
            return const Center(child: Text('NO data exists yet'));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final String id = data[index].id;
              return GestureDetector(
                onLongPress: () => deleteDocument(context, id),
                child: Card(
                  color: Colors.orangeAccent,
                  shape: StadiumBorder(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 20,
                    ),
                    child: Text(data[index]['language']),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
