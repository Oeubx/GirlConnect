import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'c_g_s_m_s_application4_review_widget.dart'
    show CGSMSApplication4ReviewWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class CGSMSApplication4ReviewModel
    extends FlutterFlowModel<CGSMSApplication4ReviewWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadedDocument = false;
  FFUploadedFile uploadedLocalFile_uploadedDocument =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_documentBeenUploaded = false;
  FFUploadedFile uploadedLocalFile_documentBeenUploaded =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_documentBeenUploaded = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
