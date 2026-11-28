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

class AddClockPage extends StatefulWidget {
  final String category;

  const AddClockPage({
    super.key,
    this.category = 'Masjid',
  });

  @override
  State<AddClockPage> createState() => _AddClockPageState();
}

class _AddClockPageState extends State<AddClockPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _deviceIdCtrl;
  late TextEditingController _macAddrCtrl;
  late TextEditingController _firmwareCtrl;
  late TextEditingController _hardwareCtrl;
  late TextEditingController _dateCtrl;

  late String _productCode;
  late String _clockModel;
  String _displayType = 'LED Digital Display';
  String _screenSize = '32 Inch';
  late String _category;
  String _status = 'Available';

  bool get isHome => widget.category.contains('Home');

  @override
  void initState() {
    super.initState();
    _deviceIdCtrl = TextEditingController(text: isHome ? 'HC-B-1022' : 'MC-B-0032');
    _macAddrCtrl = TextEditingController(text: 'M02992929');
    _firmwareCtrl = TextEditingController(text: 'v2.4.1');
    _hardwareCtrl = TextEditingController(text: 'HW-2.1');
    _dateCtrl = TextEditingController(text: '15 Aug 2026');

    _productCode = isHome ? 'HC - B' : 'MC - B';
    _clockModel = isHome ? 'Home Clock - Big' : 'Masjid Clock - Big';
    _category = isHome ? 'Home Clock' : 'Masjid Clock';
  }

  @override
  void dispose() {
    _deviceIdCtrl.dispose();
    _macAddrCtrl.dispose();
    _firmwareCtrl.dispose();
    _hardwareCtrl.dispose();
    _dateCtrl.dispose();
    super.dispose();
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _saveClock() {
    if (_formKey.currentState?.validate() ?? false) {
      final clock = DigitalClockDevice(
        deviceId: _deviceIdCtrl.text.trim(),
        productCode: _productCode,
        clockModel: _clockModel,
        macAddress: _macAddrCtrl.text.trim(),
        hardwareVersion: _hardwareCtrl.text.trim(),
        firmwareVersion: _firmwareCtrl.text.trim(),
        displayType: _displayType,
        screenSize: _screenSize,
        category: _category,
        productionDate: _dateCtrl.text.trim(),
        status: _status == 'Available' ? 'Active' : _status,
      );

      context.read<DigitalClockBloc>().add(SaveClockDeviceEvent(clock));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${isHome ? "Home" : "Masjid"} clock saved successfully!'),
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
                activePage: 'Digital Clock',
                onPageSelected: (_) => Navigator.of(context).pop(),
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: 'Digital Clock',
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
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Breadcrumb Header Row (Figma Screenshot 2)
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const Text('Digital Clock', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        const Text(' > ', style: TextStyle(color: AppColors.textMuted)),
                        Text(isHome ? 'Home Clock' : 'Masjid Clock', style: const TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                        const Text(' > ', style: TextStyle(color: AppColors.textMuted)),
                        Text(isHome ? 'Add Home Clock' : 'Add Masjid Clock', style: const TextStyle(fontSize: 16, color: AppColors.textSecondary)),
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
                            'DEVICE INFORMATION',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary, letterSpacing: 0.5),
                          ),
                          const SizedBox(height: 16),

                          // Row 1 (4 Columns)
                          _buildGridRow([
                            _buildTextField('Device ID', _deviceIdCtrl, required: true),
                            _buildDropdownField('Product Code', _productCode, isHome ? ['HC - B', 'HC - S'] : ['MC - B', 'MC - S'], (v) => setState(() => _productCode = v!)),
                            _buildDropdownField('Clock Model', _clockModel, isHome ? ['Home Clock - Big', 'Home Clock - Standard'] : ['Masjid Clock - Big', 'Masjid Clock - Standard'], (v) => setState(() => _clockModel = v!)),
                            _buildTextField('MAC Address', _macAddrCtrl),
                          ]),
                          const SizedBox(height: 16),

                          // Row 2 (4 Columns)
                          _buildGridRow([
                            _buildTextField('Firmware Version', _firmwareCtrl),
                            _buildTextField('Hardware Version', _hardwareCtrl),
                            _buildDropdownField('Display Type', _displayType, ['LED Digital Display', 'LCD Display'], (v) => setState(() => _displayType = v!)),
                            _buildDropdownField('Screen Size', _screenSize, ['32 Inch', '40 Inch', '24 Inch'], (v) => setState(() => _screenSize = v!)),
                          ]),
                          const SizedBox(height: 16),

                          // Row 3 (4 Columns)
                          _buildGridRow([
                            _buildDropdownField('Device Category', _category, ['Home Clock', 'Masjid Clock'], (v) => setState(() => _category = v!)),
                            _buildDateField('Production Date', _dateCtrl),
                            _buildDropdownField('Status', _status, ['Available', 'Assigned', 'Inactive'], (v) => setState(() => _status = v!)),
                            const SizedBox.shrink(),
                          ]),
                          const SizedBox(height: 32),

                          // Footer Action Buttons (Figma Screenshot 2)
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
                                  onPressed: _saveClock,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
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
    );
  }

  Widget _buildGridRow(List<Widget> children) {
    return Row(
      children: children.map((c) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: c))).toList(),
    );
  }

  Widget _buildTextField(String label, TextEditingController ctrl, {bool required = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        SizedBox(
          height: 36,
          child: TextFormField(
            controller: ctrl,
            validator: (v) => required && (v == null || v.trim().isEmpty) ? 'Required' : null,
            style: const TextStyle(fontSize: 12, color: AppColors.textPrimary),
            decoration: InputDecoration(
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
