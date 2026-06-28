import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chat_bubble2_model.dart';
export 'chat_bubble2_model.dart';

class ChatBubble2Widget extends StatefulWidget {
  const ChatBubble2Widget({
    super.key,
    bool? isUser,
    String? initials,
    String? message,
  })  : this.isUser = isUser ?? true,
        this.initials = initials ?? '',
        this.message = message ??
            'Hi! I\'m looking for some advice on connecting with others.';

  final bool isUser;
  final String initials;
  final String message;

  @override
  State<ChatBubble2Widget> createState() => _ChatBubble2WidgetState();
}

class _ChatBubble2WidgetState extends State<ChatBubble2Widget> {
  late ChatBubble2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatBubble2Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (valueOrDefault<bool>(
          valueOrDefault<bool>(
            widget!.isUser,
            true,
          )
              ? false
              : true,
          false,
        ))
          Container(
            width: 32.0,
            height: 32.0,
            decoration: BoxDecoration(
              color: Color(0xFF0D530E),
              borderRadius: BorderRadius.circular(9999.0),
              shape: BoxShape.rectangle,
            ),
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Text(
              widget!.initials,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: Color(0xFFFBF5DD),
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    lineHeight: 1.4,
                  ),
            ),
          ),
        Container(
          constraints: BoxConstraints(
            maxWidth: 260.0,
          ),
          decoration: BoxDecoration(
            color: valueOrDefault<Color>(
              valueOrDefault<bool>(
                widget!.isUser,
                true,
              )
                  ? Color(0xFF306D29)
                  : Color(0xFF7FB77E),
              Color(0xFF306D29),
            ),
            borderRadius: BorderRadius.circular(20.0),
            shape: BoxShape.rectangle,
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
            child: Container(
              child: Text(
                valueOrDefault<String>(
                  widget!.message,
                  'Hi! I\'m looking for some advice on connecting with others.',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: Color(0xFFFBF5DD),
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      lineHeight: 1.4,
                    ),
              ),
            ),
          ),
        ),
      ].divide(SizedBox(width: 8.0)),
    );
  }
}
