import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/backend/supabase/supabase.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? HomepageWidget() : IntroPage2Widget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? HomepageWidget() : IntroPage2Widget(),
        ),
        FFRoute(
          name: IntroPage2Widget.routeName,
          path: IntroPage2Widget.routePath,
          builder: (context, params) => IntroPage2Widget(),
        ),
        FFRoute(
          name: UserAccConfirmationWidget.routeName,
          path: UserAccConfirmationWidget.routePath,
          builder: (context, params) => UserAccConfirmationWidget(),
        ),
        FFRoute(
          name: AuthSignUp1Widget.routeName,
          path: AuthSignUp1Widget.routePath,
          builder: (context, params) => AuthSignUp1Widget(),
        ),
        FFRoute(
          name: AuthSignUp2Widget.routeName,
          path: AuthSignUp2Widget.routePath,
          builder: (context, params) => AuthSignUp2Widget(
            authUsername: params.getParam(
              'authUsername',
              ParamType.String,
            ),
            authEmail: params.getParam(
              'authEmail',
              ParamType.String,
            ),
            authPassword: params.getParam(
              'authPassword',
              ParamType.String,
            ),
            authCPassword: params.getParam(
              'authCPassword',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AuthSignInWidget.routeName,
          path: AuthSignInWidget.routePath,
          builder: (context, params) => AuthSignInWidget(),
        ),
        FFRoute(
          name: HomepageWidget.routeName,
          path: HomepageWidget.routePath,
          builder: (context, params) => HomepageWidget(),
        ),
        FFRoute(
          name: History1Widget.routeName,
          path: History1Widget.routePath,
          builder: (context, params) => History1Widget(),
        ),
        FFRoute(
          name: History2Widget.routeName,
          path: History2Widget.routePath,
          builder: (context, params) => History2Widget(),
        ),
        FFRoute(
          name: SAboutSDGWidget.routeName,
          path: SAboutSDGWidget.routePath,
          builder: (context, params) => SAboutSDGWidget(),
        ),
        FFRoute(
          name: CalendarsWidget.routeName,
          path: CalendarsWidget.routePath,
          builder: (context, params) => CalendarsWidget(),
        ),
        FFRoute(
          name: ProfileSettingsWidget.routeName,
          path: ProfileSettingsWidget.routePath,
          builder: (context, params) => ProfileSettingsWidget(),
        ),
        FFRoute(
          name: ProfileEditWidget.routeName,
          path: ProfileEditWidget.routePath,
          builder: (context, params) => ProfileEditWidget(),
        ),
        FFRoute(
          name: BadgeAllWidget.routeName,
          path: BadgeAllWidget.routePath,
          builder: (context, params) => BadgeAllWidget(),
        ),
        FFRoute(
          name: CreateEventWidget.routeName,
          path: CreateEventWidget.routePath,
          builder: (context, params) => CreateEventWidget(),
        ),
        FFRoute(
          name: CCPostViewAllWidget.routeName,
          path: CCPostViewAllWidget.routePath,
          builder: (context, params) => CCPostViewAllWidget(),
        ),
        FFRoute(
          name: LatestNewsWidget.routeName,
          path: LatestNewsWidget.routePath,
          builder: (context, params) => LatestNewsWidget(),
        ),
        FFRoute(
          name: PSpecialProgramsMainWidget.routeName,
          path: PSpecialProgramsMainWidget.routePath,
          builder: (context, params) => PSpecialProgramsMainWidget(),
        ),
        FFRoute(
          name: Intropage1Widget.routeName,
          path: Intropage1Widget.routePath,
          builder: (context, params) => Intropage1Widget(),
        ),
        FFRoute(
          name: PHerScoutStoryWidget.routeName,
          path: PHerScoutStoryWidget.routePath,
          builder: (context, params) => PHerScoutStoryWidget(),
        ),
        FFRoute(
          name: PEPCPageWidget.routeName,
          path: PEPCPageWidget.routePath,
          builder: (context, params) => PEPCPageWidget(),
        ),
        FFRoute(
          name: PChiefGirlScoutMSWidget.routeName,
          path: PChiefGirlScoutMSWidget.routePath,
          builder: (context, params) => PChiefGirlScoutMSWidget(),
        ),
        FFRoute(
          name: PPilarHidalgoLimWidget.routeName,
          path: PPilarHidalgoLimWidget.routePath,
          builder: (context, params) => PPilarHidalgoLimWidget(),
        ),
        FFRoute(
          name: PMagicSpotProjectWidget.routeName,
          path: PMagicSpotProjectWidget.routePath,
          builder: (context, params) => PMagicSpotProjectWidget(),
        ),
        FFRoute(
          name: PGSPSaverWidget.routeName,
          path: PGSPSaverWidget.routePath,
          builder: (context, params) => PGSPSaverWidget(),
        ),
        FFRoute(
          name: PSeedWidget.routeName,
          path: PSeedWidget.routePath,
          builder: (context, params) => PSeedWidget(),
        ),
        FFRoute(
          name: PCherishWidget.routeName,
          path: PCherishWidget.routePath,
          builder: (context, params) => PCherishWidget(),
        ),
        FFRoute(
          name: PStoptheViolenceWidget.routeName,
          path: PStoptheViolenceWidget.routePath,
          builder: (context, params) => PStoptheViolenceWidget(),
        ),
        FFRoute(
          name: PFbmWidget.routeName,
          path: PFbmWidget.routePath,
          builder: (context, params) => PFbmWidget(),
        ),
        FFRoute(
          name: PGpnWidget.routeName,
          path: PGpnWidget.routePath,
          builder: (context, params) => PGpnWidget(),
        ),
        FFRoute(
          name: FFacilitiesWidget.routeName,
          path: FFacilitiesWidget.routePath,
          builder: (context, params) => FFacilitiesWidget(),
        ),
        FFRoute(
          name: PAboutAppWidget.routeName,
          path: PAboutAppWidget.routePath,
          builder: (context, params) => PAboutAppWidget(),
        ),
        FFRoute(
          name: BadgeViewWidget.routeName,
          path: BadgeViewWidget.routePath,
          builder: (context, params) => BadgeViewWidget(),
        ),
        FFRoute(
          name: PTermsandServicesWidget.routeName,
          path: PTermsandServicesWidget.routePath,
          builder: (context, params) => PTermsandServicesWidget(),
        ),
        FFRoute(
          name: CGSMSIntro1ConfirmationWidget.routeName,
          path: CGSMSIntro1ConfirmationWidget.routePath,
          builder: (context, params) => CGSMSIntro1ConfirmationWidget(),
        ),
        FFRoute(
          name: CGSMSApplication2n3SubdetailsWidget.routeName,
          path: CGSMSApplication2n3SubdetailsWidget.routePath,
          builder: (context, params) => CGSMSApplication2n3SubdetailsWidget(
            actIdReference: params.getParam<ActivityRow>(
              'actIdReference',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: CGSMSApplication4ReviewWidget.routeName,
          path: CGSMSApplication4ReviewWidget.routePath,
          builder: (context, params) => CGSMSApplication4ReviewWidget(
            activityIDref: params.getParam<ActivityRow>(
              'activityIDref',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: UserAccAuthenticationWidget.routeName,
          path: UserAccAuthenticationWidget.routePath,
          builder: (context, params) => UserAccAuthenticationWidget(),
        ),
        FFRoute(
          name: CGSMSIntro22FAuthWidget.routeName,
          path: CGSMSIntro22FAuthWidget.routePath,
          builder: (context, params) => CGSMSIntro22FAuthWidget(),
        ),
        FFRoute(
          name: ServiceHourWidget.routeName,
          path: ServiceHourWidget.routePath,
          builder: (context, params) => ServiceHourWidget(),
        ),
        FFRoute(
          name: ActsForApprovalAllWidget.routeName,
          path: ActsForApprovalAllWidget.routePath,
          builder: (context, params) => ActsForApprovalAllWidget(),
        ),
        FFRoute(
          name: ActsForApprovalViewWidget.routeName,
          path: ActsForApprovalViewWidget.routePath,
          builder: (context, params) => ActsForApprovalViewWidget(
            activityIDreference: params.getParam<ActivityRow>(
              'activityIDreference',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ActivitiesAllWidget.routeName,
          path: ActivitiesAllWidget.routePath,
          builder: (context, params) => ActivitiesAllWidget(),
        ),
        FFRoute(
          name: ActivityViewWidget.routeName,
          path: ActivityViewWidget.routePath,
          builder: (context, params) => ActivityViewWidget(
            activityIDref: params.getParam<ActivityRow>(
              'activityIDref',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ActivityManagementWidget.routeName,
          path: ActivityManagementWidget.routePath,
          builder: (context, params) => ActivityManagementWidget(
            actIDreference: params.getParam<ActivityRow>(
              'actIDreference',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ActEntryViewWidget.routeName,
          path: ActEntryViewWidget.routePath,
          builder: (context, params) => ActEntryViewWidget(
            actEntryIDref: params.getParam<ActivityEntriesRow>(
              'actEntryIDref',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ProfileViewWidget.routeName,
          path: ProfileViewWidget.routePath,
          builder: (context, params) => ProfileViewWidget(),
        ),
        FFRoute(
          name: CGSMSApplication1Widget.routeName,
          path: CGSMSApplication1Widget.routePath,
          builder: (context, params) => CGSMSApplication1Widget(),
        ),
        FFRoute(
          name: ActivityUpdateDetailsWidget.routeName,
          path: ActivityUpdateDetailsWidget.routePath,
          builder: (context, params) => ActivityUpdateDetailsWidget(
            actIDreference: params.getParam<ActivityRow>(
              'actIDreference',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ProfileVerifyGSWidget.routeName,
          path: ProfileVerifyGSWidget.routePath,
          builder: (context, params) => ProfileVerifyGSWidget(),
        ),
        FFRoute(
          name: UserGSverificationViewWidget.routeName,
          path: UserGSverificationViewWidget.routePath,
          builder: (context, params) => UserGSverificationViewWidget(
            userDetailsIDreference: params.getParam<UserDetailsRow>(
              'userDetailsIDreference',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: UserGSverificationAllWidget.routeName,
          path: UserGSverificationAllWidget.routePath,
          builder: (context, params) => UserGSverificationAllWidget(),
        ),
        FFRoute(
          name: ActivityReq2JoinCreationWidget.routeName,
          path: ActivityReq2JoinCreationWidget.routePath,
          builder: (context, params) => ActivityReq2JoinCreationWidget(
            activityIDref: params.getParam<ActivityRow>(
              'activityIDref',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: CCPostViewOneWidget.routeName,
          path: CCPostViewOneWidget.routePath,
          builder: (context, params) => CCPostViewOneWidget(
            ccPostReference: params.getParam<PostRow>(
              'ccPostReference',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: CCPostCreateWidget.routeName,
          path: CCPostCreateWidget.routePath,
          builder: (context, params) => CCPostCreateWidget(),
        ),
        FFRoute(
          name: ChatAIWidget.routeName,
          path: ChatAIWidget.routePath,
          builder: (context, params) => ChatAIWidget(),
        ),
        FFRoute(
          name: ChangemailWidget.routeName,
          path: ChangemailWidget.routePath,
          builder: (context, params) => ChangemailWidget(),
        ),
        FFRoute(
          name: ChangepasswrdWidget.routeName,
          path: ChangepasswrdWidget.routePath,
          builder: (context, params) => ChangepasswrdWidget(),
        ),
        FFRoute(
          name: AdminAnalyticsWidget.routeName,
          path: AdminAnalyticsWidget.routePath,
          builder: (context, params) => const AdminAnalyticsWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/introPage2';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Color(0xFFFFFFFFFFF),
                  child: Image.asset(
                    'assets/images/6165519029532474569.jpg',
                    fit: BoxFit.contain,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
