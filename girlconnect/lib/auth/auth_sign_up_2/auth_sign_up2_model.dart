import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'auth_sign_up2_widget.dart' show AuthSignUp2Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class AuthSignUp2Model extends FlutterFlowModel<AuthSignUp2Widget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadedImage = false;
  FFUploadedFile uploadedLocalFile_uploadedImage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadedImageToStorage = false;
  FFUploadedFile uploadedLocalFile_uploadedImageToStorage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedImageToStorage = '';

  // Stores action output result for [Backend Call - Insert Row] action in Continue_Button widget.
  UserRow? withImage;
  // Stores action output result for [Backend Call - Insert Row] action in Continue_Button widget.
  UserRow? withoutImage;
  // Stores action output result for [Backend Call - Insert Row] action in Back_Button widget.
  UserRow? skipAction;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
