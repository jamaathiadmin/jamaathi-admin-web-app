import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/prayer_time.dart';

class PrayerTimesTable extends StatelessWidget {
  final List<PrayerTime> prayerTimes;

  const PrayerTimesTable({
    super.key,
    required this.prayerTimes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CARD 1: Main Prayer Times (Blue Header #2563EB)
            Expanded(
              flex: 55,
              child: _buildCardContainer(
                headerColor: const Color(0xFF2563EB),
                headerTitleRow: Row(
                  children: const [
                    Expanded(flex: 2, child: Text('WAQT', style: _headerTextStyle)),
                    Expanded(flex: 3, child: Text('START - END', style: _headerTextStyle)),
                    Expanded(flex: 2, child: Text('AZAAN', style: _headerTextStyle)),
                    Expanded(flex: 2, child: Text('IQAMATH', style: _headerTextStyle)),
                  ],
                ),
                rows: [
                  _buildWaqtRow('FAJR', '04:20 - 06:25', '05:20', '05:40'),
                  _buildWaqtRow('ZUHR', '12:45 - 15:30', '12:45', '13:30'),
                  _buildWaqtRow('ASR (-HANAFI)', '15:30 - 18:00', '15:45', '16:30'),
                  _buildWaqtRow('MAGHRIB', '18:10 - 19:20', '18:10', '18:15'),
                  _buildWaqtRow('ISHA (HANAFI)', '19:20 - 20:55', '20:30', '20:45'),
                  _buildWaqtRow('JUMMA', '12:40 - 13:30', '12:40', '13:30'),
                ],
              ),
            ),
            const SizedBox(width: 16),

            // CARD 2: Additional Prayer Times (Purple Header #9333EA)
            Expanded(
              flex: 45,
              child: _buildCardContainer(
                headerColor: const Color(0xFF9333EA),
                headerTitleRow: Row(
                  children: const [
                    Expanded(flex: 3, child: Text('WAQT', style: _headerTextStyle)),
                    Expanded(flex: 2, child: Text('START', style: _headerTextStyle)),
                    Expanded(flex: 2, child: Text('END', style: _headerTextStyle)),
                  ],
                ),
                rows: [
                  _buildSimpleRow('THAHAJJATH', '03:00', '05:00'),
                  _buildSimpleRow('ISHRAQ', '06:20', '07:20'),
                  _buildSimpleRow('LUHA', '07:30', '12:00'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CARD 3: Prohibited Prayer Times (Red Header #EF4444)
            Expanded(
              flex: 55,
              child: _buildCardContainer(
                headerColor: const Color(0xFFEF4444),
                headerTitleRow: Row(
                  children: const [
                    Expanded(flex: 3, child: Text('PROHIBITED PRAYER TIMES', style: _headerTextStyle)),
                    Expanded(flex: 2, child: Text('START', style: _headerTextStyle)),
                    Expanded(flex: 2, child: Text('END', style: _headerTextStyle)),
                  ],
                ),
                rows: [
                  _buildSimpleRow('SUNRISE', '06:30', '06:50'),
                  _buildSimpleRow('NOON', '12:12', '12:27'),
                  _buildSimpleRow('SUNSET', '17:54', '18:02'),
                ],
              ),
            ),
            const SizedBox(width: 16),

            // CARD 4: Fasting (Pink/Rose Header #EC4899)
            Expanded(
              flex: 45,
              child: _buildCardContainer(
                headerColor: const Color(0xFFEC4899),
                headerTitleRow: Row(
                  children: const [
                    Expanded(flex: 3, child: Text('FASTING', style: _headerTextStyle)),
                    Expanded(flex: 4, child: SizedBox.shrink()),
                  ],
                ),
                rows: [
                  _buildFastingRow('SAHR END', '04:40'),
                  _buildFastingRow('IFTHAR', '18:30'),
                  _buildFastingRow('THARAWEEH', '21:00'),
                  _buildFastingRow('EID', '-'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  static const TextStyle _headerTextStyle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.bold,
    color: Colors.white,
    letterSpacing: 0.3,
  );

  Widget _buildCardContainer({
    required Color headerColor,
    required Widget headerTitleRow,
    required List<Widget> rows,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: headerColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(9),
                topRight: Radius.circular(9),
              ),
            ),
            child: headerTitleRow,
          ),
          ...rows.asMap().entries.map((e) {
            final idx = e.key;
            final widget = e.value;
            final isLast = idx == rows.length - 1;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: widget,
                ),
                if (!isLast) const Divider(color: AppColors.border, height: 1),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildWaqtRow(String waqt, String startEnd, String azaan, String iqamath) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            waqt,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            startEnd,
            style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            azaan,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            iqamath,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  Widget _buildSimpleRow(String title, String start, String end) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            start,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            end,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  Widget _buildFastingRow(String title, String time) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
        ),
        Expanded(
          flex: 4,
          child: Text(
            time,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}
