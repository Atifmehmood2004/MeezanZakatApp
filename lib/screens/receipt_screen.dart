import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/donation.dart';
import '../services/receipt_service.dart';

class ReceiptScreen extends StatelessWidget {
  final Donation donation;
  final bool justCreated;
  const ReceiptScreen({super.key, required this.donation, this.justCreated = false});

  @override
  Widget build(BuildContext context) {
    final formattedAmount = NumberFormat('#,##0').format(donation.amount);
    final formattedDate = DateFormat('MMM dd, yyyy | h:mm a').format(donation.date);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('E-Receipt'),
        backgroundColor: const Color(0xFFF3F4F6),
        actions: [
          IconButton(
            tooltip: 'Share PDF',
            onPressed: () => ReceiptService.share(donation),
            icon: const Icon(Icons.share_outlined),
          ),
          IconButton(
            tooltip: 'Print receipt',
            onPressed: () => ReceiptService.preview(donation),
            icon: const Icon(Icons.print_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 32),
                padding: const EdgeInsets.fromLTRB(22, 48, 22, 26),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Transaction Successful',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1DB954),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F6F8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          'PKR $formattedAmount',
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1DB954),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      formattedDate,
                      style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Ref # ${donation.id} • ${donation.purpose}',
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 20),
                    const Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: const Color(0xFF51246B), width: 3),
                          ),
                          child: const Icon(Icons.change_history_rounded, color: Color(0xFF16845B), size: 22),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('From Account', style: TextStyle(fontSize: 12, color: Colors.black54)),
                              const SizedBox(height: 2),
                              Text(
                                donation.donorName.toUpperCase(),
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                donation.donorAccount,
                                style: const TextStyle(fontSize: 13, color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF51246B).withValues(alpha: 0.1),
                          ),
                          child: const Icon(Icons.volunteer_activism, color: Color(0xFF51246B), size: 24),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('To Account:', style: TextStyle(fontSize: 12, color: Colors.black54)),
                              const SizedBox(height: 2),
                              Text(
                                donation.ngoName.toUpperCase(),
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                donation.ngoAccount,
                                style: const TextStyle(fontSize: 13, color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF1DB954),
                ),
                child: const Icon(Icons.check_rounded, color: Colors.white, size: 38),
              ),
            ],
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () => ReceiptService.preview(donation),
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text('Preview / Download PDF E-Receipt'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => ReceiptService.share(donation),
            icon: const Icon(Icons.share),
            label: const Text('Share E-Receipt PDF'),
          ),
        ],
      ),
    );
  }
}
