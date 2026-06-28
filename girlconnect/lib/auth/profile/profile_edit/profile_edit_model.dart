import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'profile_edit_widget.dart' show ProfileEditWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileEditModel extends FlutterFlowModel<ProfileEditWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadedImage = false;
  FFUploadedFile uploadedLocalFile_uploadedImage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for Textfield_Username widget.
  FocusNode? textfieldUsernameFocusNode;
  TextEditingController? textfieldUsernameTextController;
  String? Function(BuildContext, String?)?
      textfieldUsernameTextControllerValidator;
  // State field(s) for Textfield_FullName widget.
  FocusNode? textfieldFullNameFocusNode;
  TextEditingController? textfieldFullNameTextController;
  String? Function(BuildContext, String?)?
      textfieldFullNameTextControllerValidator;
  // State field(s) for Dropdown_Pronouns widget.
  String? dropdownPronounsValue;
  FormFieldController<String>? dropdownPronounsValueController;
  // State field(s) for Dropdown_RegionCity widget.
  FocusNode? dropdownRegionCityFocusNode;
  TextEditingController? dropdownRegionCityTextController;
  String? Function(BuildContext, String?)?
      dropdownRegionCityTextControllerValidator;
  // State field(s) for Dropdown_AgeLevel widget.
  String? dropdownAgeLevelValue;
  FormFieldController<String>? dropdownAgeLevelValueController;
  // State field(s) for Dropdown_Council widget.
  FocusNode? dropdownCouncilFocusNode;
  TextEditingController? dropdownCouncilTextController;
  String? Function(BuildContext, String?)?
      dropdownCouncilTextControllerValidator;
  bool isDataUploading_uploadedImageToStorage = false;
  FFUploadedFile uploadedLocalFile_uploadedImageToStorage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedImageToStorage = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textfieldUsernameFocusNode?.dispose();
    textfieldUsernameTextController?.dispose();

    textfieldFullNameFocusNode?.dispose();
    textfieldFullNameTextController?.dispose();

    dropdownRegionCityFocusNode?.dispose();
    dropdownRegionCityTextController?.dispose();

    dropdownCouncilFocusNode?.dispose();
    dropdownCouncilTextController?.dispose();
  }
}
