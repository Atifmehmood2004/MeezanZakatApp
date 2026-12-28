import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & settings', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView(padding: const EdgeInsets.all(18), children: [
        const Card(child: ListTile(
          contentPadding: EdgeInsets.all(18),
          leading: CircleAvatar(radius: 27, backgroundColor: Color(0xFFF0E9F4), child: Icon(Icons.person, color: Color(0xFF51246B))),
          title: Text('ePay User', style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('Manage your donation preferences'),
        )),
        const SizedBox(height: 12),
        Card(child: SwitchListTile(
          secondary: const Icon(Icons.dark_mode_outlined),
          title: const Text('Dark appearance'),
          value: state.darkMode,
          onChanged: (_) => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Theme preference is reserved for a future update.'))),
        )),
        Card(child: ListTile(leading: const Icon(Icons.favorite_outline), title: const Text('Favourite organizations'),
          subtitle: Text('${state.favorites.length} saved'),
        )),
        Card(child: const ListTile(leading: Icon(Icons.security_outlined), title: Text('Privacy & security'),
          subtitle: Text('Your local donation records are stored on this device.'))),
        Card(child: const ListTile(leading: Icon(Icons.info_outline), title: Text('About ePay'),
          subtitle: Text('NGO & Zakat Donation System · Version 1.3.0'))),
      ]),
    );
  }
}
