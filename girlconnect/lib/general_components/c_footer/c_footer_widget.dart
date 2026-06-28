import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'c_footer_model.dart';
export 'c_footer_model.dart';

class CFooterWidget extends StatefulWidget {
  const CFooterWidget({super.key});

  @override
  State<CFooterWidget> createState() => _CFooterWidgetState();
}

class _CFooterWidgetState extends State<CFooterWidget> {
  late CFooterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CFooterModel());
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
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25.0),
            topRight: Radius.circular(25.0),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                icon: Icon(
                  Icons.line_weight,
                  color: Color(0xFF2F6B3F),
                  size: 24.0,
                ),
                onPressed: () async {
                  context.pushNamed(HomepageWidget.routeName);
                },
              ),
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                icon: Icon(
                  Icons.groups_2,
                  color: Color(0xFF1C6A2D),
                  size: 24.0,
                ),
                onPressed: () async {
                  context.pushNamed(ActivitiesAllWidget.routeName);
                },
              ),
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                icon: Icon(
                  Icons.email,
                  color: Color(0xFF1C6A2D),
                  size: 24.0,
                ),
                onPressed: () async {
                  context.pushNamed(CCPostViewAllWidget.routeName);
                },
              ),
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                icon: Icon(
                  Icons.person,
                  color: Color(0xFF1C6A2D),
                  size: 24.0,
                ),
                onPressed: () async {
                  context.pushNamed(ProfileViewWidget.routeName);
                },
              ),
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                icon: FaIcon(
                  FontAwesomeIcons.star,
                  color: Color(0xFF1C6A2D),
                  size: 24.0,
                ),
                onPressed: () async {
                  context.pushNamed(ChatAIWidget.routeName);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
