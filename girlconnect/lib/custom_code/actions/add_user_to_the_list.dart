// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
Future<List<String>> addUserToTheList(
    List<String> currentList, String userId) async {
  // Create a copy of the current list
  final updatedList = List<String>.from(currentList);

  // Add only if not already in the list
  if (!updatedList.contains(userId)) {
    updatedList.add(userId);
  }

  return updatedList;
}
