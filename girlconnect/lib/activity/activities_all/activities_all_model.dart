import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/general_components/c_footer/c_footer_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'activities_all_widget.dart' show ActivitiesAllWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class ActivitiesAllModel extends FlutterFlowModel<ActivitiesAllWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for C_Footer component.
  late CFooterModel cFooterModel;

  @override
  void initState(BuildContext context) {
    cFooterModel = createModel(context, () => CFooterModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    cFooterModel.dispose();
  }
}
