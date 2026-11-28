import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../domain/entities/dispatch_item.dart';

class DispatchTableList extends StatefulWidget {
  final List<DispatchItem> dispatches;
  final ValueChanged<String>? onSearch;
  final VoidCallback? onExport;

  const DispatchTableList({
    super.key,
    required this.dispatches,
    this.onSearch,
    this.onExport,
  });

  @override
  State<DispatchTableList> createState() => _DispatchTableListState();
}

class _DispatchTableListState extends State<DispatchTableList> {
  int _rowsPerPage = 10;
  int _currentPage = 1;
  final Set<String> _selectedOrderNos = {};

  @override
  Widget build(BuildContext context) {
    final totalRows = widget.dispatches.length;
    final totalPages = (totalRows / _rowsPerPage).ceil().clamp(1, 999);

    if (_currentPage > totalPages) {
      _currentPage = totalPages;
    }

    final startIndex = (_currentPage - 1) * _rowsPerPage;
    final endIndex = (startIndex + _rowsPerPage).clamp(0, totalRows);
    final displayed = startIndex < totalRows
        ? widget.dispatches.sublist(startIndex, endIndex)
        : <DispatchItem>[];

    final isAllSelected = displayed.isNotEmpty &&
        displayed.every((d) => _selectedOrderNos.contains(d.orderNo));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Toolbar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                const Text(
                  'Dispatches Table List',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 200,
                  height: 36,
                  child: TextField(
                    onChanged: widget.onSearch,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(10),
                        child: SvgPicture.asset(AppAssets.search, width: 16, height: 16),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 34,
                  child: OutlinedButton(
                    onPressed: widget.onExport,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary, width: 1.5),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('EXPORT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 34,
                  height: 34,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: SvgPicture.asset(AppAssets.filter, width: 34, height: 34),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          // Edge-to-Edge Heading Divider (#545455)
          const Divider(color: Color(0xFF545455), thickness: 1, height: 1),

          // Dynamic DataTable
          LayoutBuilder(
            builder: (context, constraints) {
              const int numColumns = 12;
              const double horizontalMargin = 20.0;
              const double estimatedContentWidth = 950.0;
              final double availableWidth = constraints.maxWidth - (horizontalMargin * 2);
              final double computedSpacing = (availableWidth - estimatedContentWidth) / (numColumns - 1);
              final double columnSpacing = computedSpacing.clamp(14.0, 80.0);

              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),
                  child: DataTable(
                    showCheckboxColumn: false,
                    horizontalMargin: horizontalMargin,
                    columnSpacing: columnSpacing,
                    headingRowHeight: 44,
                    dataRowMinHeight: 48,
                    dataRowMaxHeight: 52,
                    headingRowColor: WidgetStateProperty.all(Colors.white),
                    columns: [
                      DataColumn(
                        label: AppCheckbox(
                          value: isAllSelected,
                          onChanged: (val) {
                            setState(() {
                              if (val == true) {
                                _selectedOrderNos.addAll(displayed.map((d) => d.orderNo));
                              } else {
                                _selectedOrderNos.clear();
                              }
                            });
                          },
                        ),
                      ),
                      DataColumn(label: _buildHeaderCell('Order No.')),
                      DataColumn(label: _buildHeaderCell('Date')),
                      DataColumn(label: _buildHeaderCell('Distributor ID')),
                      DataColumn(label: _buildHeaderCell('Distributor Name')),
                      DataColumn(label: _buildHeaderCell('Contact Person')),
                      DataColumn(label: _buildHeaderCell('Location')),
                      DataColumn(label: _buildHeaderCell('Total Devices')),
                      DataColumn(label: _buildHeaderCell('Dispatched')),
                      DataColumn(label: _buildHeaderCell('Pending')),
                      DataColumn(label: _buildHeaderCell('Status')),
                      DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                    ],
                    rows: displayed.map((d) {
                      final isSel = _selectedOrderNos.contains(d.orderNo);

                      return DataRow(
                        selected: isSel,
                        cells: [
                          DataCell(
                            AppCheckbox(
                              value: isSel,
                              onChanged: (val) {
                                setState(() {
                                  if (val == true) {
                                    _selectedOrderNos.add(d.orderNo);
                                  } else {
                                    _selectedOrderNos.remove(d.orderNo);
                                  }
                                });
                              },
                            ),
                          ),
                          DataCell(
                            Text(
                              d.orderNo,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textPrimary),
                            ),
                          ),
                          DataCell(Text(d.date, style: const TextStyle(fontSize: 13))),
                          DataCell(
                            Text(
                              d.distributorId,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.primary),
                            ),
                          ),
                          DataCell(Text(d.distributorName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                          DataCell(Text(d.contactPerson, style: const TextStyle(fontSize: 13))),
                          DataCell(Text(d.location, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
                          DataCell(Text('${d.totalDevices}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold))),
                          DataCell(Text('${d.dispatched}', style: const TextStyle(fontSize: 13, color: AppColors.success, fontWeight: FontWeight.bold))),
                          DataCell(Text('${d.pending}', style: TextStyle(fontSize: 13, color: d.pending > 0 ? AppColors.error : AppColors.textMuted, fontWeight: FontWeight.bold))),
                          DataCell(StatusBadge(status: d.status)),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              );
            },
          ),
          const Divider(color: AppColors.border, height: 1),

          // Pagination Controls
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                const Text('Show rows:', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: _rowsPerPage,
                      icon: const Icon(Icons.arrow_drop_down, size: 18),
                      style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _rowsPerPage = val;
                            _currentPage = 1;
                          });
                        }
                      },
                      items: [5, 10, 25, 50].map((count) {
                        return DropdownMenuItem<int>(
                          value: count,
                          child: Text('$count items'),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.chevron_left, size: 20),
                  onPressed: _currentPage > 1 ? () => setState(() => _currentPage--) : null,
                ),
                ...List.generate(
                  totalPages > 5 ? 5 : totalPages,
                  (idx) {
                    final pageNum = idx + 1;
                    final isSelected = pageNum == _currentPage;

                    return InkWell(
                      onTap: () => setState(() => _currentPage = pageNum),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                          border: isSelected ? null : Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          '$pageNum',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                if (totalPages > 5) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Text('...', style: TextStyle(color: AppColors.textSecondary)),
                  ),
                  InkWell(
                    onTap: () => setState(() => _currentPage = totalPages),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        '$totalPages',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
                IconButton(
                  icon: const Icon(Icons.chevron_right, size: 20),
                  onPressed: _currentPage < totalPages ? () => setState(() => _currentPage++) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary);

  static Widget _buildHeaderCell(String label, {bool hasSort = true}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _headerStyle),
        if (hasSort) ...[
          const SizedBox(width: 4),
          const Icon(Icons.unfold_more, size: 14, color: Color(0xFF94A3B8)),
        ],
      ],
    );
  }
}
