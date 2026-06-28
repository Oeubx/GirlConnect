import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'auth_sign_up2_model.dart';
export 'auth_sign_up2_model.dart';

class AuthSignUp2Widget extends StatefulWidget {
  const AuthSignUp2Widget({
    super.key,
    required this.authUsername,
    required this.authEmail,
    required this.authPassword,
    required this.authCPassword,
  });

  final String? authUsername;
  final String? authEmail;
  final String? authPassword;
  final String? authCPassword;

  static String routeName = 'Auth_SignUp_2';
  static String routePath = '/authSignUp2';

  @override
  State<AuthSignUp2Widget> createState() => _AuthSignUp2WidgetState();
}

class _AuthSignUp2WidgetState extends State<AuthSignUp2Widget> {
  late AuthSignUp2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthSignUp2Model());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Stack(
          alignment: AlignmentDirectional(0.0, 0.0),
          children: [
            Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: double.infinity,
                  height: 845.0,
                  decoration: BoxDecoration(
                    color: Color(0xFFECEBE4),
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    child: Lottie.asset(
                      'assets/jsons/Animation_-_1734728782944.json',
                      width: 418.0,
                      height: 180.0,
                      fit: BoxFit.contain,
                      reverse: true,
                      animate: true,
                    ),
                  ),
                ),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 350.0,
                  height: 100.0,
                  decoration: BoxDecoration(
                    color: Color(0xFFF8F4F9),
                    borderRadius: BorderRadius.circular(15.0),
                    border: Border.all(
                      color: Colors.black,
                      width: 1.0,
                    ),
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Text(
                    FFLocalizations.of(context).getText(
                      '3uwntddh' /* INFORMATION */,
                    ),
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).displayMedium.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .displayMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .displayMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontStyle,
                        ),
                  ),
                ),
                Container(
                  width: 350.0,
                  decoration: BoxDecoration(
                    color: Color(0xFFF8F4F9),
                    borderRadius: BorderRadius.circular(15.0),
                    border: Border.all(
                      color: Colors.black,
                      width: 1.0,
                    ),
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        FFLocalizations.of(context).getText(
                          't89d5lb4' /* ALMOST THERE! */,
                        ),
                        style:
                            FlutterFlowTheme.of(context).headlineLarge.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF1C1C1C),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontStyle,
                                ),
                      ),
                      Stack(
                        alignment: AlignmentDirectional(1.0, 1.0),
                        children: [
                          if (_model.uploadedLocalFile_uploadedImage != null &&
                              (_model.uploadedLocalFile_uploadedImage.bytes
                                      ?.isNotEmpty ??
                                  false))
                            Container(
                              width: 150.0,
                              height: 150.0,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: Image.memory(
                                _model.uploadedLocalFile_uploadedImage.bytes ??
                                    Uint8List.fromList([]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          if (_model.uploadedLocalFile_uploadedImage == null ||
                              (_model.uploadedLocalFile_uploadedImage.bytes
                                      ?.isEmpty ??
                                  true))
                            Container(
                              width: 150.0,
                              height: 150.0,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: Image.asset(
                                'assets/images/6165519029532474569.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          FlutterFlowIconButton(
                            borderRadius: 8.0,
                            borderWidth: 2.0,
                            buttonSize: 40.0,
                            fillColor: Color(0xFFF8F4F9),
                            icon: Icon(
                              Icons.upload_rounded,
                              color: Colors.black,
                              size: 25.0,
                            ),
                            onPressed: () async {
                              final selectedMedia =
                                  await selectMediaWithSourceBottomSheet(
                                context: context,
                                allowPhoto: true,
                              );
                              if (selectedMedia != null &&
                                  selectedMedia.every((m) => validateFileFormat(
                                      m.storagePath, context))) {
                                safeSetState(() => _model
                                    .isDataUploading_uploadedImage = true);
                                var selectedUploadedFiles = <FFUploadedFile>[];

                                try {
                                  selectedUploadedFiles = selectedMedia
                                      .map((m) => FFUploadedFile(
                                            name: m.storagePath.split('/').last,
                                            bytes: m.bytes,
                                            height: m.dimensions?.height,
                                            width: m.dimensions?.width,
                                            blurHash: m.blurHash,
                                            originalFilename:
                                                m.originalFilename,
                                          ))
                                      .toList();
                                } finally {
                                  _model.isDataUploading_uploadedImage = false;
                                }
                                if (selectedUploadedFiles.length ==
                                    selectedMedia.length) {
                                  safeSetState(() {
                                    _model.uploadedLocalFile_uploadedImage =
                                        selectedUploadedFiles.first;
                                  });
                                } else {
                                  safeSetState(() {});
                                  return;
                                }
                              }
                            },
                          ),
                        ],
                      ),
                    ]
                        .divide(SizedBox(height: 20.0))
                        .around(SizedBox(height: 20.0)),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    GoRouter.of(context).prepareAuthEvent();
                    if (widget.authPassword != widget.authCPassword) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Passwords don\'t match!',
                          ),
                        ),
                      );
                      return;
                    }

                    final user = await authManager.createAccountWithEmail(
                      context,
                      widget!.authEmail!,
                      widget!.authPassword!,
                    );
                    if (user == null) {
                      return;
                    }

                    if (_model.uploadedLocalFile_uploadedImage != null &&
                        (_model.uploadedLocalFile_uploadedImage.bytes
                                ?.isNotEmpty ??
                            false)) {
                      {
                        safeSetState(() => _model
                            .isDataUploading_uploadedImageToStorage = true);
                        var selectedUploadedFiles = <FFUploadedFile>[];
                        var selectedMedia = <SelectedFile>[];
                        var downloadUrls = <String>[];
                        try {
                          selectedUploadedFiles = _model
                                  .uploadedLocalFile_uploadedImage
                                  .bytes!
                                  .isNotEmpty
                              ? [_model.uploadedLocalFile_uploadedImage]
                              : <FFUploadedFile>[];
                          selectedMedia = selectedFilesFromUploadedFiles(
                            selectedUploadedFiles,
                            storageFolderPath: 'User_Profile_Pictures',
                          );
                          downloadUrls = await uploadSupabaseStorageFiles(
                            bucketName: 'User_Bucket',
                            selectedFiles: selectedMedia,
                          );
                        } finally {
                          _model.isDataUploading_uploadedImageToStorage = false;
                        }
                        if (selectedUploadedFiles.length ==
                                selectedMedia.length &&
                            downloadUrls.length == selectedMedia.length) {
                          safeSetState(() {
                            _model.uploadedLocalFile_uploadedImageToStorage =
                                selectedUploadedFiles.first;
                            _model.uploadedFileUrl_uploadedImageToStorage =
                                downloadUrls.first;
                          });
                        } else {
                          safeSetState(() {});
                          return;
                        }
                      }

                      _model.withImage = await UserTable().insert({
                        'user_name': widget!.authUsername,
                        'user_email': widget!.authEmail,
                        'user_imgLink':
                            _model.uploadedFileUrl_uploadedImageToStorage,
                      });
                      await UserDetailsTable().insert({
                        'user_idRef': _model.withImage?.userId,
                        'user_type': 'User',
                        'is_verified': false,
                      });
                    } else {
                      _model.withoutImage = await UserTable().insert({
                        'user_name': widget!.authUsername,
                        'user_email': widget!.authEmail,
                      });
                      await UserDetailsTable().insert({
                        'user_idRef': _model.withoutImage?.userId,
                        'user_type': 'User',
                        'is_verified': false,
                      });
                    }

                    context.goNamedAuth(
                        UserAccAuthenticationWidget.routeName, context.mounted);

                    safeSetState(() {});
                  },
                  text: FFLocalizations.of(context).getText(
                    'cdnrcq5k' /* CONTINUE */,
                  ),
                  options: FFButtonOptions(
                    width: 350.0,
                    height: 50.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0xFFDADDD8),
                    textStyle:
                        FlutterFlowTheme.of(context).titleMedium.override(
                              font: GoogleFonts.interTight(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).primaryText,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    GoRouter.of(context).prepareAuthEvent();
                    if (widget.authPassword != widget.authCPassword) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Passwords don\'t match!',
                          ),
                        ),
                      );
                      return;
                    }

                    final user = await authManager.createAccountWithEmail(
                      context,
                      widget!.authEmail!,
                      widget!.authPassword!,
                    );
                    if (user == null) {
                      return;
                    }

                    _model.skipAction = await UserTable().insert({
                      'user_name': widget!.authUsername,
                      'user_email': widget!.authEmail,
                    });
                    await UserDetailsTable().insert({
                      'user_idRef': _model.skipAction?.userId,
                      'user_type': 'User',
                      'is_verified': false,
                    });

                    context.goNamedAuth(
                        UserAccAuthenticationWidget.routeName, context.mounted);

                    safeSetState(() {});
                  },
                  text: FFLocalizations.of(context).getText(
                    '8eof8553' /* SKIP */,
                  ),
                  options: FFButtonOptions(
                    width: 350.0,
                    height: 50.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0xFFDADDD8),
                    textStyle:
                        FlutterFlowTheme.of(context).titleMedium.override(
                              font: GoogleFonts.interTight(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: Colors.black,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                ),
              ].divide(SizedBox(height: 15.0)).around(SizedBox(height: 15.0)),
            ),
          ],
        ),
      ),
    );
  }
}
