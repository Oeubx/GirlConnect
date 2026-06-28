import '/activity/act_entries/act_entry_creation/act_entry_creation_widget.dart';
import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/general_components/c_footer/c_footer_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'activity_view_widget.dart' show ActivityViewWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ActivityViewModel extends FlutterFlowModel<ActivityViewWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for C_Footer component.
  late CFooterModel cFooterModel;

  @override
  void initState(BuildContext context) {
    cFooterModel = createModel(context, () => CFooterModel());
  }

  @override
  void dispose() {
    cFooterModel.dispose();
  }
}
