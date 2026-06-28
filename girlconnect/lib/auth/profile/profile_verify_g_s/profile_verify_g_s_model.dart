import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'profile_verify_g_s_widget.dart' show ProfileVerifyGSWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileVerifyGSModel extends FlutterFlowModel<ProfileVerifyGSWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadedGSidentification = false;
  FFUploadedFile uploadedLocalFile_uploadedGSidentification =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadedGSidentificationToStorage = false;
  FFUploadedFile uploadedLocalFile_uploadedGSidentificationToStorage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedGSidentificationToStorage = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
