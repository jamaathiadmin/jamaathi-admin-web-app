import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../domain/entities/digital_clock_device.dart';
import '../bloc/digital_clock_bloc.dart';
import '../bloc/digital_clock_event.dart';

class AssignDevicePage extends StatefulWidget {
  final String category;

  const AssignDevicePage({
    super.key,
    this.category = 'Masjid',
  });

  @override
  State<AssignDevicePage> createState() => _AssignDevicePageState();
}

class _AssignDevicePageState extends State<AssignDevicePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();

  final _deviceIdCtrl = TextEditingController(text: 'MC-B-0032');
  final _hardwareCtrl = TextEditingController(text: 'HW-2.1');
  final _firmwareCtrl = TextEditingController(text: 'v2.4.1');
  final _assignDateCtrl = TextEditingController(text: '08-10-2026');

  String _masjidId = 'M00321';
  final _masjidNameCtrl = TextEditingController(text: 'Jamia Masjid');
  String _distributorId = 'D00122';
  final _distributorNameCtrl = TextEditingController(text: 'ABC Digital Solutions');

  final _installDateCtrl = TextEditingController(text: '15-10-2026');
  final _remarksCtrl = TextEditingController(text: 'New clock installation');

  bool get isHome => widget.category.contains('Home');

  @override
  void dispose() {
    _deviceIdCtrl.dispose();
    _hardwareCtrl.dispose();
    _firmwareCtrl.dispose();
    _assignDateCtrl.dispose();
    _masjidNameCtrl.dispose();
    _distributorNameCtrl.dispose();
    _installDateCtrl.dispose();
    _remarksCtrl.dispose();
    super.dispose();
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _assignClock() {
    if (_formKey.currentState?.validate() ?? false) {
      final clock = DigitalClockDevice(
        deviceId: _deviceIdCtrl.text.trim(),
        clockModel: 'JAMAATHI Digital Clock Pro',
        macAddress: 'M02992929',
        hardwareVersion: _hardwareCtrl.text.trim(),
        firmwareVersion: _firmwareCtrl.text.trim(),
        productionDate: _assignDateCtrl.text.trim(),
        status: 'Active',
        masjidId: _masjidId,
        masjidName: _masjidNameCtrl.text.trim(),
        location: 'Anna Nagar, Chennai',
        distributor: _distributorNameCtrl.text.trim(),
        executive: 'Abdul Rahman',
        connection: 'Online',
        category: isHome ? 'Home Clock' : 'Masjid Clock',
      );

      context.read<DigitalClockBloc>().add(SaveClockDeviceEvent(clock));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Clock assigned to ${_masjidNameCtrl.text} successfully!'),
          backgroundColor: AppColors.success,
        ),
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
                activePage: 'Clock Management',
                onPageSelected: (_) => Navigator.of(context).pop(),
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: 'Clock Management',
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Breadcrumb Header (Figma Screenshot 2)
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const Text('Digital Clock', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        const Text(' > ', style: TextStyle(color: AppColors.textMuted)),
                        const Text('Clock Management', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                        const Text(' > ', style: TextStyle(color: AppColors.textMuted)),
                        Text(
                          isHome ? 'Assign Home Device' : 'Assign Masjid Device',
                          style: const TextStyle(fontSize: 16, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Form Container (Figma Screenshot 2)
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
                          const Text(
                            'ASSIGN INFORMATION',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary, letterSpacing: 0.5),
                          ),
                          const SizedBox(height: 16),

                          // Row 1 (4 Columns)
                          _buildGridRow([
                            _buildDropdownField('Device ID', _deviceIdCtrl.text, ['MC-B-0032', 'MC-B-0033'], (v) => setState(() => _deviceIdCtrl.text = v!)),
                            _buildTextField('Hardware Version', _hardwareCtrl, readOnly: true),
                            _buildTextField('Firmware Version', _firmwareCtrl, readOnly: true),
                            _buildDateField('Assignment Date', _assignDateCtrl),
                          ]),
                          const SizedBox(height: 16),

                          // Row 2 (4 Columns)
                          _buildGridRow([
                            _buildDropdownField(isHome ? 'Home ID' : 'Masjid ID', _masjidId, ['M00321', 'M00322'], (v) => setState(() => _masjidId = v!)),
                            _buildTextField(isHome ? 'Home Name' : 'Masjid Name', _masjidNameCtrl, readOnly: true),
                            _buildDropdownField('Distributor ID', _distributorId, ['D00122', 'D00123'], (v) => setState(() => _distributorId = v!)),
                            _buildTextField('Distributor Name', _distributorNameCtrl, readOnly: true),
                          ]),
                          const SizedBox(height: 16),

                          // Row 3 (4 Columns)
                          Row(
                            children: [
                              Expanded(child: _buildDateField('Installation Date', _installDateCtrl)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildTextField('Remarks', _remarksCtrl)),
                              const Expanded(flex: 2, child: SizedBox.shrink()),
                            ],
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
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  ),
                                  child: const Text('CANCEL', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              SizedBox(
                                height: 36,
                                child: ElevatedButton(
                                  onPressed: _assignClock,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  ),
                                  child: const Text('ASSIGN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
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
    );
  }

  Widget _buildGridRow(List<Widget> children) {
    return Row(
      children: children.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: c))).toList(),
    );
  }

  Widget _buildTextField(String label, TextEditingController ctrl, {bool readOnly = false}) {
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
}
