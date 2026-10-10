import 'package:flutter_application_1/features/Home/Data/model/notes_model.dart';

abstract class CreateUpdateDeleteNoteState {}

class CreateUpdateNoteStateInitial extends CreateUpdateDeleteNoteState {}

class GetNotesLoading extends CreateUpdateDeleteNoteState {}

class GetNotesSuccess extends CreateUpdateDeleteNoteState {
  final List<NotesModel> notes;
  GetNotesSuccess({required this.notes});
}

class GetNotesFailure extends CreateUpdateDeleteNoteState {
  final String errMsg;
  GetNotesFailure({required this.errMsg});
}

//DeleteNote States
class DeleteNoteLoading extends CreateUpdateDeleteNoteState {}

class DeleteNoteSuccess extends CreateUpdateDeleteNoteState {}

class DeleteNoteFailure extends CreateUpdateDeleteNoteState {
  final String errMsg;
  DeleteNoteFailure({required this.errMsg});
}

//AddNote States
class AddNoteLoading extends CreateUpdateDeleteNoteState {}

class AddNoteSuccess extends CreateUpdateDeleteNoteState {}

class AddNoteFailure extends CreateUpdateDeleteNoteState {
  final String errMsg;
  AddNoteFailure({required this.errMsg});
}

//UpdateNote States
final class UpdateNoteLoading extends CreateUpdateDeleteNoteState {}

final class UpdateNoteSuccess extends CreateUpdateDeleteNoteState {}

final class UpdateNoteFailure extends CreateUpdateDeleteNoteState {
  final String errMsg;

  UpdateNoteFailure({required this.errMsg});
}
