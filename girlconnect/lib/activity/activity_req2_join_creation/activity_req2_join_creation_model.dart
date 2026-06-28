import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'activity_req2_join_creation_widget.dart'
    show ActivityReq2JoinCreationWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ActivityReq2JoinCreationModel
    extends FlutterFlowModel<ActivityReq2JoinCreationWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadedReqToJoinDocument = false;
  FFUploadedFile uploadedLocalFile_uploadedReqToJoinDocument =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadedReqToJoinDocumentToStorage = false;
  FFUploadedFile uploadedLocalFile_uploadedReqToJoinDocumentToStorage =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedReqToJoinDocumentToStorage = '';

  // Stores action output result for [Custom Action - addUserToTheList] action in Button_Save widget.
  List<String>? authUserAddedToListToJoin;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
