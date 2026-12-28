import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import 'confirmation_screen.dart';

class DonationFormScreen extends StatefulWidget {
  final String? initialPurpose;
  final Ngo? ngo;
  const DonationFormScreen({super.key, this.initialPurpose, this.ngo});
  @override State<DonationFormScreen> createState() => _DonationFormScreenState();
}
class _DonationFormScreenState extends State<DonationFormScreen> {
  final formKey = GlobalKey<FormState>();
  final donor = TextEditingController(text: 'ePay Donor');
  final account = TextEditingController();
  final amount = TextEditingController();
  String purpose = 'Zakat';
  String bank = 'Meezan Bank';
  Ngo? selectedNgo;
  final banks = ['Meezan Bank', 'HBL', 'UBL', 'Bank of Punjab', 'Allied Bank', 'MCB Bank'];
  @override void initState() { super.initState(); purpose = widget.initialPurpose ?? 'Zakat'; selectedNgo = widget.ngo; }
  @override void dispose() { donor.dispose(); account.dispose(); amount.dispose(); super.dispose(); }

  @override Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    selectedNgo ??= state.ngos.first;
    return Scaffold(
      appBar: AppBar(title: const Text('Make a donation')),
      body: Form(key: formKey, child: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Donation details', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        const Text('Payment purpose', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        SegmentedButton<String>(segments: const [
          ButtonSegment(value: 'Zakat', label: Text('Zakat'), icon: Icon(Icons.mosque_outlined)),
          ButtonSegment(value: 'Sadqah', label: Text('Sadqah'), icon: Icon(Icons.favorite_outline)),
        ], selected: {purpose}, onSelectionChanged: (v) => setState(() => purpose = v.first)),
        const SizedBox(height: 18),
        const Text('Select organization', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        DropdownButtonFormField<Ngo>(
          value: selectedNgo, isExpanded: true,
          items: state.ngos.map((n) => DropdownMenuItem(value: n, child: Text(n.name, overflow: TextOverflow.ellipsis))).toList(),
          onChanged: (v) => setState(() => selectedNgo = v),
          decoration: const InputDecoration(prefixIcon: Icon(Icons.apartment)),
        ),
        const SizedBox(height: 16),
        const Text('Beneficiary bank', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(value: bank, items: banks.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
          onChanged: (v) => setState(() => bank = v ?? bank)),
        const SizedBox(height: 16),
        const Text('Donor name', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextFormField(controller: donor, validator: (v) => v == null || v.trim().isEmpty ? 'Enter donor name' : null),
        const SizedBox(height: 16),
        const Text('Donor account number', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextFormField(controller: account, keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Enter account number'),
          validator: (v) => v == null || v.trim().length < 6 ? 'Enter a valid account number' : null),
        const SizedBox(height: 16),
        const Text('Amount (PKR)', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        TextFormField(controller: amount, keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(prefixText: 'PKR  ', hintText: '0.00'),
          validator: (v) { final n = double.tryParse(v ?? ''); return n == null || n <= 0 ? 'Enter an amount greater than zero' : null; }),
        const SizedBox(height: 24),
        SizedBox(height: 54, child: FilledButton(
          onPressed: () {
            if (!formKey.currentState!.validate()) return;
            Navigator.push(context, MaterialPageRoute(builder: (_) => ConfirmationScreen(
              donorName: donor.text.trim(), donorAccount: account.text.trim(),
              ngo: selectedNgo!, purpose: purpose, amount: double.parse(amount.text), bankName: bank,
            )));
          },
          child: const Text('Review donation', style: TextStyle(fontWeight: FontWeight.bold)),
        )),
      ])),
    );
  }
}
