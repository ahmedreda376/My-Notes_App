import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';
import 'package:flutter_application_1/features/Auth/Presentation/Manager/auth_cubit.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_show_snakbar.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notescubit.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notesstate.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_cancel_button.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_description.dart';
import 'package:flutter_application_1/features/Home/presentation/widgets/custom_form.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddNote extends StatelessWidget {
  AddNote({super.key});
  final TextEditingController desController = TextEditingController();
  final TextEditingController tileController = TextEditingController();
  final GlobalKey<FormState> keyform = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //AppBar
      appBar: AppBar(
        title: Text('Add Note', style: TextStyle(fontWeight: FontWeight.bold)),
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
                  if (state is AddNoteFailure) {
                    showsnakbar(
                      context: context,
                      title: 'Something Went Wrong',
                      color: Colors.red,
                    );
                  } else if (state is AddNoteSuccess) {
                    showsnakbar(
                      context: context,
                      title: 'Note Added Successfully',
                      color: Colors.green,
                    );
                    context.read<Notescubit>().getNotes();
                    Navigator.pop(context);
                  }
                },
                builder: (context, state) {
                  return CustomCancelButton(
                    onTap: () {
                      if (keyform.currentState!.validate() &&
                          state is! AddNoteLoading) {
                        context.read<Notescubit>().addNote(
                          title: tileController.text,
                          content: desController.text,
                        );
                      }
                    },
                    text: state is AddNoteLoading ? 'Loading...' : 'Save',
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
