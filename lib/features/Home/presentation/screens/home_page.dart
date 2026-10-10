import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_show_snakbar.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notescubit.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notesstate.dart';
import 'package:flutter_application_1/features/Home/presentation/screens/add_note.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_card.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_form.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //floatingActionButton
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AddNote()));
        },
        backgroundColor: AppThems.PrimaryColor,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      //AppBar
      appBar: AppBar(
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 8),
          Icon(Icons.more_vert),
        ],
        title: const Text('My Notes'),
      ),
      body: Column(
        children: [
          //Search
          CustomForm(text: 'Search notes...', icon: Icons.search),

          //Cards
          BlocBuilder<Notescubit, CreateUpdateDeleteNoteState>(
            builder: (context, state) {
              final now = DateTime.now();
              if (state is GetNotesLoading) {
                return const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                );
              } else if (state is GetNotesFailure) {
                return Expanded(
                  child: Center(
                    child: Text(
                      state.errMsg,
                      style: const TextStyle(fontSize: 18, color: Colors.red),
                    ),
                  ),
                );
              } else if (state is GetNotesSuccess) {
                final notes = state.notes;

                if (notes.isEmpty) {
                  return const Expanded(
                    child: Center(
                      child: Text('No notes yet. Add your first note!'),
                    ),
                  );
                }

                return Expanded(
                  child: ListView.separated(
                    itemCount: notes.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final note = notes[index];

                      return CustomCard(
                        content: note.content,
                        title: note.title,
                        date: now.toString(),
                        note: note,
                      );
                    },
                  ),
                );
              }

              return const Expanded(
                child: Center(child: Text('Loading notes...')),
              );
            },
          ),
        ],
      ),
    );
  }
}
