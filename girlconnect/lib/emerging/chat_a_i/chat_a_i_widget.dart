import '/components/faq_card_widget.dart';
import '/emerging/chat_bubble2/chat_bubble2_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chat_a_i_model.dart';
import '/emerging/gemini_service.dart';
export 'chat_a_i_model.dart';

/// Design a mobile chat interface template for a customer support or contact
/// chat, featuring an iOS-style status bar at the top, a header bar with a
/// back arrow icon, a placeholder contact name with a small online-status dot
/// beside it, a status subtitle beneath the name, and a circular profile
/// photo on the right, followed by a chat body containing a centered
/// timestamp pill divider, a right-aligned user message bubble, a
/// left-aligned bot message bubble with a small circular initials avatar
/// beside it, a "See all recommendations" text link beneath the bot message,
/// and an embedded "FAQ?" card containing a pill-shaped button question with
/// a second card partially visible at the edge to indicate horizontal
/// scrolling, plus a bottom input bar with a circular "+" attachment icon, a
/// rounded text field with placeholder "Enter your message," and a circular
/// send button with an arrow icon, using rounded corners and pill shapes
/// throughout for bubbles, buttons, and the input field; for the color
/// scheme, use #E7E1B1 (muted khaki) for the header and bottom input bar
/// backgrounds, #FBF5DD (cream) for the main chat background, #0D530E (deep
/// forest green) for the contact name text and avatar/initials bubble,
/// #2F6B3F (deep green) for the online status dot and FAQ pill button,
/// #306D29 (forest green) for the user message bubble, send button, and link
/// text, #7FB77E (sage green) for the bot message bubble and FAQ card
/// background, #F7C85C (warm gold) for the attachment icon circle, and
/// #FFF6C0 (pale cream-yellow) for the input field fill
class ChatAIWidget extends StatefulWidget {
  const ChatAIWidget({super.key});

  static String routeName = 'ChatAI';
  static String routePath = '/chatAI';

  @override
  State<ChatAIWidget> createState() => _ChatAIWidgetState();
}

class _ChatAIWidgetState extends State<ChatAIWidget> {
  late ChatAIModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatAIModel());
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_model.scrollController != null && _model.scrollController!.hasClients) {
        _model.scrollController!.animateTo(
          _model.scrollController!.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage([String? directText]) async {
    final text = directText ?? _model.textController?.text.trim();
    if (text == null || text.isEmpty) return;

    if (directText == null) {
      _model.textController?.clear();
    }

    setState(() {
      _model.messages.add({'role': 'user', 'text': text});
      _model.isLoading = true;
    });
    _scrollToBottom();

    // Call Gemini API
    final response = await GeminiService.getChatResponse(_model.messages);

    setState(() {
      _model.messages.add({'role': 'model', 'text': response});
      _model.isLoading = false;
    });
    _scrollToBottom();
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
        backgroundColor: Color(0xFFFBF5DD),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFE7E1B1),
                shape: BoxShape.rectangle,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 48.0, 16.0, 16.0),
                    child: Container(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              FlutterFlowIconButton(
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                fillColor: Colors.transparent,
                                icon: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Color(0xFF0D530E),
                                  size: 20.0,
                                ),
                                onPressed: () async {
                                  context.pushNamed(HomepageWidget.routeName);
                                },
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        FFLocalizations.of(context).getText(
                                          'v6gp8i5a' /* GESPIE */,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              font: GoogleFonts.interTight(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF0D530E),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                              lineHeight: 1.4,
                                            ),
                                      ),
                                      Container(
                                        width: 8.0,
                                        height: 8.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFF2F6B3F),
                                          borderRadius:
                                              BorderRadius.circular(9999.0),
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 4.0)),
                                  ),
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '3f2pjigt' /* Always here to help */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: Color(0xB30D530E),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                            ].divide(SizedBox(width: 16.0)),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20.0),
                            child: Image.asset(
                              'assets/images/support%20representative',
                              width: 40.0,
                              height: 40.0,
                              fit: BoxFit.cover,
                              alignment: Alignment(0.0, 0.0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 1.0,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.rectangle,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                child: SingleChildScrollView(
                  controller: _model.scrollController,
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Container(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Container(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE7E1B1),
                                    borderRadius: BorderRadius.circular(9999.0),
                                    shape: BoxShape.rectangle,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        24.0, 4.0, 24.0, 4.0),
                                    child: Container(
                                      child: Text(
                                        'GESPIE AI Assistant',
                                        style: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight: FontWeight.bold,
                                              ),
                                              color: Color(0xFF0D530E),
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // Dynamic messages rendering
                              ..._model.messages.map((msg) {
                                final isUser = msg['role'] == 'user';
                                return Align(
                                  alignment: isUser
                                      ? AlignmentDirectional(1.0, 0.0)
                                      : AlignmentDirectional(-1.0, 0.0),
                                  child: ChatBubble2Widget(
                                    isUser: isUser,
                                    initials: isUser ? '' : 'GC',
                                    message: msg['text'] ?? '',
                                  ),
                                );
                              }).toList(),
                              // Typing indicator
                              if (_model.isLoading)
                                Align(
                                  alignment: AlignmentDirectional(-1.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 32.0,
                                          height: 32.0,
                                          decoration: BoxDecoration(
                                            color: Color(0xFF0D530E),
                                            borderRadius: BorderRadius.circular(9999.0),
                                          ),
                                          alignment: AlignmentDirectional(0.0, 0.0),
                                          child: Text(
                                            'GC',
                                            style: TextStyle(
                                              color: Color(0xFFFBF5DD),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12.0,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 8.0),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                                          decoration: BoxDecoration(
                                            color: Color(0xFF7FB77E),
                                            borderRadius: BorderRadius.circular(20.0),
                                          ),
                                          child: Text(
                                            'GESPIE is typing...',
                                            style: TextStyle(
                                              color: Color(0xFFFBF5DD),
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ].divide(SizedBox(height: 24.0)),
                          ),
                        ),
                      ),
                      if (_model.messages.length <= 1)
                        Container(
                          width: double.infinity,
                          height: 200.0,
                          child: CarouselSlider(
                          items: [
                            GestureDetector(
                              onTap: () => _sendMessage("How do I earn badges?"),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 60.0),
                                child: wrapWithModel(
                                  model: _model.faqCardModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: FaqCardWidget(
                                    question: 'How do I earn badges?',
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _sendMessage("What is the Eight-Point Challenge?"),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 60.0),
                                child: wrapWithModel(
                                  model: _model.faqCardModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: FaqCardWidget(
                                    question: 'What is the Eight-Point Challenge?',
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _sendMessage("How do I record my service hours?"),
                              child: Container(
                                margin: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 60.0),
                                padding: EdgeInsets.all(12.0),
                                decoration: BoxDecoration(
                                  color: Color(0xFF7FB77E),
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "How do I record my service hours?",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFFFBF5DD),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                          carouselController: _model.carouselController ??=
                              CarouselSliderController(),
                          options: CarouselOptions(
                            initialPage: 1,
                            viewportFraction: 0.5,
                            disableCenter: true,
                            enlargeCenterPage: true,
                            enlargeFactor: 0.25,
                            enableInfiniteScroll: true,
                            scrollDirection: Axis.horizontal,
                            autoPlay: false,
                            onPageChanged: (index, _) =>
                                _model.carouselCurrentIndex = index,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFFE7E1B1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.0),
                  topRight: Radius.circular(24.0),
                ),
                shape: BoxShape.rectangle,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 32.0),
                child: Container(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 40.0,
                        height: 40.0,
                        decoration: BoxDecoration(
                          color: Color(0xFFF7C85C),
                          borderRadius: BorderRadius.circular(9999.0),
                          shape: BoxShape.rectangle,
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Icon(
                          Icons.add_rounded,
                          color: Color(0xFF0D530E),
                          size: 24.0,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Container(
                          height: 48.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFFFF6C0),
                            borderRadius: BorderRadius.circular(9999.0),
                            shape: BoxShape.rectangle,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                24.0, 0.0, 24.0, 0.0),
                            child: TextFormField(
                              controller: _model.textController,
                              focusNode: _model.textFieldFocusNode,
                              autofocus: false,
                              obscureText: false,
                              decoration: InputDecoration(
                                hintText: 'Enter your message...',
                                hintStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(),
                                      color: Color(0x660D530E),
                                    ),
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                focusedErrorBorder: InputBorder.none,
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(),
                                    color: Color(0xFF0D530E),
                                  ),
                              onFieldSubmitted: (_) => _sendMessage(),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _sendMessage(),
                        child: Container(
                          width: 40.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                            color: Color(0xFF306D29),
                            borderRadius: BorderRadius.circular(9999.0),
                            shape: BoxShape.rectangle,
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Icon(
                            Icons.arrow_upward_rounded,
                            color: Color(0xFFFBF5DD),
                            size: 20.0,
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 16.0)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
