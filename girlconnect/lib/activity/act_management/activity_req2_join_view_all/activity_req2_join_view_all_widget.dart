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
import 'activity_req2_join_view_all_model.dart';
export 'activity_req2_join_view_all_model.dart';

class ActivityReq2JoinViewAllWidget extends StatefulWidget {
  const ActivityReq2JoinViewAllWidget({
    super.key,
    required this.actIDref,
  });

  final ActivityRow? actIDref;

  @override
  State<ActivityReq2JoinViewAllWidget> createState() =>
      _ActivityReq2JoinViewAllWidgetState();
}

class _ActivityReq2JoinViewAllWidgetState
    extends State<ActivityReq2JoinViewAllWidget> {
  late ActivityReq2JoinViewAllModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActivityReq2JoinViewAllModel());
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
                        '2a9gikwx' /* Activity User Requests */,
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
                FutureBuilder<List<ActivityReq2JoinRow>>(
                  future: (_model.requestCompleter ??=
                          Completer<List<ActivityReq2JoinRow>>()
                            ..complete(ActivityReq2JoinTable().queryRows(
                              queryFn: (q) => q.eqOrNull(
                                'activity_idRef',
                                widget!.actIDref?.actId,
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
                    List<ActivityReq2JoinRow> listViewActivityReq2JoinRowList =
                        snapshot.data!;

                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      primary: false,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: listViewActivityReq2JoinRowList.length,
                      itemBuilder: (context, listViewIndex) {
                        final listViewActivityReq2JoinRow =
                            listViewActivityReq2JoinRowList[listViewIndex];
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
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  FutureBuilder<List<UserRow>>(
                                    future: UserTable().querySingleRow(
                                      queryFn: (q) => q.eqOrNull(
                                        'user_id',
                                        listViewActivityReq2JoinRow.userIdRef,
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
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      List<UserRow> rowUserRowList =
                                          snapshot.data!;

                                      final rowUserRow =
                                          rowUserRowList.isNotEmpty
                                              ? rowUserRowList.first
                                              : null;

                                      return Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Stack(
                                                children: [
                                                  if (rowUserRow?.userImgLink !=
                                                          null &&
                                                      rowUserRow?.userImgLink !=
                                                          '')
                                                    Container(
                                                      width: 50.0,
                                                      height: 50.0,
                                                      clipBehavior:
                                                          Clip.antiAlias,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Image.network(
                                                        rowUserRow!
                                                            .userImgLink!,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  if (rowUserRow?.userImgLink ==
                                                          null ||
                                                      rowUserRow?.userImgLink ==
                                                          '')
                                                    Container(
                                                      width: 50.0,
                                                      height: 50.0,
                                                      clipBehavior:
                                                          Clip.antiAlias,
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
                                                    valueOrDefault<String>(
                                                      rowUserRow?.userName,
                                                      'user_name',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleLarge
                                                        .override(
                                                          font: GoogleFonts
                                                              .interTight(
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
                                                    valueOrDefault<String>(
                                                      rowUserRow?.userEmail,
                                                      'user_email',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                            children: [
                                              if (widget!
                                                      .actIDref?.listOfUsersId
                                                      ?.contains(
                                                          rowUserRow?.userId) ==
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
                                                    await ActivityReq2JoinTable()
                                                        .delete(
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'user_idRef',
                                                        rowUserRow?.userId,
                                                      ),
                                                    );
                                                    _model.updatedRemoveListToJoinRemoveAction =
                                                        await actions
                                                            .removeUserToTheList(
                                                      widget!.actIDref!
                                                          .req2joinListOfUsersId
                                                          .toList(),
                                                      listViewActivityReq2JoinRow
                                                          .userIdRef!,
                                                    );
                                                    await ActivityTable()
                                                        .update(
                                                      data: {
                                                        'req2join_list_ofUsersId':
                                                            _model
                                                                .updatedRemoveListToJoinRemoveAction,
                                                      },
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'act_id',
                                                        widget!.actIDref?.actId,
                                                      ),
                                                    );
                                                    safeSetState(() => _model
                                                            .requestCompleter =
                                                        null);
                                                    await _model
                                                        .waitForRequestCompleted();

                                                    safeSetState(() {});
                                                  },
                                                ),
                                              if (widget!
                                                      .actIDref?.listOfUsersId
                                                      ?.contains(
                                                          rowUserRow?.userId) ==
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
                                                    _model.updatedRemoveListToJoinAddAction =
                                                        await actions
                                                            .removeUserToTheList(
                                                      widget!.actIDref!
                                                          .req2joinListOfUsersId
                                                          .toList(),
                                                      listViewActivityReq2JoinRow
                                                          .userIdRef!,
                                                    );
                                                    _model.updatedAddListToJoin =
                                                        await actions
                                                            .addUserToTheList(
                                                      widget!.actIDref!
                                                          .listOfUsersId
                                                          .toList(),
                                                      listViewActivityReq2JoinRow
                                                          .userIdRef!,
                                                    );
                                                    await ActivityTable()
                                                        .update(
                                                      data: {
                                                        'list_ofUsersId': _model
                                                            .updatedAddListToJoin,
                                                        'req2join_list_ofUsersId':
                                                            _model
                                                                .updatedRemoveListToJoinRemoveAction,
                                                      },
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'act_id',
                                                        widget!.actIDref?.actId,
                                                      ),
                                                    );
                                                    await ActivityReq2JoinTable()
                                                        .delete(
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'user_idRef',
                                                        rowUserRow?.userId,
                                                      ),
                                                    );
                                                    safeSetState(() => _model
                                                            .requestCompleter =
                                                        null);

                                                    safeSetState(() {});
                                                  },
                                                ),
                                            ],
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                  Divider(
                                    thickness: 2.0,
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                  ),
                                  if (listViewActivityReq2JoinRow
                                              .documentLink !=
                                          null &&
                                      listViewActivityReq2JoinRow
                                              .documentLink !=
                                          '')
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.network(
                                        listViewActivityReq2JoinRow
                                            .documentLink!,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                ].divide(SizedBox(height: 10.0)),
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
