import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'intropage1_model.dart';
export 'intropage1_model.dart';

class Intropage1Widget extends StatefulWidget {
  const Intropage1Widget({super.key});

  static String routeName = 'Intropage_1';
  static String routePath = '/intropage1';

  @override
  State<Intropage1Widget> createState() => _Intropage1WidgetState();
}

class _Intropage1WidgetState extends State<Intropage1Widget> {
  late Intropage1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Intropage1Model());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      context.pushNamed(
        IntroPage2Widget.routeName,
        extra: <String, dynamic>{
          '__transition_info__': TransitionInfo(
            hasTransition: true,
            transitionType: PageTransitionType.fade,
          ),
        },
      );
    });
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
        backgroundColor: Color(0xDAFDFDFD),
        body: SafeArea(
          top: true,
          child: Lottie.asset(
            'assets/jsons/1226.mp4.lottie.json',
            width: 529.0,
            height: 894.0,
            fit: BoxFit.fill,
            repeat: false,
            animate: true,
          ),
        ),
      ),
    );
  }
}
