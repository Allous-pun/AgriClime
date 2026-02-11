import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:sizer/sizer.dart';

/// Temperature Chart Widget
/// Line chart showing temperature trends with color-coded zones
class TemperatureChartWidget extends StatefulWidget {
  final List<Map<String, dynamic>> temperatureData;
  final String title;

  const TemperatureChartWidget({
    Key? key,
    required this.temperatureData,
    required this.title,
  }) : super(key: key);

  @override
  State<TemperatureChartWidget> createState() => _TemperatureChartWidgetState();
}

class _TemperatureChartWidgetState extends State<TemperatureChartWidget> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              _buildLegendItem(context, "High", theme.colorScheme.error),
              SizedBox(width: 4.w),
              _buildLegendItem(context, "Low", theme.colorScheme.primary),
            ],
          ),
          SizedBox(height: 2.h),
          Expanded(
            child: Semantics(
              label:
                  "Temperature line chart showing daily high and low temperatures",
              child: LineChart(
                LineChartData(
                  lineTouchData: LineTouchData(
                    enabled: true,
                    touchCallback:
                        (FlTouchEvent event, LineTouchResponse? response) {
                          setState(() {
                            if (response != null &&
                                response.lineBarSpots != null &&
                                event is FlTapUpEvent) {
                              _touchedIndex =
                                  response.lineBarSpots!.first.spotIndex;
                            } else {
                              _touchedIndex = -1;
                            }
                          });
                        },
                    touchTooltipData: LineTouchTooltipData(
                      tooltipBgColor: theme.colorScheme.surface.withValues(
                        alpha: 0.95,
                      ),
                      tooltipPadding: EdgeInsets.all(8),
                      tooltipMargin: 8,
                      getTooltipItems: (List<LineBarSpot> touchedSpots) {
                        return touchedSpots.map((spot) {
                          final isHigh = spot.barIndex == 0;
                          return LineTooltipItem(
                            '${widget.temperatureData[spot.spotIndex]["day"]}\n${spot.y.toInt()}°C',
                            TextStyle(
                              color: isHigh
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.sp,
                            ),
                          );
                        }).toList();
                      },
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 5,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: theme.colorScheme.outline.withValues(alpha: 0.1),
                        strokeWidth: 1,
                      );
                    },
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= 0 &&
                              value.toInt() < widget.temperatureData.length) {
                            return Padding(
                              padding: EdgeInsets.only(top: 1.h),
                              child: Text(
                                widget.temperatureData[value.toInt()]["day"],
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            );
                          }
                          return SizedBox.shrink();
                        },
                        reservedSize: 30,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${value.toInt()}°',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          );
                        },
                        reservedSize: 32,
                        interval: 5,
                      ),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border(
                      bottom: BorderSide(
                        color: theme.colorScheme.outline.withValues(alpha: 0.2),
                        width: 1,
                      ),
                      left: BorderSide(
                        color: theme.colorScheme.outline.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                  ),
                  minX: 0,
                  maxX: (widget.temperatureData.length - 1).toDouble(),
                  minY: 10,
                  maxY: 35,
                  lineBarsData: [
                    LineChartBarData(
                      spots: widget.temperatureData.asMap().entries.map((e) {
                        return FlSpot(
                          e.key.toDouble(),
                          (e.value["high"] as num).toDouble(),
                        );
                      }).toList(),
                      isCurved: true,
                      color: theme.colorScheme.error,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: index == _touchedIndex ? 6 : 4,
                            color: theme.colorScheme.error,
                            strokeWidth: 2,
                            strokeColor: theme.colorScheme.surface,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: theme.colorScheme.error.withValues(alpha: 0.1),
                      ),
                    ),
                    LineChartBarData(
                      spots: widget.temperatureData.asMap().entries.map((e) {
                        return FlSpot(
                          e.key.toDouble(),
                          (e.value["low"] as num).toDouble(),
                        );
                      }).toList(),
                      isCurved: true,
                      color: theme.colorScheme.primary,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: index == _touchedIndex ? 6 : 4,
                            color: theme.colorScheme.primary,
                            strokeWidth: 2,
                            strokeColor: theme.colorScheme.surface,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(BuildContext context, String label, Color color) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 16,
          height: 3,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: 1.w),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}