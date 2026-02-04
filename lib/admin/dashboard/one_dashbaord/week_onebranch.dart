import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeeklyRevenueChart extends StatefulWidget {
  // Function to fetch revenue for a specific week
  final Future<List<double>> Function(DateTime weekStart) fetchWeeklyRevenue;

  const WeeklyRevenueChart({super.key, required this.fetchWeeklyRevenue});

  @override
  State<WeeklyRevenueChart> createState() => _WeeklyRevenueChartState();
}

class _WeeklyRevenueChartState extends State<WeeklyRevenueChart> {
  int? _selectedDayIndex;
  DateTime _currentWeekStart = _getMondayOfWeek(DateTime.now());
  List<double> _dailyRevenue = List.filled(7, 0.0);
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadWeekData();
  }

  static DateTime _getMondayOfWeek(DateTime date) {
    // Get Monday of the current week
    final int weekday = date.weekday;
    return date.subtract(Duration(days: weekday - 1));
  }

  Future<void> _loadWeekData() async {
    setState(() => _isLoading = true);
    try {
      final revenue = await widget.fetchWeeklyRevenue(_currentWeekStart);
      setState(() {
        _dailyRevenue = revenue.length == 7 ? revenue : List.filled(7, 0.0);
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      // Handle error
    }
  }

  void _navigateWeek(int weeks) {
    setState(() {
      _currentWeekStart = _currentWeekStart.add(Duration(days: 7 * weeks));
      _selectedDayIndex = null;
    });
    _loadWeekData();
  }

  bool _isCurrentWeek() {
    final now = DateTime.now();
    final currentMonday = _getMondayOfWeek(now);
    return _currentWeekStart.year == currentMonday.year &&
        _currentWeekStart.month == currentMonday.month &&
        _currentWeekStart.day == currentMonday.day;
  }

  int? _getCurrentDayIndexInWeek() {
    if (!_isCurrentWeek()) return null;
    return DateTime.now().weekday - 1; // 0=Mon, 6=Sun
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isMediumScreen = screenWidth >= 600 && screenWidth < 1024;

    const Color primaryGreen = Color(0xff1f7a5a);
    const Color activeGreen = Color(0xff15b881);

    final double maxRevenue =
        _dailyRevenue.isEmpty || _dailyRevenue.every((r) => r == 0)
        ? 1.0
        : _dailyRevenue.reduce((a, b) => a > b ? a : b);

    final List<String> dayLabels = [
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ];
    final int? currentDayIndex = _getCurrentDayIndexInWeek();

    // Responsive sizing
    final double containerPadding = isSmallScreen
        ? 16
        : (isMediumScreen ? 18 : 20);
    final double titleFontSize = isSmallScreen
        ? 18
        : (isMediumScreen ? 19 : 20);
    final double revenueFontSize = isSmallScreen
        ? 16
        : (isMediumScreen ? 17 : 18);
    final double chartHeight = isSmallScreen
        ? 180
        : (isMediumScreen ? 200 : 220);
    final double maxBarHeight = isSmallScreen
        ? 120
        : (isMediumScreen ? 140 : 150);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(containerPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // -------- HEADER WITH NAVIGATION --------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Weekly Revenue",
                      style: TextStyle(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff1a1a1a),
                        letterSpacing: -0.5,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getWeekRangeText(),
                      style: TextStyle(
                        fontSize: isSmallScreen ? 11 : 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildNavigationButton(
                    icon: Icons.chevron_left,
                    onTap: () => _navigateWeek(-1),
                    isSmall: isSmallScreen,
                  ),
                  SizedBox(width: isSmallScreen ? 4 : 8),
                  _buildNavigationButton(
                    icon: Icons.chevron_right,
                    onTap: () => _navigateWeek(1),
                    isSmall: isSmallScreen,
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: isSmallScreen ? 12 : 16),

          // -------- REVENUE DISPLAY --------
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 12 : 16,
              vertical: isSmallScreen ? 8 : 10,
            ),
            decoration: BoxDecoration(
              color: primaryGreen.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    _selectedDayIndex != null
                        ? "${dayLabels[_selectedDayIndex!]}, ${_getDateForDay(_selectedDayIndex!)}"
                        : "Total Revenue",
                    style: TextStyle(
                      fontSize: isSmallScreen ? 12 : 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "₹${_formatCurrency(_getDisplayRevenue())}",
                  style: TextStyle(
                    fontSize: revenueFontSize,
                    fontWeight: FontWeight.w700,
                    color: primaryGreen,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: isSmallScreen ? 16 : 24),

          // -------- BAR CHART --------
          if (_isLoading)
            SizedBox(
              height: chartHeight,
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(primaryGreen),
                ),
              ),
            )
          else
            SizedBox(
              height: chartHeight,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(7, (index) {
                      final double revenue = _dailyRevenue[index];
                      final double barHeight = revenue > 0
                          ? (revenue / maxRevenue) * maxBarHeight
                          : 4;
                      final bool isCurrentDay = currentDayIndex == index;
                      final bool isSelected = _selectedDayIndex == index;

                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDayIndex = _selectedDayIndex == index
                                  ? null
                                  : index;
                            });
                          },
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: isSmallScreen ? 2 : 4,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Revenue tooltip - with fixed spacing
                                  SizedBox(
                                    height: isSmallScreen ? 24 : 28,
                                    child: isSelected
                                        ? Center(
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: isSmallScreen
                                                    ? 4
                                                    : 6,
                                                vertical: isSmallScreen ? 2 : 3,
                                              ),
                                              decoration: BoxDecoration(
                                                color: primaryGreen,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                "₹${_formatCurrency(revenue)}",
                                                style: TextStyle(
                                                  fontSize: isSmallScreen
                                                      ? 8
                                                      : 10,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                              ),
                                            ),
                                          )
                                        : const SizedBox.shrink(),
                                  ),

                                  const SizedBox(height: 4),

                                  // Bar with flexible height
                                  Flexible(
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      curve: Curves.easeOutCubic,
                                      width: double.infinity,
                                      constraints: BoxConstraints(
                                        maxWidth: isSmallScreen ? 24 : 28,
                                        minHeight: 4,
                                      ),
                                      height: barHeight.clamp(
                                        4.0,
                                        maxBarHeight,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.bottomCenter,
                                          end: Alignment.topCenter,
                                          colors: isCurrentDay
                                              ? [
                                                  activeGreen,
                                                  activeGreen.withOpacity(0.7),
                                                ]
                                              : [
                                                  primaryGreen,
                                                  primaryGreen.withOpacity(0.8),
                                                ],
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          isSmallScreen ? 4 : 6,
                                        ),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color:
                                                      (isCurrentDay
                                                              ? activeGreen
                                                              : primaryGreen)
                                                          .withOpacity(0.3),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ]
                                            : null,
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: isSmallScreen ? 6 : 8),

                                  // Day label - fixed height
                                  SizedBox(
                                    height: isSmallScreen ? 30 : 36,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          dayLabels[index],
                                          style: TextStyle(
                                            fontSize: isSmallScreen ? 10 : 12,
                                            fontWeight: isCurrentDay
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                            color: isCurrentDay
                                                ? activeGreen
                                                : Colors.grey[600],
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        if (!isSmallScreen)
                                          Text(
                                            DateFormat('d').format(
                                              _currentWeekStart.add(
                                                Duration(days: index),
                                              ),
                                            ),
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: Colors.grey[500],
                                            ),
                                          ),
                                        if (isCurrentDay)
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 2,
                                            ),
                                            width: 4,
                                            height: 4,
                                            decoration: const BoxDecoration(
                                              color: activeGreen,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),

          SizedBox(height: isSmallScreen ? 12 : 16),

          // -------- LEGEND --------
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 8,
            children: [
              _buildLegendItem(activeGreen, "Current Day", isSmallScreen),
              _buildLegendItem(primaryGreen, "Other Days", isSmallScreen),
            ],
          ),
        ],
      ),
    );
  }

  String _getWeekRangeText() {
    final endDate = _currentWeekStart.add(const Duration(days: 6));
    final DateFormat format = DateFormat('MMM d');

    if (_currentWeekStart.month == endDate.month) {
      return "${format.format(_currentWeekStart)} - ${endDate.day}, ${DateFormat('yyyy').format(_currentWeekStart)}";
    } else {
      return "${format.format(_currentWeekStart)} - ${format.format(endDate)}, ${DateFormat('yyyy').format(endDate)}";
    }
  }

  String _getDateForDay(int dayIndex) {
    final date = _currentWeekStart.add(Duration(days: dayIndex));
    return DateFormat('MMM d').format(date);
  }

  double _getDisplayRevenue() {
    if (_selectedDayIndex != null) {
      return _dailyRevenue[_selectedDayIndex!];
    }
    return _dailyRevenue.reduce((a, b) => a + b);
  }

  String _formatCurrency(double amount) {
    if (amount >= 10000000) {
      return "${(amount / 10000000).toStringAsFixed(2)}Cr";
    } else if (amount >= 100000) {
      return "${(amount / 100000).toStringAsFixed(2)}L";
    } else if (amount >= 1000) {
      return "${(amount / 1000).toStringAsFixed(2)}K";
    }
    return amount.toStringAsFixed(2);
  }

  Widget _buildNavigationButton({
    required IconData icon,
    required VoidCallback onTap,
    required bool isSmall,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.all(isSmall ? 6 : 8),
        decoration: BoxDecoration(
          color: const Color(0xff1f7a5a).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: isSmall ? 18 : 20,
          color: const Color(0xff1f7a5a),
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label, bool isSmall) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: isSmall ? 10 : 12,
          height: isSmall ? 10 : 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmall ? 11 : 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
