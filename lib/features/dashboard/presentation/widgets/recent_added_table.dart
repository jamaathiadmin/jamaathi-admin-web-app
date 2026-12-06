import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../domain/entities/masjid_record.dart';

class RecentAddedTable extends StatefulWidget {
  final List<MasjidRecord> masjids;
  final ValueChanged<String>? onSearch;
  final VoidCallback? onExport;
  final VoidCallback? onFilter;
  final Function(MasjidRecord)? onDelete;
  final Function(MasjidRecord)? onEdit;
  final Function(MasjidRecord)? onSelectMasjid;

  const RecentAddedTable({
    super.key,
    required this.masjids,
    this.onSearch,
    this.onExport,
    this.onFilter,
    this.onDelete,
    this.onEdit,
    this.onSelectMasjid,
  });

  @override
  State<RecentAddedTable> createState() => _RecentAddedTableState();
}

class _RecentAddedTableState extends State<RecentAddedTable> {
  int _rowsPerPage = 5;
  int _currentPage = 1;
  final Set<String> _selectedIds = {};

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 550;

    final totalRows = widget.masjids.length;
    final totalPages = (totalRows / _rowsPerPage).ceil().clamp(1, 999);

    if (_currentPage > totalPages) {
      _currentPage = totalPages;
    }

    final startIndex = (_currentPage - 1) * _rowsPerPage;
    final endIndex = (startIndex + _rowsPerPage).clamp(0, totalRows);
    final displayed = startIndex < totalRows
        ? widget.masjids.sublist(startIndex, endIndex)
        : <MasjidRecord>[];

    final isAllSelected = displayed.isNotEmpty &&
        displayed.every((m) => _selectedIds.contains(m.id));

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
            onPressed: widget.onFilter ?? () {},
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
                        'Recent Added List',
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
                        'Recent Added List',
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

          // Edge-to-Edge Heading Divider
          const Divider(
            color: AppColors.border,
            thickness: 1,
            height: 1,
          ),

          // Scrollable Table Area
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 380),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: constraints.maxWidth < 780 ? 780 : constraints.maxWidth),
                      child: DataTable(
                        showCheckboxColumn: false,
                        horizontalMargin: 16,
                        columnSpacing: 24,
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
                                    _selectedIds.addAll(displayed.map((m) => m.id));
                                  } else {
                                    _selectedIds.removeAll(displayed.map((m) => m.id));
                                  }
                                });
                              },
                            ),
                          ),
                          DataColumn(label: _buildHeaderCell('Masjid ID')),
                          DataColumn(label: _buildHeaderCell('Masjid Name')),
                          DataColumn(label: _buildHeaderCell('Location')),
                          DataColumn(label: _buildHeaderCell('Contact No.')),
                          DataColumn(label: _buildHeaderCell('Masjid Clock')),
                          DataColumn(label: _buildHeaderCell('Added By')),
                          DataColumn(label: _buildHeaderCell('Status')),
                          DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                        ],
                        rows: displayed.map((m) {
                          final isSel = _selectedIds.contains(m.id);

                          return DataRow(
                            selected: isSel,
                            onSelectChanged: (_) {
                              if (widget.onSelectMasjid != null) {
                                widget.onSelectMasjid!(m);
                              }
                            },
                            cells: [
                              DataCell(
                                AppCheckbox(
                                  value: isSel,
                                  onChanged: (val) {
                                    setState(() {
                                      if (val == true) {
                                        _selectedIds.add(m.id);
                                      } else {
                                        _selectedIds.remove(m.id);
                                      }
                                    });
                                  },
                                ),
                              ),
                              DataCell(
                                InkWell(
                                  onTap: () {
                                    if (widget.onSelectMasjid != null) {
                                      widget.onSelectMasjid!(m);
                                    }
                                  },
                                  child: Text(
                                    m.id,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(
                                InkWell(
                                  onTap: () {
                                    if (widget.onSelectMasjid != null) {
                                      widget.onSelectMasjid!(m);
                                    }
                                  },
                                  child: Text(
                                    m.name,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(Text(m.location, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary))),
                              DataCell(Text(m.contact, style: const TextStyle(fontSize: 11, color: AppColors.textPrimary))),
                              DataCell(_buildClockBadge(m.clockStatus)),
                              DataCell(Text(m.addedBy, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary))),
                              DataCell(StatusBadge(status: m.status)),
                              DataCell(
                                PopupMenuButton<String>(
                                  icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary, size: 18),
                                  onSelected: (val) {
                                    if (val == 'view' && widget.onSelectMasjid != null) {
                                      widget.onSelectMasjid!(m);
                                    } else if (val == 'edit' && widget.onEdit != null) {
                                      widget.onEdit!(m);
                                    } else if (val == 'delete' && widget.onDelete != null) {
                                      widget.onDelete!(m);
                                    }
                                  },
                                  itemBuilder: (context) => [
                                    const PopupMenuItem(
                                      value: 'view',
                                      child: Row(
                                        children: [
                                          Icon(Icons.visibility_outlined, size: 16),
                                          SizedBox(width: 8),
                                          Text('View Details', style: TextStyle(fontSize: 11)),
                                        ],
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'edit',
                                      child: Row(
                                        children: [
                                          Icon(Icons.edit_outlined, size: 16),
                                          SizedBox(width: 8),
                                          Text('Edit Masjid', style: TextStyle(fontSize: 11)),
                                        ],
                                      ),
                                    ),
                                    const PopupMenuItem(
                                      value: 'delete',
                                      child: Row(
                                        children: [
                                          Icon(Icons.delete_outline, size: 16, color: AppColors.error),
                                          SizedBox(width: 8),
                                          Text('Delete', style: TextStyle(color: AppColors.error, fontSize: 11)),
                                        ],
                                      ),
                                    ),
                                  ],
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
                const Text(
                  'Show rows:',
                  style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                ),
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

  static const TextStyle _headerStyle = TextStyle(
    fontSize: 10.5,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  static Widget _buildHeaderCell(String label, {bool hasSort = true}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: _headerStyle),
        if (hasSort) ...[
          const SizedBox(width: 4),
          const Icon(
            Icons.unfold_more,
            size: 13,
            color: Color(0xFF94A3B8),
          ),
        ],
      ],
    );
  }

  Widget _buildClockBadge(String status) {
    if (status == 'Online') {
      return const Text(
        'Online',
        style: TextStyle(color: AppColors.successText, fontSize: 11, fontWeight: FontWeight.w600),
      );
    } else if (status == 'Offline') {
      return const Text(
        'Offline',
        style: TextStyle(color: AppColors.errorText, fontSize: 11, fontWeight: FontWeight.w600),
      );
    }
    return const Text(
      '-',
      style: TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.bold),
    );
  }
}
