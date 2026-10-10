import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter_application_1/features/Home/Data/model/notes_model.dart';
import 'package:http/http.dart' as http;

class NotesRepo {
  //getNotes
  Future<List<NotesModel>> getNotes() async {
    try {
      var responce = await http.get(
        Uri.parse(
          'https://notesbackend-production-9eeb.up.railway.app/api/notes',
        ),
      );

      var body = jsonDecode(responce.body);

      if (responce.statusCode == 200) {
        List<NotesModel> notes = [];

        for (var note in body) {
          notes.add(NotesModel.fromjson(note));
        }
        return notes;
      } else {
        throw Exception('Error When Fetch Notes');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // deleteNote
  Future<Either<String, Null>> deleteNote({required int id}) async {
    try {
      var responce = await http.delete(
        Uri.parse(
          'https://notesbackend-production-9eeb.up.railway.app/api/notes/$id',
        ),
      );

      if (responce.statusCode == 200) {
        return right(null);
      } else {
        return left(jsonDecode(responce.body)['message']);
      }
    } catch (e) {
      return left(e.toString());
    }
  }

  // updateNote
  Future<Either<String, Null>> updateeNote({required NotesModel note}) async {
    try {
      var responce = await http.put(
        Uri.parse(
          'https://notesbackend-production-9eeb.up.railway.app/api/notes/${note.id}',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'title': note.title, 'content': note.content}),
      );

      if (responce.statusCode == 200) {
        return right(null);
      } else {
        return left(jsonDecode(responce.body)['message']);
      }
    } catch (e) {
      return left(e.toString());
    }
  }

  // addNote
  Future<Either<String, Null>> addNote({
    required String title,
    required String content,
  }) async {
    try {
      var responce = await http.post(
        Uri.parse(
          'https://notesbackend-production-9eeb.up.railway.app/api/notes',
        ),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'title': title, 'content': content}),
      );

      if (responce.statusCode == 201) {
        return right(null);
      } else {
        return left(jsonDecode(responce.body)['message']);
      }
    } catch (e) {
      return left(e.toString());
    }
  }
}
