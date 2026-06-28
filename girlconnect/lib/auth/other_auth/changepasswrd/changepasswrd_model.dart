import '/components/labeled_input_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'changepasswrd_widget.dart' show ChangepasswrdWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChangepasswrdModel extends FlutterFlowModel<ChangepasswrdWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for LabeledInput.
  late LabeledInputModel labeledInputModel1;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // Model for LabeledInput.
  late LabeledInputModel labeledInputModel2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;

  @override
  void initState(BuildContext context) {
    labeledInputModel1 = createModel(context, () => LabeledInputModel());
    labeledInputModel2 = createModel(context, () => LabeledInputModel());
  }

  @override
  void dispose() {
    labeledInputModel1.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    labeledInputModel2.dispose();
    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
