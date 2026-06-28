import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'activity_user_management_widget.dart' show ActivityUserManagementWidget;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ActivityUserManagementModel
    extends FlutterFlowModel<ActivityUserManagementWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - removeUserToTheList] action in IconButton_remove widget.
  List<String>? updatedRemoveList;
  Completer<List<UserRow>>? requestCompleter;
  // Stores action output result for [Custom Action - addUserToTheList] action in IconButton_add widget.
  List<String>? updatedAddList;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
