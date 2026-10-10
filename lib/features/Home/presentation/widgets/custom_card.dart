
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_show_snakbar.dart';
import 'package:flutter_application_1/features/Home/Data/model/notes_model.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notescubit.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notesstate.dart';
import 'package:flutter_application_1/features/Home/presentation/screens/edit_note.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_cancel_button.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_edit_note.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    this.title = 'Note Title',
    this.content = 'Note content goes here...',
    this.date = '2026/10/05',
    this.showIcon = true,
    this.note,
  });

  final String title;
  final String content;
  final String date;
  final bool showIcon;
  final NotesModel? note;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(255, 199, 219, 230),
        ),
        child: const Icon(
          Icons.book,
          color: AppThems.PrimaryColor,
          size: 30,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            content,
            style: const TextStyle(
              color: Color.fromARGB(255, 107, 106, 106),
            ),
          ),
          Row(
            children: [
              const Icon(
                Icons.date_range,
                color: Color.fromARGB(255, 107, 106, 106),
              ),
              const SizedBox(width: 10),
              Text(
                date,
                style: const TextStyle(
                  color: Color.fromARGB(255, 107, 106, 106),
                ),
              ),
            ],
          ),
        ],
      ),
      trailing: !showIcon
          ? null
          : IconButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (sheetContext) {
                    return SizedBox(
                      width: double.infinity,
                      height: 400,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: CustomCard(
                              title: title,
                              content: content,
                              date: date,
                              showIcon: false,
                              note: note,
                            ),
                          ),

                          // Edit Note
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                sheetContext,
                                MaterialPageRoute(
                                  builder: (context) => EditNote(note: note,),
                                ),
                              );
                            },
                            child: const CustomEditNote(
                              icon: Icons.edit,
                              text: 'Edit Note',
                            ),
                          ),

                          const Divider(),

                          // Delete Note
                          BlocConsumer<Notescubit,
                              CreateUpdateDeleteNoteState>(
                            listener: (context, state) {
                              if (state is DeleteNoteFailure) {
                                showsnakbar(
                                  context: context,
                                  title: state.errMsg,
                                  color: Colors.red,
                                );
                              } else if (state is DeleteNoteSuccess) {
                                showsnakbar(
                                  context: context,
                                  title: 'Note Deleted Successfully',
                                  color: Colors.green,
                                );

                                context.read<Notescubit>().getNotes();

                                Navigator.pop(sheetContext);
                              }
                            },
                            builder: (context, state) {
                              return InkWell(
                                onTap: () {
                                  if (note == null) {
                                    showsnakbar(
                                      context: context,
                                      title: 'Note data is missing',
                                      color: Colors.red,
                                    );
                                    return;
                                  }

                                  if (state is! DeleteNoteLoading) {
                                    context.read<Notescubit>().deleteNote(
                                      id: note!.id,
                                    );
                                  }
                                },
                                child: CustomEditNote(
                                  icon: Icons.delete,
                                  text: state is DeleteNoteLoading
                                      ? 'Deleting...'
                                      : 'Delete Note',
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 15),

                          // Cancel Button
                          CustomCancelButton(
                            onTap: () => Navigator.pop(sheetContext),
                            text: 'Cancel',
                            text_color: const Color.fromARGB(
                              255,
                              128,
                              15,
                              219,
                            ),
                            backgroundColor: const Color(0xffd9d5fa),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              icon: const Icon(Icons.more_vert),
            ),
    );
  }
}
