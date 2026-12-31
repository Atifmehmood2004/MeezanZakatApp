import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _pinController = TextEditingController();
  final _nameController = TextEditingController();
  final _accountController = TextEditingController();
  bool _unlocked = false;
  String? _pinError;
  bool _acceptsZakat = true;
  bool _acceptsDonation = true;
  String _selectedLogo = 'assets/images/ngos/default_ngo.png';

  final List<Map<String, String>> _logoOptions = const [
    {'label': 'Default NGO Logo', 'path': 'assets/images/ngos/default_ngo.png'},
    {'label': 'Alamgir Welfare', 'path': 'assets/images/ngos/alamgir.png'},
    {'label': 'Akhuwat Foundation', 'path': 'assets/images/ngos/akhuwat.png'},
    {'label': 'Alkhidmat Foundation', 'path': 'assets/images/ngos/alkhidmat.png'},
    {'label': 'Chhipa Welfare', 'path': 'assets/images/ngos/chhipa.png'},
    {'label': 'Indus Hospital', 'path': 'assets/images/ngos/indus_hospital.png'},
    {'label': 'The Citizens Foundation', 'path': 'assets/images/ngos/citizens_foundation.png'},
    {'label': 'Bait-us-Salam', 'path': 'assets/images/ngos/bait_us_salam.png'},
    {'label': 'Fatmid Foundation', 'path': 'assets/images/ngos/fatmid.png'},
  ];

  @override
  void dispose() {
    _pinController.dispose();
    _nameController.dispose();
    _accountController.dispose();
    super.dispose();
  }

  void _verifyPin() {
    if (_pinController.text.trim() == '7489') {
      setState(() {
        _unlocked = true;
        _pinError = null;
      });
    } else {
      setState(() {
        _pinError = 'Invalid admin password';
      });
    }
  }

  void _saveFoundation() {
    final name = _nameController.text.trim();
    final account = _accountController.text.trim();
    if (name.isEmpty || account.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter foundation name and account number.')),
      );
      return;
    }
    final categories = <String>[
      if (_acceptsZakat) 'Zakat',
      if (_acceptsDonation) 'Donation',
    ];
    if (categories.isEmpty) categories.add('Donation');

    context.read<AppState>().addFoundation(
          name: name,
          account: account,
          categories: categories,
          logoAsset: _selectedLogo,
        );

    _nameController.clear();
    _accountController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name added to Zakat / Fitra & Sadqaat.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel')),
      body: !_unlocked
          ? Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.admin_panel_settings, size: 64, color: Color(0xFF51246B)),
                  const SizedBox(height: 16),
                  const Text(
                    'Enter Admin Password',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _pinController,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      errorText: _pinError,
                      prefixIcon: const Icon(Icons.lock_outline),
                    ),
                    onSubmitted: (_) => _verifyPin(),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      onPressed: _verifyPin,
                      child: const Text('Unlock Admin Panel'),
                    ),
                  ),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'Add New Foundation',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Foundation Name',
                    prefixIcon: Icon(Icons.apartment),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _accountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Account Number',
                    prefixIcon: Icon(Icons.account_balance),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Categories', style: TextStyle(fontWeight: FontWeight.w600)),
                CheckboxListTile(
                  value: _acceptsZakat,
                  onChanged: (v) => setState(() => _acceptsZakat = v ?? true),
                  title: const Text('Zakat'),
                  contentPadding: EdgeInsets.zero,
                ),
                CheckboxListTile(
                  value: _acceptsDonation,
                  onChanged: (v) => setState(() => _acceptsDonation = v ?? true),
                  title: const Text('Sadqaat / Donation'),
                  contentPadding: EdgeInsets.zero,
                ),
                const SizedBox(height: 12),
                const Text('Logo (Optional - defaults to Default NGO Logo)', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedLogo,
                  items: _logoOptions
                      .map((item) => DropdownMenuItem(
                            value: item['path'],
                            child: Row(
                              children: [
                                ClipOval(
                                  child: Image.asset(
                                    item['path']!,
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(item['label']!),
                              ],
                            ),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedLogo = v ?? 'assets/images/ngos/default_ngo.png'),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 50,
                  child: FilledButton.icon(
                    onPressed: _saveFoundation,
                    icon: const Icon(Icons.add_circle_outline),
                    label: const Text('Add Foundation'),
                  ),
                ),
              ],
            ),
    );
  }
}
