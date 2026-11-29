import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../../dashboard/presentation/widgets/header.dart';
import '../../domain/entities/executive_detail.dart';
import '../../domain/entities/assigned_area.dart';
import '../bloc/executive_bloc.dart';
import '../bloc/executive_event.dart';

class AddExecutivePage extends StatefulWidget {
  const AddExecutivePage({super.key});

  @override
  State<AddExecutivePage> createState() => _AddExecutivePageState();
}

class _AddExecutivePageState extends State<AddExecutivePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _idCtrl = TextEditingController(text: 'E00015');
  final _nameCtrl = TextEditingController(text: 'Abdul Rahman');
  final _dobCtrl = TextEditingController(text: '15 Aug 1995');
  final _mobileCtrl = TextEditingController(text: '+91 98888 88888');
  final _whatsappCtrl = TextEditingController(text: '+91 98888 88888');
  final _emailCtrl = TextEditingController(text: 'abdul.rahman@jamaath.com');
  final _aadharCtrl = TextEditingController(text: '4545 8484 4545 1515');
  final _panCtrl = TextEditingController(text: 'AE0454544554');
  final _addr1Ctrl = TextEditingController(text: '24, 2nd Street');
  final _addr2Ctrl = TextEditingController(text: 'Anna Nagar West');
  final _pincodeCtrl = TextEditingController(text: '600040');
  final _areaCtrl = TextEditingController(text: 'Anna Nagar');
  final _cityCtrl = TextEditingController(text: 'Chennai');
  final _stateCtrl = TextEditingController(text: 'Tamil Nadu');

  String _gender = 'Male';
  String _bloodGroup = 'O+';
  String _country = 'India';
  String _designation = 'Sales Executive';
  String _department = 'Sales & Masjid Operations';
  String _employmentType = 'Full Time';
  String _joiningDate = '25 Sep 2026';
  String _reportingManager = 'Mohammed Ibrahim (ED0011)';
  String _status = 'Active';

  bool _isIndependent = false;
  String _distributorId = 'DST-0812';
  final _distributorNameCtrl = TextEditingController(text: 'ABC Digital Solutions');
  String _distributorDate = '12 Jan 2025';

  final List<AssignedArea> _assignedAreas = [
    const AssignedArea(areaName: 'Anna Nagar', pinCode: '600040', district: 'Chennai', state: 'Tamilnadu', country: 'India'),
    const AssignedArea(areaName: 'Koyambedu', pinCode: '600107', district: 'Chennai', state: 'Tamilnadu', country: 'India'),
  ];

  @override
  void dispose() {
    _idCtrl.dispose();
    _nameCtrl.dispose();
    _dobCtrl.dispose();
    _mobileCtrl.dispose();
    _whatsappCtrl.dispose();
    _emailCtrl.dispose();
    _aadharCtrl.dispose();
    _panCtrl.dispose();
    _addr1Ctrl.dispose();
    _addr2Ctrl.dispose();
    _pincodeCtrl.dispose();
    _areaCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _distributorNameCtrl.dispose();
    super.dispose();
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _saveExecutive() {
    if (_formKey.currentState?.validate() ?? false) {
      final exec = ExecutiveDetail(
        id: _idCtrl.text.trim(),
        name: _nameCtrl.text.trim(),
        dob: _dobCtrl.text.trim(),
        gender: _gender,
        mobile: _mobileCtrl.text.trim(),
        whatsapp: _whatsappCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        bloodGroup: _bloodGroup,
        aadharNo: _aadharCtrl.text.trim(),
        panNo: _panCtrl.text.trim(),
        addressLine1: _addr1Ctrl.text.trim(),
        addressLine2: _addr2Ctrl.text.trim(),
        pincode: _pincodeCtrl.text.trim(),
        area: _areaCtrl.text.trim(),
        city: _cityCtrl.text.trim(),
        state: _stateCtrl.text.trim(),
        country: _country,
        designation: _designation,
        department: _department,
        employmentType: _employmentType,
        joiningDate: _joiningDate,
        reportingManager: _reportingManager,
        status: _status,
        distributorId: _distributorId,
        distributorName: _distributorNameCtrl.text.trim(),
        distributorAssignedDate: _distributorDate,
        isIndependent: _isIndependent,
        assignedAreas: _assignedAreas,
        masjidsAdded: 12,
        clockInstalled: 04,
        visitsMonth: 32,
        assignedMasjids: 18,
        pendingFollowups: 4,
        activeLeads: 11,
      );

      context.read<ExecutiveBloc>().add(SaveExecutiveEvent(exec));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Executive saved successfully!'), backgroundColor: AppColors.success),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 1024;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      drawer: isDesktop
          ? null
          : Drawer(
              child: Sidebar(
                activePage: 'Executive',
                onPageSelected: (_) => Navigator.of(context).pop(),
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: 'Executive',
              onPageSelected: (page) {
                if (page == 'Overview') {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const DashboardPage()),
                  );
                } else {
                  Navigator.of(context).pop();
                }
              },
              onLogout: _handleLogout,
            ),
          Expanded(
            child: Column(
              children: [
                Header(
                  title: 'Add Executive',
                  subtitle: 'Create a new sales executive account.',
                  onMenuPressed: isDesktop ? null : () => _scaffoldKey.currentState?.openDrawer(),
                  onLogout: _handleLogout,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Breadcrumb
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_back),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                              const Text('Executive', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                              const Text(' > ', style: TextStyle(color: AppColors.textMuted)),
                              const Text('Add Executive', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Form Card Container
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // SECTION 1: PERSONAL INFORMATION
                                _buildSectionHeader('PERSONAL INFORMATION'),
                                const SizedBox(height: 16),
                                _buildGridRow([
                                  _buildTextField('Executive ID', _idCtrl, readOnly: true),
                                  _buildTextField('Full Name *', _nameCtrl, required: true),
                                  _buildDateField('Date of Birth', _dobCtrl),
                                  _buildDropdownField('Gender', _gender, ['Male', 'Female'], (v) => setState(() => _gender = v!)),
                                ]),
                                const SizedBox(height: 16),
                                _buildGridRow([
                                  _buildTextField('Mobile Number *', _mobileCtrl, required: true),
                                  _buildTextField('WhatsApp Number', _whatsappCtrl),
                                  _buildTextField('Email Address *', _emailCtrl, required: true),
                                  _buildDropdownField('Blood Group', _bloodGroup, ['A+', 'B+', 'O+', 'AB+'], (v) => setState(() => _bloodGroup = v!)),
                                ]),
                                const SizedBox(height: 16),
                                _buildGridRow([
                                  _buildTextField('Aadhar No.', _aadharCtrl),
                                  _buildTextField('Pan card No.', _panCtrl),
                                  _buildTextField('Address Line 1 *', _addr1Ctrl, required: true),
                                  _buildTextField('Address Line 2', _addr2Ctrl),
                                ]),
                                const SizedBox(height: 16),
                                _buildGridRow([
                                  _buildTextField('Pincode *', _pincodeCtrl, required: true),
                                  _buildTextField('Area *', _areaCtrl, required: true),
                                  _buildTextField('City *', _cityCtrl, required: true),
                                  _buildTextField('State *', _stateCtrl, required: true),
                                ]),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildDropdownField('Country *', _country, ['India'], (v) => setState(() => _country = v!)),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      flex: 3,
                                      child: Row(
                                        children: [
                                          const CircleAvatar(
                                            radius: 20,
                                            backgroundColor: AppColors.primaryLight,
                                            child: Icon(Icons.person, color: AppColors.primary),
                                          ),
                                          const SizedBox(width: 12),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: const [
                                              Text('Upload Profile', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                                              Text('Pick a photo up to 10MB', style: TextStyle(fontSize: 10, color: AppColors.textMuted)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 28),

                                // SECTION 2: EMPLOYMENT INFORMATION
                                _buildSectionHeader('EMPLOYMENT INFORMATION'),
                                const SizedBox(height: 16),
                                _buildGridRow([
                                  _buildDropdownField('Designation *', _designation, ['Sales Executive', 'Area Manager'], (v) => setState(() => _designation = v!)),
                                  _buildDropdownField('Department *', _department, ['Sales & Masjid Operations', 'Operations'], (v) => setState(() => _department = v!)),
                                  _buildDropdownField('Employment Type', _employmentType, ['Full Time', 'Part Time'], (v) => setState(() => _employmentType = v!)),
                                  _buildDateField('Joining Date *', TextEditingController(text: _joiningDate)),
                                ]),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildDropdownField('Reporting Manager *', _reportingManager, ['Mohammed Ibrahim (ED0011)'], (v) => setState(() => _reportingManager = v!)),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: _buildDropdownField('Employment Status', _status, ['Active', 'Inactive'], (v) => setState(() => _status = v!)),
                                    ),
                                    const Expanded(flex: 2, child: SizedBox.shrink()),
                                  ],
                                ),
                                const SizedBox(height: 28),

                                // SECTION 3: DISTRIBUTOR ASSIGNMENT
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    _buildSectionHeader('DISTRIBUTOR ASSIGNMENT'),
                                    Row(
                                      children: [
                                        Switch(
                                          value: _isIndependent,
                                          activeColor: AppColors.primary,
                                          onChanged: (v) => setState(() => _isIndependent = v),
                                        ),
                                        const SizedBox(width: 8),
                                        const Text('Independent Employee', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                _buildGridRow([
                                  _buildDropdownField('Distributor ID', _distributorId, ['DST-0812'], (v) => setState(() => _distributorId = v!)),
                                  _buildTextField('Distributor', _distributorNameCtrl),
                                  _buildDateField('Assigned Date', TextEditingController(text: _distributorDate)),
                                  const SizedBox.shrink(),
                                ]),
                                const SizedBox(height: 28),

                                // SECTION 4: AREA ASSIGNMENT
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    _buildSectionHeader('AREA ASSIGNMENT'),
                                    SizedBox(
                                      height: 32,
                                      child: OutlinedButton.icon(
                                        onPressed: () {},
                                        icon: const Icon(Icons.add, size: 14),
                                        label: const Text('ADD', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: AppColors.primary,
                                          side: const BorderSide(color: AppColors.primary),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                DataTable(
                                  headingRowHeight: 36,
                                  dataRowMinHeight: 40,
                                  dataRowMaxHeight: 44,
                                  columns: [
                                    DataColumn(label: _buildHeaderCell('Area Name')),
                                    DataColumn(label: _buildHeaderCell('Pin Code')),
                                    DataColumn(label: _buildHeaderCell('District')),
                                    DataColumn(label: _buildHeaderCell('State')),
                                    DataColumn(label: _buildHeaderCell('Country')),
                                    DataColumn(label: _buildHeaderCell('Action', hasSort: false)),
                                  ],
                                  rows: _assignedAreas.map((area) {
                                    return DataRow(
                                      cells: [
                                        DataCell(Text(area.areaName, style: const TextStyle(fontSize: 13))),
                                        DataCell(Text(area.pinCode, style: const TextStyle(fontSize: 13))),
                                        DataCell(Text(area.district, style: const TextStyle(fontSize: 13))),
                                        DataCell(Text(area.state, style: const TextStyle(fontSize: 13))),
                                        DataCell(Text(area.country, style: const TextStyle(fontSize: 13))),
                                        DataCell(
                                          IconButton(
                                            icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.textMuted),
                                            onPressed: () {
                                              setState(() => _assignedAreas.remove(area));
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                                const SizedBox(height: 32),

                                // Footer Action Buttons
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                      height: 36,
                                      child: OutlinedButton(
                                        onPressed: () => Navigator.of(context).pop(),
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: AppColors.textSecondary,
                                          side: const BorderSide(color: AppColors.border),
                                          padding: const EdgeInsets.symmetric(horizontal: 20),
                                        ),
                                        child: const Text('CANCEL', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    SizedBox(
                                      height: 36,
                                      child: ElevatedButton(
                                        onPressed: _saveExecutive,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: AppColors.primary,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(horizontal: 24),
                                        ),
                                        child: const Text('SAVE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildGridRow(List<Widget> children) {
    return Row(
      children: children.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: c))).toList(),
    );
  }

  Widget _buildTextField(String label, TextEditingController ctrl, {bool required = false, bool readOnly = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        SizedBox(
          height: 36,
          child: TextFormField(
            controller: ctrl,
            readOnly: readOnly,
            validator: (v) => required && (v == null || v.trim().isEmpty) ? 'Required' : null,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
            decoration: InputDecoration(
              fillColor: readOnly ? AppColors.background : AppColors.surface,
              filled: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.border)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField(String label, TextEditingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        SizedBox(
          height: 36,
          child: TextFormField(
            controller: ctrl,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              suffixIcon: UnconstrainedBox(
                child: SvgPicture.asset(AppAssets.calendar, width: 14, height: 14),
              ),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.border)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColors.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: items.contains(value) ? value : items.first,
              icon: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: SvgPicture.asset(AppAssets.chevronDown, width: 12, height: 12),
              ),
              style: const TextStyle(fontSize: 12, color: AppColors.textPrimary, fontWeight: FontWeight.w500),
              onChanged: onChanged,
              items: items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderCell(String label, {bool hasSort = true}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
        ),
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
}
