import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/Home/Data/model/notes_model.dart';
import 'package:flutter_application_1/features/Home/Data/repo/notes_repo.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notesstate.dart';

class Notescubit extends Cubit<CreateUpdateDeleteNoteState> {
  Notescubit({required this.noterepo}) : super(CreateUpdateNoteStateInitial());
  final NotesRepo noterepo;

  //GetNotes
  Future<void> getNotes() async {
    emit(GetNotesLoading());

    try {
      final result = await noterepo.getNotes();
      emit(GetNotesSuccess(notes: result));
    } catch (e) {
      emit(GetNotesFailure(errMsg: e.toString()));
    }
  }

  // DeleteNote
  Future<void> deleteNote({required int id}) async {
    emit(DeleteNoteLoading());
    final result = await noterepo.deleteNote(id: id);

    result.fold(
      (error) {
        emit(DeleteNoteFailure(errMsg: error));
      },
      (_) {
        emit(DeleteNoteSuccess());
      },
    );
  }

  //addNote
  Future<void> addNote({required String title, required String content}) async {
    emit(AddNoteLoading());

    final result = await noterepo.addNote(title: title, content: content);
    result.fold(
      (error) {
        emit(AddNoteFailure(errMsg: error));
      },
      (_) {
        emit(AddNoteSuccess());
      },
    );
  }

  //UpdateNote
  Future<void> updateNote({required NotesModel note}) async {
    emit(UpdateNoteLoading());

    final result = await noterepo.updateeNote(note: note);

    result.fold(
      (error) {
        emit(UpdateNoteFailure(errMsg: error));
      },
      (_) {
        emit(UpdateNoteSuccess());
      },
    );
  }
}
