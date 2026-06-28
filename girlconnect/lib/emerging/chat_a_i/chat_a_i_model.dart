import '/components/faq_card_widget.dart';
import '/emerging/chat_bubble2/chat_bubble2_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'chat_a_i_widget.dart' show ChatAIWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChatAIModel extends FlutterFlowModel<ChatAIWidget> {
  ///  State fields for stateful widgets in this page.

  // Chat message list: [{'role': 'user'|'model', 'text': '...'}]
  List<Map<String, String>> messages = [];
  
  // Input fields
  TextEditingController? textController;
  FocusNode? textFieldFocusNode;
  ScrollController? scrollController;
  bool isLoading = false;

  // Model for ChatBubble.
  late ChatBubble2Model chatBubbleModel1;
  // Model for ChatBubble.
  late ChatBubble2Model chatBubbleModel2;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 1;

  // Model for FaqCard.
  late FaqCardModel faqCardModel1;
  // Model for FaqCard.
  late FaqCardModel faqCardModel2;

  @override
  void initState(BuildContext context) {
    textController = TextEditingController();
    textFieldFocusNode = FocusNode();
    scrollController = ScrollController();
    
    // Add default initial message
    messages = [
      {
        'role': 'model',
        'text': "Hello! I'm GESPIE, your AI assistant. I can help you find activities, track your badge progress, or tell you more about the Eight-Point Challenge. Ask me anything!"
      }
    ];

    chatBubbleModel1 = createModel(context, () => ChatBubble2Model());
    chatBubbleModel2 = createModel(context, () => ChatBubble2Model());
    faqCardModel1 = createModel(context, () => FaqCardModel());
    faqCardModel2 = createModel(context, () => FaqCardModel());
  }

  @override
  void dispose() {
    textController?.dispose();
    textFieldFocusNode?.dispose();
    scrollController?.dispose();

    chatBubbleModel1.dispose();
    chatBubbleModel2.dispose();
    faqCardModel1.dispose();
    faqCardModel2.dispose();
  }
}
