import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_show_snakbar.dart';
import 'package:flutter_application_1/features/Home/Data/model/notes_model.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notescubit.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notesstate.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_cancel_button.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_description.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_form.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditNote extends StatefulWidget {
  const EditNote({super.key, this.note});
  final NotesModel? note;

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  @override
  void initState() {
    tileController.text = widget.note!.title;
    desController.text = widget.note!.content;
    super.initState();
  }

  final TextEditingController desController = TextEditingController();

  final TextEditingController tileController = TextEditingController();

  final GlobalKey<FormState> keyform = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //AppBar
      appBar: AppBar(
        title: Text('Edit Note', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Form(
        key: keyform,
        child: Column(
          children: [
            // CustomTitle
            CustomForm(
              text: "Title",
              icon: Icons.list,
              controller: tileController,
            ),
            SizedBox(height: 20),
            //CustomDescription
            CustomDescription(
              text: 'Description',
              icon: Icons.list,
              controller: desController,
            ),
            Spacer(),
            //Save Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: BlocConsumer<Notescubit, CreateUpdateDeleteNoteState>(
                listener: (context, state) {
                  if (state is UpdateNoteFailure) {
                    showsnakbar(
                      context: context,
                      title: state.errMsg,
                      color: Colors.red,
                    );
                  } else if (state is UpdateNoteSuccess) {
                    context.read<Notescubit>().getNotes();
                    showsnakbar(
                      context: context,
                      title: 'Note Updated Successfully',
                      color: Colors.green,
                    );
                      Navigator.pop(context);
                  }
                },
                builder: (context, state) {
                  return CustomCancelButton(
                    onTap: () {
                      if (keyform.currentState!.validate() &&
                          state is! UpdateNoteLoading) {
                        context.read<Notescubit>().updateNote(
                          note: NotesModel(
                            id: widget.note!.id,
                            title: tileController.text,
                            content: desController.text,
                          ),
                        );
                      }
                    },
                    text: state is UpdateNoteLoading ? "Loading..." : "Save",
                    text_color: Colors.white,
                    backgroundColor: AppThems.PrimaryColor,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
