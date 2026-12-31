import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import 'admin_screen.dart';
import 'donation_form_screen.dart';

class NgoScreen extends StatefulWidget {
  const NgoScreen({super.key});
  @override
  State<NgoScreen> createState() => _NgoScreenState();
}

class _NgoScreenState extends State<NgoScreen> {
  String query = '';
  String category = 'All';

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final categories = ['All', 'Zakat', 'Donation'];
    final list = state.ngos.where((n) {
      final matchesCategory = category == 'All' || n.categories.contains(category);
      final matchesQuery = n.name.toLowerCase().contains(query.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Zakat / Fitra & Sadqaat',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Admin Panel',
            icon: const Icon(Icons.admin_panel_settings_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search NGO or welfare organization',
            ),
            onChanged: (v) => setState(() => query = v),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(c == 'Donation' ? 'Sadqaat / Donation' : c),
                        selected: category == c,
                        selectedColor: const Color(0xFF51246B).withValues(alpha: 0.16),
                        onSelected: (_) => setState(() => category = c),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          ...list.map(
            (ngo) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: ngo.brandColor.withValues(alpha: 0.10),
                  child: ClipOval(
                    child: Image.asset(
                      ngo.logoAsset,
                      width: 46,
                      height: 46,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(ngo.icon, color: ngo.brandColor),
                    ),
                  ),
                ),
                title: Text(ngo.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ngo.categoryLabel, style: const TextStyle(color: Color(0xFF16845B), fontWeight: FontWeight.w600, fontSize: 12)),
                      const SizedBox(height: 2),
                      Text(ngo.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                trailing: IconButton(
                  icon: Icon(
                    state.favorites.contains(ngo.name) ? Icons.favorite : Icons.favorite_border,
                    color: const Color(0xFF16845B),
                  ),
                  onPressed: () => state.toggleFavorite(ngo.name),
                ),
                onTap: () => showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  builder: (_) => Padding(
                    padding: const EdgeInsets.fromLTRB(22, 24, 22, 30),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: ngo.brandColor.withValues(alpha: 0.12),
                              child: Icon(ngo.icon, color: ngo.brandColor),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                ngo.name,
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(ngo.description),
                        const SizedBox(height: 14),
                        Text('Category: ${ngo.categoryLabel}', style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF16845B))),
                        const SizedBox(height: 4),
                        Text('Beneficiary bank: ${ngo.bank}'),
                        Text('Account: ${ngo.account}'),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DonationFormScreen(
                                    ngo: ngo,
                                    initialPurpose: ngo.acceptsZakat ? 'Zakat' : 'Sadqah',
                                  ),
                                ),
                              );
                            },
                            child: const Text('Donate to this organization'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (list.isEmpty)
            const Padding(
              padding: EdgeInsets.all(30),
              child: Center(child: Text('No organizations found.')),
            ),
        ],
      ),
    );
  }
}
