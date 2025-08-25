import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:local_db_provider/data/db_helper.dart';

class HomeProvider extends ChangeNotifier {
  DbHelper dbHelper = DbHelper.getInstance;

  List<Map<String, dynamic>> _notesList = [];

  List<Map<String, dynamic>> get notesList => _notesList;

  HomeProvider() {
    fetchNotes();
  }

  Future<void> fetchNotes() async {
    _notesList = await dbHelper.getAllData();
    notifyListeners();
  }

  Future<void> addNotes(String title, String desc) async {
    try {
      await dbHelper.addNote(title: title, desc: desc);
      fetchNotes();
      Fluttertoast.showToast(msg: "Notes added successfully.");
      notifyListeners();
    } catch (e) {
      print("Error : $e");
      Fluttertoast.showToast(msg: "Error while adding Notes. $e");
    }
  }

  Future<void> updateNotes(int id, String title, String desc) async {
    try {
      print("Data : $id,$title,$desc");
      await dbHelper.updateNote(id: id, title: title, desc: desc);
      fetchNotes();
      Fluttertoast.showToast(msg: "Notes updated successfully.");
      notifyListeners();
    } catch (e) {
      Fluttertoast.showToast(msg: "Error while update Notes.");
    }
  }

  Future<void> deleteNotes(int id) async {
    try {
      await dbHelper.deleteNote(id: id);

      fetchNotes();
      Fluttertoast.showToast(msg: "Notes Deleted successfully.");
      notifyListeners();
    } catch (e) {
      Fluttertoast.showToast(msg: "Error while Delete Notes.");
    }
  }
}
