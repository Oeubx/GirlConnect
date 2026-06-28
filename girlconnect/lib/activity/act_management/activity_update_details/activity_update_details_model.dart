import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'activity_update_details_widget.dart' show ActivityUpdateDetailsWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ActivityUpdateDetailsModel
    extends FlutterFlowModel<ActivityUpdateDetailsWidget> {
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
  // State field(s) for Program_DropDown widget.
  String? programDropDownValue;
  FormFieldController<String>? programDropDownValueController;
  // State field(s) for RadioButton_status widget.
  FormFieldController<String>? radioButtonStatusValueController;
  // State field(s) for SDGs_DropDown widget.
  List<String>? sDGsDropDownValue;
  FormFieldController<List<String>>? sDGsDropDownValueController;
  // State field(s) for TextField_startDate widget.
  FocusNode? textFieldStartDateFocusNode;
  TextEditingController? textFieldStartDateTextController;
  String? Function(BuildContext, String?)?
      textFieldStartDateTextControllerValidator;
  DateTime? datePicked1;
  // State field(s) for TextField_endDate widget.
  FocusNode? textFieldEndDateFocusNode;
  TextEditingController? textFieldEndDateTextController;
  String? Function(BuildContext, String?)?
      textFieldEndDateTextControllerValidator;
  DateTime? datePicked2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController6;
  String? Function(BuildContext, String?)? textController6Validator;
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

    textFieldStartDateFocusNode?.dispose();
    textFieldStartDateTextController?.dispose();

    textFieldEndDateFocusNode?.dispose();
    textFieldEndDateTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController6?.dispose();

    textFieldCostFocusNode?.dispose();
    textFieldCostTextController?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonStatusValue => radioButtonStatusValueController?.value;
}
