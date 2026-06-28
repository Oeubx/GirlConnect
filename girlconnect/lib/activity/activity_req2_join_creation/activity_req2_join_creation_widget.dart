import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'activity_req2_join_creation_model.dart';
export 'activity_req2_join_creation_model.dart';

class ActivityReq2JoinCreationWidget extends StatefulWidget {
  const ActivityReq2JoinCreationWidget({
    super.key,
    required this.activityIDref,
  });

  final ActivityRow? activityIDref;

  static String routeName = 'Activity_Req2Join_Creation';
  static String routePath = '/activityReq2JoinCreation';

  @override
  State<ActivityReq2JoinCreationWidget> createState() =>
      _ActivityReq2JoinCreationWidgetState();
}

class _ActivityReq2JoinCreationWidgetState
    extends State<ActivityReq2JoinCreationWidget> {
  late ActivityReq2JoinCreationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActivityReq2JoinCreationModel());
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
            context.safePop();
          },
          child: Icon(
            Icons.chevron_left_rounded,
            color: Color(0xFF0F1113),
            size: 32.0,
          ),
        ),
        title: Text(
          FFLocalizations.of(context).getText(
            'dvjnx3w1' /* Activity Request to Join */,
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
        child: FutureBuilder<List<ActivityReq2JoinRow>>(
          future: ActivityReq2JoinTable().querySingleRow(
            queryFn: (q) => q.eqOrNull(
              'activity_idRef',
              widget!.activityIDref?.actId,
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
            List<ActivityReq2JoinRow> columnMainContentActivityReq2JoinRowList =
                snapshot.data!;

            final columnMainContentActivityReq2JoinRow =
                columnMainContentActivityReq2JoinRowList.isNotEmpty
                    ? columnMainContentActivityReq2JoinRowList.first
                    : null;

            return Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Text(
                        FFLocalizations.of(context).getText(
                          '17lvlwjg' /* Authentication */,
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
                    Stack(
                      children: [
                        if ((_model.uploadedLocalFile_uploadedReqToJoinDocument ==
                                    null ||
                                (_model.uploadedLocalFile_uploadedReqToJoinDocument
                                        .bytes?.isEmpty ??
                                    true)) &&
                            (columnMainContentActivityReq2JoinRow
                                        ?.documentLink ==
                                    null ||
                                columnMainContentActivityReq2JoinRow
                                        ?.documentLink ==
                                    ''))
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Image.asset(
                              'assets/images/unnamed-file-2.jpg',
                              fit: BoxFit.cover,
                            ),
                          ),
                        if (columnMainContentActivityReq2JoinRow
                                    ?.documentLink !=
                                null &&
                            columnMainContentActivityReq2JoinRow
                                    ?.documentLink !=
                                '')
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Image.network(
                              columnMainContentActivityReq2JoinRow!
                                  .documentLink!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        if (_model.uploadedLocalFile_uploadedReqToJoinDocument !=
                                null &&
                            (_model.uploadedLocalFile_uploadedReqToJoinDocument
                                    .bytes?.isNotEmpty ??
                                false))
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Image.memory(
                              _model.uploadedLocalFile_uploadedReqToJoinDocument
                                      .bytes ??
                                  Uint8List.fromList([]),
                              fit: BoxFit.cover,
                            ),
                          ),
                      ],
                    ),
                    RichText(
                      textScaler: MediaQuery.of(context).textScaler,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: FFLocalizations.of(context).getText(
                              'mlzlmwov' /* Upload a documentation to join... */,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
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
                          TextSpan(
                            text: valueOrDefault<String>(
                              widget!.activityIDref?.actName,
                              'act_name',
                            ),
                            style: TextStyle(),
                          )
                        ],
                        style:
                            FlutterFlowTheme.of(context).titleMedium.override(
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
                      textAlign: TextAlign.center,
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
                          .isDataUploading_uploadedReqToJoinDocument = true);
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
                        _model.isDataUploading_uploadedReqToJoinDocument =
                            false;
                      }
                      if (selectedUploadedFiles.length ==
                          selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadedReqToJoinDocument =
                              selectedUploadedFiles.first;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Successfully Uploaded. Please Click Confirm',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                        duration: Duration(milliseconds: 4000),
                        backgroundColor: FlutterFlowTheme.of(context).secondary,
                      ),
                    );
                  },
                  text: FFLocalizations.of(context).getText(
                    '5vtlskm7' /* Upload */,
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
                              .isDataUploading_uploadedReqToJoinDocumentToStorage =
                          true);
                      var selectedUploadedFiles = <FFUploadedFile>[];
                      var selectedMedia = <SelectedFile>[];
                      var downloadUrls = <String>[];
                      try {
                        selectedUploadedFiles = _model
                                .uploadedLocalFile_uploadedReqToJoinDocument
                                .bytes!
                                .isNotEmpty
                            ? [
                                _model
                                    .uploadedLocalFile_uploadedReqToJoinDocument
                              ]
                            : <FFUploadedFile>[];
                        selectedMedia = selectedFilesFromUploadedFiles(
                          selectedUploadedFiles,
                          storageFolderPath: 'Default',
                        );
                        downloadUrls = await uploadSupabaseStorageFiles(
                          bucketName: 'Act_ReqToJoin_Documents',
                          selectedFiles: selectedMedia,
                        );
                      } finally {
                        _model.isDataUploading_uploadedReqToJoinDocumentToStorage =
                            false;
                      }
                      if (selectedUploadedFiles.length ==
                              selectedMedia.length &&
                          downloadUrls.length == selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadedReqToJoinDocumentToStorage =
                              selectedUploadedFiles.first;
                          _model.uploadedFileUrl_uploadedReqToJoinDocumentToStorage =
                              downloadUrls.first;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }

                    await ActivityReq2JoinTable().insert({
                      'activity_idRef': widget!.activityIDref?.actId,
                      'user_idRef': currentUserUid,
                      'document_link': _model
                          .uploadedFileUrl_uploadedReqToJoinDocumentToStorage,
                      'isApproved': false,
                    });
                    _model.authUserAddedToListToJoin =
                        await actions.addUserToTheList(
                      widget!.activityIDref!.req2joinListOfUsersId.toList(),
                      currentUserUid,
                    );
                    await ActivityTable().update(
                      data: {
                        'req2join_list_ofUsersId':
                            _model.authUserAddedToListToJoin,
                      },
                      matchingRows: (rows) => rows.eqOrNull(
                        'act_id',
                        widget!.activityIDref?.actId,
                      ),
                    );

                    context.goNamed(ActivitiesAllWidget.routeName);

                    safeSetState(() {});
                  },
                  text: FFLocalizations.of(context).getText(
                    '3jl1b4xi' /* Confirm */,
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
