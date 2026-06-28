import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'c_g_s_m_s_application2n3_subdetails_widget.dart'
    show CGSMSApplication2n3SubdetailsWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class CGSMSApplication2n3SubdetailsModel
    extends FlutterFlowModel<CGSMSApplication2n3SubdetailsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Program_DropDown widget.
  String? programDropDownValue;
  FormFieldController<String>? programDropDownValueController;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // State field(s) for SDGs_DropDown widget.
  List<String>? sDGsDropDownValue;
  FormFieldController<List<String>>? sDGsDropDownValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for Province_DropDown widget.
  String? provinceDropDownValue;
  FormFieldController<String>? provinceDropDownValueController;
  // State field(s) for City_DropDown widget.
  String? cityDropDownValue;
  FormFieldController<String>? cityDropDownValueController;
  // State field(s) for Brgy_DropDown widget.
  String? brgyDropDownValue;
  FormFieldController<String>? brgyDropDownValueController;
  // State field(s) for Role_DropDown widget.
  String? roleDropDownValue;
  FormFieldController<String>? roleDropDownValueController;
  // State field(s) for CountController_numOf_participants widget.
  int? countControllerNumOfParticipantsValue;
  // State field(s) for DropDown_troopNum widget.
  String? dropDownTroopNumValue;
  FormFieldController<String>? dropDownTroopNumValueController;
  // State field(s) for TextField_cost widget.
  FocusNode? textFieldCostFocusNode;
  TextEditingController? textFieldCostTextController;
  String? Function(BuildContext, String?)? textFieldCostTextControllerValidator;
  // State field(s) for Funds_DropDown widget.
  String? fundsDropDownValue;
  FormFieldController<String>? fundsDropDownValueController;
  // Stores action output result for [Backend Call - Insert Row] action in Continue_Btn widget.
  ActivitySubDetailsRow? activitySubDetailsRow;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldCostFocusNode?.dispose();
    textFieldCostTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
