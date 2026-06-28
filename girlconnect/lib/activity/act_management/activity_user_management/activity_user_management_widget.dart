import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'activity_user_management_model.dart';
export 'activity_user_management_model.dart';

class ActivityUserManagementWidget extends StatefulWidget {
  const ActivityUserManagementWidget({
    super.key,
    required this.actIDref,
  });

  final ActivityRow? actIDref;

  @override
  State<ActivityUserManagementWidget> createState() =>
      _ActivityUserManagementWidgetState();
}

class _ActivityUserManagementWidgetState
    extends State<ActivityUserManagementWidget> {
  late ActivityUserManagementModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActivityUserManagementModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        width: double.infinity,
        height: 500.0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25.0),
            topRight: Radius.circular(25.0),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'by9vsw0k' /* Activity User Management */,
                      ),
                      style: FlutterFlowTheme.of(context).titleLarge.override(
                            font: GoogleFonts.interTight(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleLarge
                                .fontStyle,
                          ),
                    ),
                    FlutterFlowIconButton(
                      borderRadius: 8.0,
                      buttonSize: 40.0,
                      fillColor: Color(0xFF2F6B3F),
                      icon: Icon(
                        Icons.close_outlined,
                        color: FlutterFlowTheme.of(context).info,
                        size: 24.0,
                      ),
                      onPressed: () async {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
                Divider(
                  thickness: 2.0,
                  color: FlutterFlowTheme.of(context).alternate,
                ),
                FutureBuilder<List<UserRow>>(
                  future:
                      (_model.requestCompleter ??= Completer<List<UserRow>>()
                            ..complete(UserTable().queryRows(
                              queryFn: (q) => q.neqOrNull(
                                'user_id',
                                widget!.actIDref?.troopLeaderIdRef,
                              ),
                            )))
                          .future,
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
                    List<UserRow> listViewUserRowList = snapshot.data!;

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      primary: false,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: listViewUserRowList.length,
                      itemBuilder: (context, listViewIndex) {
                        final listViewUserRow =
                            listViewUserRowList[listViewIndex];
                        return Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 15.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.0),
                              border: Border.all(
                                color: Colors.black,
                              ),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Padding(
                              padding: EdgeInsets.all(15.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Stack(
                                        children: [
                                          if (listViewUserRow.userImgLink !=
                                                  null &&
                                              listViewUserRow.userImgLink != '')
                                            Container(
                                              width: 50.0,
                                              height: 50.0,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                              ),
                                              child: Image.network(
                                                listViewUserRow.userImgLink!,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          if (listViewUserRow.userImgLink ==
                                                  null ||
                                              listViewUserRow.userImgLink == '')
                                            Container(
                                              width: 50.0,
                                              height: 50.0,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                              ),
                                              child: Image.asset(
                                                'assets/images/6165519029532474569.png',
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            listViewUserRow.userName!,
                                            style: FlutterFlowTheme.of(context)
                                                .titleLarge
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                          Text(
                                            listViewUserRow.userEmail,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ].divide(SizedBox(height: 5.0)),
                                      ),
                                    ].divide(SizedBox(width: 5.0)),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      if (widget!.actIDref?.listOfUsersId
                                              ?.contains(
                                                  listViewUserRow.userId) ==
                                          true)
                                        FlutterFlowIconButton(
                                          borderRadius: 8.0,
                                          buttonSize: 40.0,
                                          fillColor: Color(0xFFF2B50B),
                                          icon: Icon(
                                            Icons.exit_to_app,
                                            color: Colors.black,
                                            size: 24.0,
                                          ),
                                          onPressed: () async {
                                            _model.updatedRemoveList =
                                                await actions
                                                    .removeUserToTheList(
                                              widget!.actIDref!.listOfUsersId
                                                  .toList(),
                                              listViewUserRow.userId!,
                                            );
                                            await ActivityTable().update(
                                              data: {
                                                'list_ofUsersId':
                                                    _model.updatedRemoveList,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'act_id',
                                                widget!.actIDref?.actId,
                                              ),
                                            );
                                            safeSetState(() =>
                                                _model.requestCompleter = null);

                                            safeSetState(() {});
                                          },
                                        ),
                                      if (widget!.actIDref?.listOfUsersId
                                              ?.contains(
                                                  listViewUserRow.userId) ==
                                          false)
                                        FlutterFlowIconButton(
                                          borderRadius: 8.0,
                                          buttonSize: 40.0,
                                          fillColor: Color(0xFF25671E),
                                          icon: Icon(
                                            Icons.add,
                                            color: Colors.black,
                                            size: 24.0,
                                          ),
                                          onPressed: () async {
                                            _model.updatedAddList =
                                                await actions.addUserToTheList(
                                              widget!.actIDref!.listOfUsersId
                                                  .toList(),
                                              listViewUserRow.userId!,
                                            );
                                            await ActivityTable().update(
                                              data: {
                                                'list_ofUsersId':
                                                    _model.updatedAddList,
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'act_id',
                                                widget!.actIDref?.actId,
                                              ),
                                            );
                                            safeSetState(() =>
                                                _model.requestCompleter = null);

                                            safeSetState(() {});
                                          },
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ].divide(SizedBox(height: 15.0)).around(SizedBox(height: 15.0)),
            ),
          ),
        ),
      ),
    );
  }
}
