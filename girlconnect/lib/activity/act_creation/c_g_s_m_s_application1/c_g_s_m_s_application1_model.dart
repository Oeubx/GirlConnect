import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'c_g_s_m_s_application1_widget.dart' show CGSMSApplication1Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class CGSMSApplication1Model extends FlutterFlowModel<CGSMSApplication1Widget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField_actname widget.
  FocusNode? textFieldActnameFocusNode;
  TextEditingController? textFieldActnameTextController;
  String? Function(BuildContext, String?)?
      textFieldActnameTextControllerValidator;
  // State field(s) for Category_DropDown widget.
  String? categoryDropDownValue;
  FormFieldController<String>? categoryDropDownValueController;
  // State field(s) for TextField_description widget.
  FocusNode? textFieldDescriptionFocusNode;
  TextEditingController? textFieldDescriptionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescriptionTextControllerValidator;
  // State field(s) for TextField_objection widget.
  FocusNode? textFieldObjectionFocusNode;
  TextEditingController? textFieldObjectionTextController;
  String? Function(BuildContext, String?)?
      textFieldObjectionTextControllerValidator;
  // State field(s) for DropDown_user widget.
  String? dropDownUserValue;
  FormFieldController<String>? dropDownUserValueController;
  // Stores action output result for [Backend Call - Insert Row] action in Continue_Btn widget.
  ActivityRow? activityRow;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldActnameFocusNode?.dispose();
    textFieldActnameTextController?.dispose();

    textFieldDescriptionFocusNode?.dispose();
    textFieldDescriptionTextController?.dispose();

    textFieldObjectionFocusNode?.dispose();
    textFieldObjectionTextController?.dispose();
  }
}
