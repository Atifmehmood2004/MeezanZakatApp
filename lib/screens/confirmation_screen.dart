import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import 'receipt_screen.dart';

class ConfirmationScreen extends StatefulWidget {
  final String donorName, donorAccount, purpose, bankName;
  final Ngo ngo;
  final double amount;
  const ConfirmationScreen({super.key, required this.donorName, required this.donorAccount,
    required this.purpose, required this.bankName, required this.ngo, required this.amount});
  @override State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}
class _ConfirmationScreenState extends State<ConfirmationScreen> {
  bool saving = false;
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Review donation')),
    body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Icon(Icons.fact_check_outlined, size: 56, color: Color(0xFF16845B)),
      const SizedBox(height: 12),
      const Text('Confirm your details', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 20),
      _line('Donor', widget.donorName), _line('Organization', widget.ngo.name),
      _line('Beneficiary bank', widget.bankName), _line('Purpose', widget.purpose),
      _line('Donor account', widget.donorAccount),
      _line('Beneficiary account', widget.ngo.account),
      _line('Amount', 'PKR ${widget.amount.toStringAsFixed(2)}', strong: true),
      const Spacer(),
      const Text('Confirming creates a saved ePay donation record. It does not initiate a bank transfer.',
        textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 12)),
      const SizedBox(height: 12),
      SizedBox(height: 52, child: FilledButton(
        onPressed: saving ? null : () async {
          setState(() => saving = true);
          final donation = await context.read<AppState>().createDonation(
            donorName: widget.donorName, donorAccount: widget.donorAccount,
            ngo: widget.ngo, purpose: widget.purpose, amount: widget.amount, bankName: widget.bankName,
          );
          if (!mounted) return;
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ReceiptScreen(donation: donation, justCreated: true)));
        },
        child: saving ? const CircularProgressIndicator() : const Text('Confirm donation'),
      )),
    ])),
  );
  Widget _line(String label, String value, {bool strong = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Text(label, style: const TextStyle(color: Colors.grey))),
      const SizedBox(width: 12),
      Expanded(child: Text(value, textAlign: TextAlign.end, style: TextStyle(fontWeight: strong ? FontWeight.bold : FontWeight.w600))),
    ]),
  );
}
