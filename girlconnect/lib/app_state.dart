import 'package:flutter/material.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  List<String> _listOfUsers = [];
  List<String> get listOfUsers => _listOfUsers;
  set listOfUsers(List<String> value) {
    _listOfUsers = value;
  }

  void addToListOfUsers(String value) {
    listOfUsers.add(value);
  }

  void removeFromListOfUsers(String value) {
    listOfUsers.remove(value);
  }

  void removeAtIndexFromListOfUsers(int index) {
    listOfUsers.removeAt(index);
  }

  void updateListOfUsersAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listOfUsers[index] = updateFn(_listOfUsers[index]);
  }

  void insertAtIndexInListOfUsers(int index, String value) {
    listOfUsers.insert(index, value);
  }
}
