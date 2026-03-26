import 'package:crud_basic/presentations/cubits/note/note_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Notes'), centerTitle: true),
      body: BlocBuilder<NoteCubit, NoteState>(
        builder: (context, noteState) {
          if (noteState.status == NoteStatus.loading &&
              noteState.notes!.isEmpty) {
            return Center(child: CircularProgressIndicator());
          }
          if (noteState.status == NoteStatus.error) {
            return Center(child: Text('Error ${noteState.errorMessage}'));
          }

          if (noteState.notes!.isEmpty) {
            return const Center(child: Text('No notes...'));
          }

          return ListView.separated(
            itemCount: noteState.notes!.length,
            separatorBuilder: (context, index) => SizedBox(height: 10),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            itemBuilder: (context, index) {
              final note = noteState.notes![index];
              return Card(
                elevation: 2,
                child: ListTile(
                  title: Text(note.note),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // update button
                      IconButton(
                        onPressed: () => openNoteBox(docID: note.id),
                        icon: Icon(Icons.edit),
                      ),

                      // delete button
                      IconButton(
                        onPressed: () =>
                            context.read<NoteCubit>().deleteNote(note.id),
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openNoteBox,
        child: Icon(Icons.add),
      ),
    );
  }

  void openNoteBox({String? docID}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: textController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'It\'s empty';
              }
              return null;
            },
            decoration: InputDecoration(hintText: 'Enter text here'),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              context.pop();
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.blue),
            ),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                // add new note
                if (docID == null) {
                  context.read<NoteCubit>().addNote(textController.text.trim());

                  // update an existing note
                } else {
                  context.read<NoteCubit>().updateNote(
                    docID,
                    textController.text.trim(),
                  );
                }

                // clear the text controller
                textController.clear();

                // close the box
                context.pop();
              }
            },
            child: Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
