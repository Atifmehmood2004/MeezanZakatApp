import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../models/donation.dart';
import 'donation_form_screen.dart';
import 'receipt_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final recent = state.donations.take(3).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('ePay', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 25)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded))]),
      body: ListView(padding: const EdgeInsets.fromLTRB(18, 8, 18, 24), children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF51246B), Color(0xFF75418A)]),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('MAKE A DIFFERENCE TODAY', style: TextStyle(color: Colors.white70, letterSpacing: 1.1, fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Your generosity\ncan change lives.', style: TextStyle(color: Colors.white, fontSize: 25, height: 1.2, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF51246B)),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DonationFormScreen())),
              icon: const Icon(Icons.favorite), label: const Text('Donate now'),
            ),
          ]),
        ),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(child: _summary('Total donations', 'PKR ${NumberFormat('#,##0').format(state.totalDonated)}', Icons.volunteer_activism, const Color(0xFF16845B))),
          const SizedBox(width: 12),
          Expanded(child: _summary('Transactions', '${state.donations.length}', Icons.receipt_long, const Color(0xFF51246B))),
        ]),
        const SizedBox(height: 24),
        const Text('Choose a purpose', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _purpose(context, 'Zakat', Icons.mosque_outlined)),
          const SizedBox(width: 12),
          Expanded(child: _purpose(context, 'Sadqah', Icons.volunteer_activism_outlined)),
        ]),
        const SizedBox(height: 24),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('Recent activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: () {}, child: const Text('View all')),
        ]),
        if (recent.isEmpty)
          const Padding(padding: EdgeInsets.all(20), child: Center(child: Text('Your donations will appear here.')))
        else
          ...recent.map((d) => _recentTile(context, d)),
      ]),
    );
  }

  Widget _summary(String title, String value, IconData icon, Color color) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: color), const SizedBox(height: 12),
      Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
    ]),
  );

  Widget _purpose(BuildContext context, String title, IconData icon) => InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DonationFormScreen(initialPurpose: title))),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Row(children: [Icon(icon, color: const Color(0xFF16845B)), const SizedBox(width: 10), Text(title, style: const TextStyle(fontWeight: FontWeight.w600))]),
    ),
  );

  Widget _recentTile(BuildContext context, Donation d) => Card(
    child: ListTile(
      leading: const CircleAvatar(backgroundColor: Color(0xFFF0E9F4), child: Icon(Icons.favorite, color: Color(0xFF51246B))),
      title: Text(d.ngoName, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(DateFormat('dd MMM yyyy').format(d.date)),
      trailing: Text('PKR ${NumberFormat('#,##0').format(d.amount)}', style: const TextStyle(fontWeight: FontWeight.bold)),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReceiptScreen(donation: d))),
    ),
  );
}
