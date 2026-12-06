import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../domain/entities/distributor.dart';

class DistributorTableList extends StatefulWidget {
  final List<Distributor> distributors;
  final ValueChanged<String> onSelectDistributor;
  final ValueChanged<String>? onSearch;
  final VoidCallback? onExport;

  const DistributorTableList({
    super.key,
    required this.distributors,
    required this.onSelectDistributor,
    this.onSearch,
    this.onExport,
  });

  @override
  State<DistributorTableList> createState() => _DistributorTableListState();
}

class _DistributorTableListState extends State<DistributorTableList> {
  int _rowsPerPage = 10;
  int _currentPage = 1;
  final Set<String> _selectedIds = {};

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 550;

    final totalRows = widget.distributors.length;
    final totalPages = (totalRows / _rowsPerPage).ceil().clamp(1, 999);

    if (_currentPage > totalPages) {
      _currentPage = totalPages;
    }

    final startIndex = (_currentPage - 1) * _rowsPerPage;
    final endIndex = (startIndex + _rowsPerPage).clamp(0, totalRows);
    final displayed = startIndex < totalRows
        ? widget.distributors.sublist(startIndex, endIndex)
        : <Distributor>[];

    final isAllSelected = displayed.isNotEmpty &&
        displayed.every((d) => _selectedIds.contains(d.id));

    final searchAndButtonsRow = Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 32,
            child: TextField(
              onChanged: widget.onSearch,
              style: const TextStyle(fontSize: 11),
              decoration: InputDecoration(
                hintText: 'Search...',
                hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 11),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8),
                  child: SvgPicture.asset(
                    AppAssets.search,
                    width: 14,
                    height: 14,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
              ),
            ),
          ),
        ),
        if (widget.onExport != null) ...[
          const SizedBox(width: 8),
          SizedBox(
            height: 30,
            child: OutlinedButton(
              onPressed: widget.onExport,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary, width: 1.5),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'EXPORT',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ],
        const SizedBox(width: 6),
        SizedBox(
          width: 32,
          height: 32,
          child: IconButton(
            padding: EdgeInsets.zero,
            icon: SvgPicture.asset(
              AppAssets.filter,
              width: 32,
              height: 32,
            ),
            onPressed: () {},
          ),
        ),
      ],
    );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Table Toolbar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Distributor Table List',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      searchAndButtonsRow,
                    ],
                  )
                : Row(
                    children: [
                      const Text(
                        'Distributor Table List',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 320,
                        child: searchAndButtonsRow,
                      ),
                    ],
                  ),
          ),

          const Divider(color: AppColors.border, thickness: 1, height: 1),

          // Scrollable Table Area
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 480),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: constraints.maxWidth < 800 ? 800 : constraints.maxWidth),
                      child: DataTable(
                        showCheckboxColumn: false,
                        horizontalMargin: 16,
                        columnSpacing: 20,
                        headingRowHeight: 34,
                        dataRowMinHeight: 38,
                        dataRowMaxHeight: 38,
                        headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
                        columns: [
                          DataColumn(
                            label: AppCheckbox(
                              value: isAllSelected,
                              onChanged: (val) {
                                setState(() {
                                  if (val == true) {
                                    _selectedIds.addAll(displayed.map((d) => d.id));
                                  } else {
                                    _selectedIds.clear();
                                  }
                                });
                              },
                            ),
                          ),
                          DataColumn(label: _buildHeaderCell('Distributor ID')),
                          DataColumn(label: _buildHeaderCell('Distributor Name')),
                          DataColumn(label: _buildHeaderCell('Contact Person')),
                          DataColumn(label: _buildHeaderCell('Mobile No.')),
                          DataColumn(label: _buildHeaderCell('Executives')),
                          DataColumn(label: _buildHeaderCell('Clocks in Hand')),
                          DataColumn(label: _buildHeaderCell('Clocks Sold')),
                          DataColumn(label: _buildHeaderCell('Status')),
                          DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                        ],
                        rows: displayed.map((d) {
                          final isSel = _selectedIds.contains(d.id);

                          return DataRow(
                            selected: isSel,
                            onSelectChanged: (_) => widget.onSelectDistributor(d.id),
                            cells: [
                              DataCell(
                                AppCheckbox(
                                  value: isSel,
                                  onChanged: (val) {
                                    setState(() {
                                      if (val == true) {
                                        _selectedIds.add(d.id);
                                      } else {
                                        _selectedIds.remove(d.id);
                                      }
                                    });
                                  },
                                ),
                              ),
                              DataCell(
                                InkWell(
                                  onTap: () => widget.onSelectDistributor(d.id),
                                  child: Text(
                                    d.id,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.primary),
                                  ),
                                ),
                              ),
                              DataCell(
                                InkWell(
                                  onTap: () => widget.onSelectDistributor(d.id),
                                  child: Text(d.name, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                                ),
                              ),
                              DataCell(Text(d.contactPerson, style: const TextStyle(fontSize: 11, color: AppColors.textPrimary))),
                              DataCell(Text(d.mobile, style: const TextStyle(fontSize: 11, color: AppColors.textPrimary))),
                              DataCell(Text(d.executivesCount.toString().padLeft(2, '0'), style: const TextStyle(fontSize: 11, color: AppColors.textPrimary))),
                              DataCell(Text('${d.clocksInHand}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
                              DataCell(Text('${d.clocksSold}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textPrimary))),
                              DataCell(StatusBadge(status: d.status)),
                              DataCell(
                                IconButton(
                                  icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary, size: 18),
                                  onPressed: () => widget.onSelectDistributor(d.id),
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
            ),
          ),
          const Divider(color: AppColors.border, height: 1),

          // Pagination Controls
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Text('Show rows:', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: _rowsPerPage,
                      icon: const Icon(Icons.arrow_drop_down, size: 16),
                      style: const TextStyle(fontSize: 11, color: AppColors.textPrimary),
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
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.chevron_left, size: 18),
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
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                          border: isSelected ? null : Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          '$pageNum',
                          style: TextStyle(
                            fontSize: 11,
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
                    child: Text('...', style: TextStyle(color: AppColors.textSecondary, fontSize: 11)),
                  ),
                  InkWell(
                    onTap: () => setState(() => _currentPage = totalPages),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        '$totalPages',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.chevron_right, size: 18),
                  onPressed: _currentPage < totalPages ? () => setState(() => _currentPage++) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: AppColors.textSecondary);

  static Widget _buildHeaderCell(String label, {bool hasSort = true}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _headerStyle),
        if (hasSort) ...[
          const SizedBox(width: 4),
          const Icon(Icons.unfold_more, size: 13, color: Color(0xFF94A3B8)),
        ],
      ],
    );
  }
}
