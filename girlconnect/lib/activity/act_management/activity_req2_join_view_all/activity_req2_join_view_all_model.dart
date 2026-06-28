import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'activity_req2_join_view_all_widget.dart'
    show ActivityReq2JoinViewAllWidget;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ActivityReq2JoinViewAllModel
    extends FlutterFlowModel<ActivityReq2JoinViewAllWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - removeUserToTheList] action in IconButton_remove widget.
  List<String>? updatedRemoveListToJoinRemoveAction;
  Completer<List<ActivityReq2JoinRow>>? requestCompleter;
  // Stores action output result for [Custom Action - removeUserToTheList] action in IconButton_add widget.
  List<String>? updatedRemoveListToJoinAddAction;
  // Stores action output result for [Custom Action - addUserToTheList] action in IconButton_add widget.
  List<String>? updatedAddListToJoin;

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
