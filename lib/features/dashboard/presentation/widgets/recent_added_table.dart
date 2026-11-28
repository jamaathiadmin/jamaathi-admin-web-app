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
  final Function(MasjidRecord)? onDelete;
  final Function(MasjidRecord)? onEdit;
  final Function(MasjidRecord)? onSelectMasjid;

  const RecentAddedTable({
    super.key,
    required this.masjids,
    this.onSearch,
    this.onExport,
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

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Table Toolbar with Padding
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                const Text(
                  'Recent Added List',
                  style: TextStyle(
                    fontSize: 16,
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
                        child: SvgPicture.asset(
                          AppAssets.search,
                          width: 16,
                          height: 16,
                        ),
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
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: const Text(
                      'EXPORT',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Edge-to-Edge Heading Divider (#545455)
          const Divider(
            color: Color(0xFF545455),
            thickness: 1,
            height: 1,
          ),

          // Scrollable Table Area
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 380),
            child: SingleChildScrollView(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const int numColumns = 9;
                  const double horizontalMargin = 20.0;
                  const double estimatedContentWidth = 660.0;
                  final double availableWidth = constraints.maxWidth - (horizontalMargin * 2);
                  final double computedSpacing = (availableWidth - estimatedContentWidth) / (numColumns - 1);
                  final double columnSpacing = computedSpacing.clamp(16.0, 100.0);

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
                                  fontSize: 13,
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
                              child: Text(m.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                            ),
                          ),
                          DataCell(Text(m.location, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
                          DataCell(Text(m.contact, style: const TextStyle(fontSize: 13))),
                          DataCell(_buildClockBadge(m.clockStatus)),
                          DataCell(Text(m.addedBy, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary))),
                          DataCell(StatusBadge(status: m.status)),
                          DataCell(
                            PopupMenuButton<String>(
                              icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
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
                                      Icon(Icons.visibility_outlined, size: 18),
                                      SizedBox(width: 8),
                                      Text('View Details'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit_outlined, size: 18),
                                      SizedBox(width: 8),
                                      Text('Edit Masjid'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                                      SizedBox(width: 8),
                                      Text('Delete', style: TextStyle(color: AppColors.error)),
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

          // Pagination Controls with Padding
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                const Text(
                  'Show rows:',
                  style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                ),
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

  static const TextStyle _headerStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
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
            size: 14,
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
        style: TextStyle(color: AppColors.success, fontSize: 13, fontWeight: FontWeight.w600),
      );
    } else if (status == 'Offline') {
      return const Text(
        'Offline',
        style: TextStyle(color: AppColors.error, fontSize: 13, fontWeight: FontWeight.w600),
      );
    }
    return const Text(
      '-',
      style: TextStyle(color: AppColors.textMuted, fontSize: 14, fontWeight: FontWeight.bold),
    );
  }
}
