import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'profile_verify_g_s_model.dart';
export 'profile_verify_g_s_model.dart';

class ProfileVerifyGSWidget extends StatefulWidget {
  const ProfileVerifyGSWidget({super.key});

  static String routeName = 'Profile_VerifyGS';
  static String routePath = '/profileVerifyGS';

  @override
  State<ProfileVerifyGSWidget> createState() => _ProfileVerifyGSWidgetState();
}

class _ProfileVerifyGSWidgetState extends State<ProfileVerifyGSWidget> {
  late ProfileVerifyGSModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileVerifyGSModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            context.pushNamed(HomepageWidget.routeName);
          },
          child: Icon(
            Icons.chevron_left_rounded,
            color: Color(0xFF0F1113),
            size: 32.0,
          ),
        ),
        title: Text(
          FFLocalizations.of(context).getText(
            'yd41qmea' /* Verify that you're a GirlScout */,
          ),
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                font: GoogleFonts.outfit(
                  fontWeight: FontWeight.w500,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
                color: Color(0xFF0F1113),
                fontSize: 20.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.w500,
                fontStyle:
                    FlutterFlowTheme.of(context).headlineMedium.fontStyle,
              ),
        ),
        actions: [],
        centerTitle: false,
        elevation: 0.0,
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
        child: FutureBuilder<List<UserDetailsRow>>(
          future: UserDetailsTable().querySingleRow(
            queryFn: (q) => q.eqOrNull(
              'user_idRef',
              currentUserUid,
            ),
          ),
          builder: (context, snapshot) {
            // Customize what your widget looks like when it's loading.
            if (!snapshot.hasData) {
              return Center(
                child: SizedBox(
                  width: 50.0,
                  height: 50.0,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      FlutterFlowTheme.of(context).primary,
                    ),
                  ),
                ),
              );
            }
            List<UserDetailsRow> columnMainContentUserDetailsRowList =
                snapshot.data!;

            final columnMainContentUserDetailsRow =
                columnMainContentUserDetailsRowList.isNotEmpty
                    ? columnMainContentUserDetailsRowList.first
                    : null;

            return Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    if ((_model.uploadedLocalFile_uploadedGSidentification ==
                                null ||
                            (_model.uploadedLocalFile_uploadedGSidentification
                                    .bytes?.isEmpty ??
                                true)) &&
                        (columnMainContentUserDetailsRow
                                    ?.gsVerificationImgLink ==
                                null ||
                            columnMainContentUserDetailsRow
                                    ?.gsVerificationImgLink ==
                                ''))
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Image.asset(
                          'assets/images/unnamed-file-2.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    if (columnMainContentUserDetailsRow
                                ?.gsVerificationImgLink !=
                            null &&
                        columnMainContentUserDetailsRow
                                ?.gsVerificationImgLink !=
                            '')
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Image.network(
                          columnMainContentUserDetailsRow!
                              .gsVerificationImgLink!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    if (_model.uploadedLocalFile_uploadedGSidentification !=
                            null &&
                        (_model.uploadedLocalFile_uploadedGSidentification.bytes
                                ?.isNotEmpty ??
                            false))
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.0),
                        child: Image.memory(
                          _model.uploadedLocalFile_uploadedGSidentification
                                  .bytes ??
                              Uint8List.fromList([]),
                          fit: BoxFit.cover,
                        ),
                      ),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          '6ccr9k5z' /* Authentication */,
                        ),
                        style: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .override(
                              font: GoogleFonts.outfit(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF0F1113),
                              fontSize: 24.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                    Text(
                      FFLocalizations.of(context).getText(
                        '9tl7p8mz' /* Upload an Image of your GirlSc... */,
                      ),
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.outfit(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF1B4D19),
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                    ),
                  ].divide(SizedBox(height: 5.0)),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    final selectedMedia =
                        await selectMediaWithSourceBottomSheet(
                      context: context,
                      allowPhoto: true,
                    );
                    if (selectedMedia != null &&
                        selectedMedia.every((m) =>
                            validateFileFormat(m.storagePath, context))) {
                      safeSetState(() => _model
                          .isDataUploading_uploadedGSidentification = true);
                      var selectedUploadedFiles = <FFUploadedFile>[];

                      try {
                        selectedUploadedFiles = selectedMedia
                            .map((m) => FFUploadedFile(
                                  name: m.storagePath.split('/').last,
                                  bytes: m.bytes,
                                  height: m.dimensions?.height,
                                  width: m.dimensions?.width,
                                  blurHash: m.blurHash,
                                  originalFilename: m.originalFilename,
                                ))
                            .toList();
                      } finally {
                        _model.isDataUploading_uploadedGSidentification = false;
                      }
                      if (selectedUploadedFiles.length ==
                          selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadedGSidentification =
                              selectedUploadedFiles.first;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }
                  },
                  text: FFLocalizations.of(context).getText(
                    '0o7nb94d' /* Upload */,
                  ),
                  icon: Icon(
                    Icons.upload_sharp,
                    size: 25.0,
                  ),
                  options: FFButtonOptions(
                    width: 300.0,
                    height: 60.0,
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: FlutterFlowTheme.of(context).tertiary,
                    textStyle:
                        FlutterFlowTheme.of(context).headlineSmall.override(
                              font: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                              color: Colors.black,
                              fontSize: 20.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .headlineSmall
                                  .fontStyle,
                            ),
                    elevation: 3.0,
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(40.0),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    {
                      safeSetState(() => _model
                              .isDataUploading_uploadedGSidentificationToStorage =
                          true);
                      var selectedUploadedFiles = <FFUploadedFile>[];
                      var selectedMedia = <SelectedFile>[];
                      var downloadUrls = <String>[];
                      try {
                        selectedUploadedFiles = _model
                                .uploadedLocalFile_uploadedGSidentification
                                .bytes!
                                .isNotEmpty
                            ? [
                                _model
                                    .uploadedLocalFile_uploadedGSidentification
                              ]
                            : <FFUploadedFile>[];
                        selectedMedia = selectedFilesFromUploadedFiles(
                          selectedUploadedFiles,
                          storageFolderPath: 'User_GS_Verification',
                        );
                        downloadUrls = await uploadSupabaseStorageFiles(
                          bucketName: 'User_Bucket',
                          selectedFiles: selectedMedia,
                        );
                      } finally {
                        _model.isDataUploading_uploadedGSidentificationToStorage =
                            false;
                      }
                      if (selectedUploadedFiles.length ==
                              selectedMedia.length &&
                          downloadUrls.length == selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadedGSidentificationToStorage =
                              selectedUploadedFiles.first;
                          _model.uploadedFileUrl_uploadedGSidentificationToStorage =
                              downloadUrls.first;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }

                    await UserDetailsTable().update(
                      data: {
                        'gsVerification_imgLink': _model
                            .uploadedFileUrl_uploadedGSidentificationToStorage,
                      },
                      matchingRows: (rows) => rows.eqOrNull(
                        'user_idRef',
                        currentUserUid,
                      ),
                    );

                    context.goNamed(ProfileEditWidget.routeName);
                  },
                  text: FFLocalizations.of(context).getText(
                    '4jjqyuc0' /* Confirm */,
                  ),
                  options: FFButtonOptions(
                    width: 300.0,
                    height: 60.0,
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0xFF2F6B3F),
                    textStyle:
                        FlutterFlowTheme.of(context).headlineSmall.override(
                              font: GoogleFonts.outfit(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                              color: Colors.white,
                              fontSize: 20.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .headlineSmall
                                  .fontStyle,
                            ),
                    elevation: 3.0,
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(40.0),
                  ),
                ),
              ].divide(SizedBox(height: 10.0)),
            );
          },
        ),
      ),
    );
  }
}
