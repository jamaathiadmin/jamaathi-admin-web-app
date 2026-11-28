import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../domain/entities/dispatch_item.dart';
import '../bloc/dispatch_bloc.dart';
import '../bloc/dispatch_event.dart';

class NewDispatchPage extends StatefulWidget {
  const NewDispatchPage({super.key});

  @override
  State<NewDispatchPage> createState() => _NewDispatchPageState();
}

class _NewDispatchPageState extends State<NewDispatchPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();

  final _orderNoCtrl = TextEditingController(text: '123-342123');
  final _dispatchDateCtrl = TextEditingController(text: '25-10-2026');
  final _distributorNameCtrl = TextEditingController(text: 'ABC Digital Solutions');

  String _distributorId = 'DST-0012';

  final List<Map<String, String>> _items = [
    {'code': 'MC-B', 'name': 'Masjid Clock-Big', 'qty': '25'},
    {'code': 'MC-S', 'name': 'Masjid Clock-Small', 'qty': '20'},
  ];

  final List<String> _validDeviceIds = [
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
    'MC-B-5312',
  ];

  final String _errorDeviceId = 'MC-B-5313';

  @override
  void dispose() {
    _orderNoCtrl.dispose();
    _dispatchDateCtrl.dispose();
    _distributorNameCtrl.dispose();
    super.dispose();
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _submitDispatch() {
    if (_formKey.currentState?.validate() ?? false) {
      final item = DispatchItem(
        orderNo: _orderNoCtrl.text.trim(),
        date: _dispatchDateCtrl.text.trim(),
        distributorId: _distributorId,
        distributorName: _distributorNameCtrl.text.trim(),
        contactPerson: 'Ahmed Rahman',
        location: 'Chennai',
        totalDevices: 45,
        dispatched: 45,
        pending: 0,
        status: 'Dispatched',
      );

      context.read<DispatchBloc>().add(SaveDispatchEvent(item));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dispatch created successfully!'), backgroundColor: AppColors.success),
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
                activePage: 'Dispatch Management',
                onPageSelected: (_) => Navigator.of(context).pop(),
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: 'Dispatch Management',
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
                    // Top Breadcrumb & Actions Header
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const Text('Dispatch Management', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        const Text(' > ', style: TextStyle(color: AppColors.textMuted)),
                        const Text('New Dispatch', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                        const Spacer(),
                        SizedBox(
                          width: 200,
                          height: 36,
                          child: TextField(
                            style: const TextStyle(fontSize: 13),
                            decoration: InputDecoration(
                              hintText: 'Search anything...',
                              hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(10),
                                child: SvgPicture.asset(AppAssets.search, width: 16, height: 16),
                              ),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.border)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: UnconstrainedBox(
                            child: SvgPicture.asset(AppAssets.notification, width: 18, height: 18),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: AppColors.primaryLight,
                          child: Icon(Icons.person, size: 20, color: AppColors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Main Form Card (Figma Screenshot 1)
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
                          // SECTION 1: DISPATCH INFORMATION
                          const Text(
                            'DISPATCH INFORMATION',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary, letterSpacing: 0.5),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(child: _buildTextField('Order No. (Manual) *', _orderNoCtrl, required: true)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildDateField('Dispatch Date *', _dispatchDateCtrl)),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildDropdownField('Distributor ID', _distributorId, ['DST-0012', 'DST-0013', 'DST-0014'], (v) {
                                  if (v != null) setState(() => _distributorId = v);
                                }),
                              ),
                              const SizedBox(width: 12),
                              Expanded(child: _buildTextField('Distributor Name', _distributorNameCtrl, readOnly: true)),
                            ],
                          ),
                          const SizedBox(height: 28),

                          // SECTION 2: AREA ASSIGNMENT / DISPATCH ITEMS
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'AREA ASSIGNMENT',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary, letterSpacing: 0.5),
                              ),
                              SizedBox(
                                height: 32,
                                child: OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.primary,
                                    side: const BorderSide(color: AppColors.primary, width: 1.5),
                                    padding: const EdgeInsets.symmetric(horizontal: 14),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  ),
                                  child: const Text('ADD', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Left Table (Product Code, Name, Qty)
                              Expanded(
                                flex: 5,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                        color: AppColors.background,
                                        child: const Row(
                                          children: [
                                            Expanded(child: Text('Product Code', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary))),
                                            Expanded(flex: 2, child: Text('Product Name', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary))),
                                            Expanded(child: Text('Device Quantity', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textSecondary))),
                                            SizedBox(width: 32),
                                          ],
                                        ),
                                      ),
                                      const Divider(height: 1),
                                      ..._items.map((item) => Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        child: Row(
                                          children: [
                                            Expanded(child: Text(item['code']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
                                            Expanded(flex: 2, child: Text(item['name']!, style: const TextStyle(fontSize: 12))),
                                            Expanded(
                                              child: SizedBox(
                                                height: 32,
                                                child: TextFormField(
                                                  initialValue: item['qty'],
                                                  style: const TextStyle(fontSize: 12),
                                                  decoration: InputDecoration(
                                                    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: AppColors.border)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.textMuted),
                                              onPressed: () {},
                                            ),
                                          ],
                                        ),
                                      )),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),

                              // Right Box (Device IDs Pills & Bulk Upload)
                              Expanded(
                                flex: 6,
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text('Device IDs', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                          SizedBox(
                                            height: 30,
                                            child: OutlinedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(Icons.upload_file_outlined, size: 14),
                                              label: const Text('BULK UPLOAD', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                                              style: OutlinedButton.styleFrom(
                                                foregroundColor: AppColors.primary,
                                                side: const BorderSide(color: AppColors.primary, width: 1.2),
                                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),

                                      // Device ID Pills Grid
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 6,
                                        children: [
                                          ..._validDeviceIds.map((id) => Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: const Color(0x1427AE60),
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(color: const Color(0xFF27AE60), width: 1),
                                            ),
                                            child: Text(
                                              id,
                                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF27AE60)),
                                            ),
                                          )),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: const Color(0x14FF383C),
                                              borderRadius: BorderRadius.circular(12),
                                              border: Border.all(color: const Color(0xFFFF383C), width: 1),
                                            ),
                                            child: Text(
                                              _errorDeviceId,
                                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFFF383C)),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Text('$_errorDeviceId is already sold', style: const TextStyle(fontSize: 11, color: AppColors.error, fontWeight: FontWeight.w500)),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Summary Fields (Product Models & Total Devices)
                          Row(
                            children: [
                              SizedBox(
                                width: 220,
                                child: _buildTextField('Product Models', TextEditingController(text: '2'), readOnly: true),
                              ),
                              const SizedBox(width: 16),
                              SizedBox(
                                width: 220,
                                child: _buildTextField('Total Devices', TextEditingController(text: '45'), readOnly: true),
                              ),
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
                                  onPressed: _submitDispatch,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  ),
                                  child: const Text('SUBMIT', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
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
}
