import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import 'receipt_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override State<HistoryScreen> createState() => _HistoryScreenState();
}
class _HistoryScreenState extends State<HistoryScreen> {
  String query = '';
  @override Widget build(BuildContext context) {
    final items = context.watch<AppState>().donations.where((d) =>
      d.ngoName.toLowerCase().contains(query.toLowerCase()) || d.id.toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Donation activity', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(18, 8, 18, 12), child: TextField(
          decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search by NGO or reference'),
          onChanged: (v) => setState(() => query = v),
        )),
        Expanded(child: items.isEmpty
          ? const Center(child: Text('No donation records found.'))
          : ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 14), itemCount: items.length, itemBuilder: (_, i) {
              final d = items[i];
              return Card(child: ListTile(
                leading: const CircleAvatar(backgroundColor: Color(0xFFEFE8F3), child: Icon(Icons.receipt_long, color: Color(0xFF51246B))),
                title: Text(d.ngoName, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${DateFormat('dd MMM yyyy, hh:mm a').format(d.date)}\n${d.id}', maxLines: 2),
                trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('PKR ${NumberFormat('#,##0').format(d.amount)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Text('Recorded', style: TextStyle(color: Color(0xFF16845B), fontSize: 11)),
                ]),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ReceiptScreen(donation: d))),
              ));
            })),
      ]),
    );
  }
}
