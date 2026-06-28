import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/emerging/gemini_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_analytics_model.dart';
export 'admin_analytics_model.dart';

class AdminAnalyticsWidget extends StatefulWidget {
  const AdminAnalyticsWidget({super.key});

  static String routeName = 'AdminAnalytics';
  static String routePath = '/adminAnalytics';

  @override
  State<AdminAnalyticsWidget> createState() => _AdminAnalyticsWidgetState();
}

class _ChatData {
  final int users;
  final int activities;
  final int badges;
  final int verified;

  _ChatData({
    required this.users,
    required this.activities,
    required this.badges,
    required this.verified,
  });
}

class _AdminAnalyticsWidgetState extends State<AdminAnalyticsWidget> {
  late AdminAnalyticsModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  Future<_ChatData>? _dashboardDataFuture;
  bool _hasTriggeredAi = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AdminAnalyticsModel());
    _loadData();
  }

  void _loadData() {
    _dashboardDataFuture = Future.wait([
      UserTable().queryRows(queryFn: (q) => q),
      ActivityTable().queryRows(queryFn: (q) => q),
      BadgeTable().queryRows(queryFn: (q) => q),
      UserDetailsTable().queryRows(queryFn: (q) => q),
    ]).then((results) {
      final users = results[0] as List<UserRow>;
      final activities = results[1] as List<ActivityRow>;
      final badges = results[2] as List<BadgeRow>;
      final userDetails = results[3] as List<UserDetailsRow>;

      final verifiedCount = userDetails.where((detail) => detail.isVerified == true).length;

      final data = _ChatData(
        users: users.length,
        activities: activities.length,
        badges: badges.length,
        verified: verifiedCount,
      );

      // Trigger AI call once data is available
      if (!_hasTriggeredAi) {
        _hasTriggeredAi = true;
        _fetchAiInsights(data);
      }

      return data;
    });
  }

  Future<void> _fetchAiInsights(_ChatData data) async {
    setState(() {
      _model.isLoadingInsights = true;
      _model.aiInsights = "Analyzing system data with AI...";
    });

    final prompt = "Here are the current system metrics for Girl Connect:\n"
        "- Total scouts registered in the application: ${data.users}\n"
        "- Total scout activities/events created: ${data.activities}\n"
        "- Total challenges/badges earned by scouts: ${data.badges}\n"
        "- Total verified girl scout accounts: ${data.verified}\n"
        "Provide exactly 3 predictive insights and guidance recommendations on upcoming challenge trends or popular activities for leaders.";

    final response = await GeminiService.getPredictiveInsights(prompt);

    if (mounted) {
      setState(() {
        _model.aiInsights = response;
        _model.isLoadingInsights = false;
      });
    }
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
        backgroundColor: const Color(0xFFECEBE4),
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF2F6B3F),
              size: 30.0,
            ),
            onPressed: () async {
              context.safePop();
            },
          ),
          title: Text(
            'Admin Analytics & AI',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.outfit(),
                  color: const Color(0xFF0F1113),
                  fontSize: 22.0,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: FutureBuilder<_ChatData>(
            future: _dashboardDataFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF2F6B3F),
                  ),
                );
              }
              if (snapshot.hasError || !snapshot.hasData) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Failed to load dashboard statistics."),
                      const SizedBox(height: 12),
                      FFButtonWidget(
                        onPressed: () {
                          setState(() {
                            _hasTriggeredAi = false;
                            _loadData();
                          });
                        },
                        text: "Retry",
                        options: FFButtonOptions(
                          width: 120.0,
                          height: 40.0,
                          color: const Color(0xFF2F6B3F),
                          textStyle: const TextStyle(color: Colors.white),
                          elevation: 2.0,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      )
                    ],
                  ),
                );
              }

              final data = snapshot.data!;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top header summary Card
                    Card(
                      color: const Color(0xFF2F6B3F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Overview Summary",
                              style: GoogleFonts.outfit(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Real-time participation statistics across your troop.",
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: const Color(0xFFD0E7D2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Grid stats
                    GridView(
                      padding: EdgeInsets.zero,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.0,
                        mainAxisSpacing: 12.0,
                        childAspectRatio: 1.3,
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _buildStatCard("Total Scouts", data.users.toString(), Icons.people, const Color(0xFF7FB77E)),
                        _buildStatCard("Total Activities", data.activities.toString(), Icons.event_note, const Color(0xFFF7C85C)),
                        _buildStatCard("Badges Completed", data.badges.toString(), Icons.emoji_events, const Color(0xFFFFF6C0)),
                        _buildStatCard("Verified Accounts", data.verified.toString(), Icons.verified_user, const Color(0xFFE7E1B1)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // AI Insights section
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: Color(0x1F000000),
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.auto_awesome,
                                  color: Color(0xFF2F6B3F),
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "AI Predictive Insights",
                                  style: GoogleFonts.outfit(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF0F1113),
                                  ),
                                ),
                                if (_model.isLoadingInsights)
                                  const Padding(
                                    padding: EdgeInsets.only(left: 12.0),
                                    child: SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Color(0xFF2F6B3F),
                                      ),
                                    ),
                                  )
                              ],
                            ),
                            const Divider(height: 20, thickness: 1.0, color: Color(0xFFECEBE4)),
                            Text(
                              _model.aiInsights,
                              style: GoogleFonts.inter(
                                fontSize: 14.0,
                                height: 1.5,
                                color: const Color(0xFF333333),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () => _fetchAiInsights(data),
                                icon: const Icon(Icons.refresh_rounded, size: 18, color: Color(0xFF2F6B3F)),
                                label: Text(
                                  "Regenerate",
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF2F6B3F),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color cardColor) {
    final isTextColorDark = cardColor.value == 0xFFFFF6C0 || cardColor.value == 0xFFE7E1B1;
    final textColor = isTextColorDark ? const Color(0xFF0D530E) : Colors.white;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: textColor, size: 24),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: textColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
