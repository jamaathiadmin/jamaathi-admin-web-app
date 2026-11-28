import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/widgets/sidebar.dart';
import '../../domain/entities/distributor.dart';
import '../bloc/distributor_bloc.dart';
import '../bloc/distributor_event.dart';

class AddDistributorPage extends StatefulWidget {
  const AddDistributorPage({super.key});

  @override
  State<AddDistributorPage> createState() => _AddDistributorPageState();
}

class _AddDistributorPageState extends State<AddDistributorPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();

  final _idCtrl = TextEditingController(text: 'DST-0012');
  final _nameCtrl = TextEditingController(text: 'ABC Digital Solutions');
  final _businessNameCtrl = TextEditingController(text: 'Digital & Islamic Technology Solutions');
  final _contactPersonCtrl = TextEditingController(text: 'Ahmed Rahman');
  final _mobileCtrl = TextEditingController(text: '+91 98888 88888');
  final _whatsappCtrl = TextEditingController(text: '+91 98888 88888');
  final _emailCtrl = TextEditingController(text: 'ahmed@abcdigitalsolutions.in');
  final _addr1Ctrl = TextEditingController(text: 'No. 24, 2nd Floor, 3rd Avenue');
  final _addr2Ctrl = TextEditingController(text: 'Anna Nagar East');
  final _gstCtrl = TextEditingController(text: '33ABCDE1234F1Z5');
  final _regNoCtrl = TextEditingController(text: 'U72900TN2025PTC145678');
  final _panCtrl = TextEditingController(text: 'ABCDE1234F');
  final _pincodeCtrl = TextEditingController(text: '600040');
  final _areaCtrl = TextEditingController(text: 'Anna Nagar');
  final _cityCtrl = TextEditingController(text: 'Chennai');
  final _stateCtrl = TextEditingController(text: 'Tamil Nadu');

  final _agreementNoCtrl = TextEditingController(text: 'JAM-DST-2025-0012');
  final _agreementTypeCtrl = TextEditingController(text: 'Digital Clock Distribution Partner');
  final _agreementStartCtrl = TextEditingController(text: '12 Jan 2025');
  final _agreementEndCtrl = TextEditingController(text: '11 Jan 2027');
  final _signedDistributorCtrl = TextEditingController(text: 'Ahmed Rahman');
  final _signedJamaathCtrl = TextEditingController(text: 'Mohammed Ibrahim');

  final _accHolderCtrl = TextEditingController(text: 'ABC Digital Solutions');
  final _bankNameCtrl = TextEditingController(text: 'HDFC Bank');
  final _accNoCtrl = TextEditingController(text: 'XXXX XXXX 4567');
  final _branchCtrl = TextEditingController(text: 'Anna Nagar East');
  final _ifscCtrl = TextEditingController(text: 'HDFC0001234');
  final _upiCtrl = TextEditingController(text: 'abcdigital@hdfcbank');

  String _country = 'India';
  String _agreementStatus = 'Active';
  String _accountType = 'Current Account';

  @override
  void dispose() {
    _idCtrl.dispose();
    _nameCtrl.dispose();
    _businessNameCtrl.dispose();
    _contactPersonCtrl.dispose();
    _mobileCtrl.dispose();
    _whatsappCtrl.dispose();
    _emailCtrl.dispose();
    _addr1Ctrl.dispose();
    _addr2Ctrl.dispose();
    _gstCtrl.dispose();
    _regNoCtrl.dispose();
    _panCtrl.dispose();
    _pincodeCtrl.dispose();
    _areaCtrl.dispose();
    _cityCtrl.dispose();
    _stateCtrl.dispose();
    _agreementNoCtrl.dispose();
    _agreementTypeCtrl.dispose();
    _agreementStartCtrl.dispose();
    _agreementEndCtrl.dispose();
    _signedDistributorCtrl.dispose();
    _signedJamaathCtrl.dispose();
    _accHolderCtrl.dispose();
    _bankNameCtrl.dispose();
    _accNoCtrl.dispose();
    _branchCtrl.dispose();
    _ifscCtrl.dispose();
    _upiCtrl.dispose();
    super.dispose();
  }

  void _handleLogout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void _saveDistributor() {
    if (_formKey.currentState?.validate() ?? false) {
      final distributor = Distributor(
        id: _idCtrl.text.trim(),
        name: _nameCtrl.text.trim(),
        businessName: _businessNameCtrl.text.trim(),
        contactPerson: _contactPersonCtrl.text.trim(),
        mobile: _mobileCtrl.text.trim(),
        whatsapp: _whatsappCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        country: _country,
        state: _stateCtrl.text.trim(),
        city: _cityCtrl.text.trim(),
        area: _areaCtrl.text.trim(),
        pincode: _pincodeCtrl.text.trim(),
        addressLine1: _addr1Ctrl.text.trim(),
        addressLine2: _addr2Ctrl.text.trim(),
        gstNumber: _gstCtrl.text.trim(),
        registrationNo: _regNoCtrl.text.trim(),
        pan: _panCtrl.text.trim(),
        agreementNo: _agreementNoCtrl.text.trim(),
        agreementType: _agreementTypeCtrl.text.trim(),
        agreementStart: _agreementStartCtrl.text.trim(),
        agreementEnd: _agreementEndCtrl.text.trim(),
        signedByDistributor: _signedDistributorCtrl.text.trim(),
        signedByJamaath: _signedJamaathCtrl.text.trim(),
        agreementStatus: _agreementStatus,
        accountHolder: _accHolderCtrl.text.trim(),
        bankName: _bankNameCtrl.text.trim(),
        accountNumber: _accNoCtrl.text.trim(),
        accountType: _accountType,
        branch: _branchCtrl.text.trim(),
        ifsc: _ifscCtrl.text.trim(),
        upiId: _upiCtrl.text.trim(),
        executivesCount: 2,
        clocksInHand: 88,
        clocksSold: 24,
        totalClocks: 112,
        districtsAssigned: 2,
        status: 'Active',
      );

      context.read<DistributorBloc>().add(SaveDistributorEvent(distributor));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Distributor saved successfully!'), backgroundColor: AppColors.success),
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
                activePage: 'Distributors',
                onPageSelected: (_) => Navigator.of(context).pop(),
                onLogout: _handleLogout,
              ),
            ),
      body: Row(
        children: [
          if (isDesktop)
            Sidebar(
              activePage: 'Distributors',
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
                    // Breadcrumb Header
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        const Text('Distributors', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                        const Text(' > ', style: TextStyle(color: AppColors.textMuted)),
                        const Text('Add Distributor', style: TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Form Container (Figma Screenshots 2 & 3)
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
                          // SECTION 1: DISTRIBUTOR INFORMATION
                          _buildSectionHeader('DISTRIBUTOR INFORMATION'),
                          const SizedBox(height: 16),
                          _buildGridRow([
                            _buildTextField('Distributor ID', _idCtrl, readOnly: true),
                            _buildTextField('Distributor Name *', _nameCtrl, required: true),
                            _buildTextField('Business Name', _businessNameCtrl),
                            _buildTextField('Primary Contact Person *', _contactPersonCtrl, required: true),
                          ]),
                          const SizedBox(height: 16),
                          _buildGridRow([
                            _buildTextField('Mobile Number *', _mobileCtrl, required: true),
                            _buildTextField('WhatsApp Number', _whatsappCtrl),
                            _buildTextField('Email Address *', _emailCtrl, required: true),
                            _buildDropdownField('Country *', _country, ['India'], (v) => setState(() => _country = v!)),
                          ]),
                          const SizedBox(height: 16),
                          _buildGridRow([
                            _buildTextField('State *', _stateCtrl, required: true),
                            _buildTextField('City *', _cityCtrl, required: true),
                            _buildTextField('Area *', _areaCtrl, required: true),
                            _buildTextField('Pincode *', _pincodeCtrl, required: true),
                          ]),
                          const SizedBox(height: 16),
                          _buildGridRow([
                            _buildTextField('Address Line 1 *', _addr1Ctrl, required: true),
                            _buildTextField('Address Line 2', _addr2Ctrl),
                            _buildTextField('GST Number', _gstCtrl),
                            _buildTextField('Business Registration No.', _regNoCtrl),
                          ]),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(child: _buildTextField('PAN', _panCtrl)),
                              const SizedBox(width: 12),
                              Expanded(
                                flex: 3,
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Row(
                                    children: const [
                                      Icon(Icons.insert_drive_file_outlined, size: 20, color: AppColors.primary),
                                      SizedBox(width: 10),
                                      Text('Company Profile (image.png 250 KB)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                                      Spacer(),
                                      Icon(Icons.delete_outline, size: 18, color: AppColors.textMuted),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),

                          // SECTION 2: DISTRIBUTOR AGREEMENT
                          _buildSectionHeader('DISTRIBUTOR AGREEMENT'),
                          const SizedBox(height: 16),
                          _buildGridRow([
                            _buildTextField('Agreement Number', _agreementNoCtrl),
                            _buildTextField('Agreement Type', _agreementTypeCtrl),
                            _buildDateField('Agreement Start Date *', _agreementStartCtrl),
                            _buildDateField('Agreement End Date *', _agreementEndCtrl),
                          ]),
                          const SizedBox(height: 16),
                          _buildGridRow([
                            _buildTextField('Signed By Distributor', _signedDistributorCtrl),
                            _buildTextField('Signed By JAMAATHI', _signedJamaathCtrl),
                            _buildTextField('Agreement Document', TextEditingController(text: 'ABC_Digital_Solutions_Agreement.pdf')),
                            _buildDropdownField('Agreement Status', _agreementStatus, ['Active', 'Inactive'], (v) => setState(() => _agreementStatus = v!)),
                          ]),
                          const SizedBox(height: 28),

                          // SECTION 3: BANK DETAILS
                          _buildSectionHeader('BANK DETAILS'),
                          const SizedBox(height: 16),
                          _buildGridRow([
                            _buildTextField('Account Holder Name', _accHolderCtrl),
                            _buildTextField('Bank Name', _bankNameCtrl),
                            _buildTextField('Account Number', _accNoCtrl),
                            _buildDropdownField('Account Type', _accountType, ['Current Account', 'Savings Account'], (v) => setState(() => _accountType = v!)),
                          ]),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(child: _buildTextField('Branch', _branchCtrl)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildTextField('IFSC', _ifscCtrl)),
                              const SizedBox(width: 12),
                              Expanded(child: _buildTextField('UPI ID', _upiCtrl)),
                              const Expanded(child: SizedBox.shrink()),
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
                                  onPressed: _saveDistributor,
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
}
