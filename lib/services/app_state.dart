import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/donation.dart';
import 'database_service.dart';

class Ngo {
  final String name;
  final List<String> categories; // 'Zakat', 'Donation'
  final String description;
  final String account;
  final String bank;
  final IconData icon;
  final Color brandColor;
  final String logoAsset;

  const Ngo({
    required this.name,
    required this.categories,
    required this.description,
    required this.account,
    required this.bank,
    required this.icon,
    required this.brandColor,
    this.logoAsset = 'assets/images/ngos/default_ngo.png',
  });

  String get categoryLabel => categories.join(' • ');
  bool get acceptsZakat => categories.contains('Zakat');
  bool get acceptsDonation => categories.contains('Donation');
}

class AppState extends ChangeNotifier {
  final DatabaseService database = DatabaseService();

  final List<Ngo> _defaultNgos = const [
    Ngo(
      name: 'Alamgir Welfare Trust',
      categories: ['Zakat', 'Donation'],
      description: 'Food distribution, healthcare, education and emergency relief.',
      account: '01010100234511',
      bank: 'Meezan Bank',
      icon: Icons.volunteer_activism,
      brandColor: Color(0xFF16845B),
      logoAsset: 'assets/images/ngos/alamgir.png',
    ),
    Ngo(
      name: 'Omair Sana Welfare Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Thalassemia care, blood transfusion and patient welfare.',
      account: '01020100451209',
      bank: 'Meezan Bank',
      icon: Icons.bloodtype_outlined,
      brandColor: Color(0xFFC62828),
    ),
    Ngo(
      name: 'The Indus Hospital',
      categories: ['Zakat', 'Donation'],
      description: 'Free quality healthcare and hospital network across Pakistan.',
      account: '01030100998812',
      bank: 'Meezan Bank',
      icon: Icons.local_hospital,
      brandColor: Color(0xFF00695C),
      logoAsset: 'assets/images/ngos/indus_hospital.png',
    ),
    Ngo(
      name: 'Afzaal Memorial Thalassemia Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Comprehensive thalassemia treatment and support.',
      account: '01040100776621',
      bank: 'Meezan Bank',
      icon: Icons.medical_services_outlined,
      brandColor: Color(0xFFD32F2F),
      logoAsset: 'assets/images/ngos/afzaal_memorial.png',
    ),
    Ngo(
      name: 'Bait-us-Salam Welfare Trust',
      categories: ['Zakat', 'Donation'],
      description: 'Education, orphan care, clean water and disaster relief.',
      account: '01050100334455',
      bank: 'Meezan Bank',
      icon: Icons.mosque_outlined,
      brandColor: Color(0xFF2E7D32),
      logoAsset: 'assets/images/ngos/bait_us_salam.png',
    ),
    Ngo(
      name: 'The Citizens Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Quality education for underprivileged children across Pakistan.',
      account: '01060100881122',
      bank: 'Meezan Bank',
      icon: Icons.school_outlined,
      brandColor: Color(0xFF1B5E20),
      logoAsset: 'assets/images/ngos/citizens_foundation.png',
    ),
    Ngo(
      name: 'Chhipa Welfare Association',
      categories: ['Zakat', 'Donation'],
      description: 'Ambulance service, shelter homes and daily food kitchens.',
      account: '01480103970978',
      bank: 'Meezan Bank',
      icon: Icons.health_and_safety,
      brandColor: Color(0xFF0277BD),
      logoAsset: 'assets/images/ngos/chhipa.png',
    ),
    Ngo(
      name: 'Diya Pakistan',
      categories: ['Zakat', 'Donation'],
      description: 'Need-based scholarships for deserving students.',
      account: '01070100554433',
      bank: 'Meezan Bank',
      icon: Icons.menu_book_outlined,
      brandColor: Color(0xFFEF6C00),
      logoAsset: 'assets/images/ngos/diya_pakistan.png',
    ),
    Ngo(
      name: 'Kiran Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Community development and education in underserved areas.',
      account: '01080100221199',
      bank: 'Meezan Bank',
      icon: Icons.wb_sunny_outlined,
      brandColor: Color(0xFFF9A825),
    ),
    Ngo(
      name: 'Friends of Burns Centre',
      categories: ['Zakat', 'Donation'],
      description: 'Specialized burn care and reconstructive surgery support.',
      account: '01090100667788',
      bank: 'Meezan Bank',
      icon: Icons.healing_outlined,
      brandColor: Color(0xFFE65100),
    ),
    Ngo(
      name: 'Behbud Association Karachi',
      categories: ['Zakat', 'Donation'],
      description: 'Women empowerment, vocational training and healthcare.',
      account: '01100100443322',
      bank: 'Meezan Bank',
      icon: Icons.diversity_3_outlined,
      brandColor: Color(0xFF6A1B9A),
      logoAsset: 'assets/images/ngos/behbud.png',
    ),
    Ngo(
      name: 'The Cancer Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Cancer treatment and patient financial assistance.',
      account: '01110100990011',
      bank: 'Meezan Bank',
      icon: Icons.favorite_border,
      brandColor: Color(0xFFAD1457),
      logoAsset: 'assets/images/ngos/cancer_foundation.png',
    ),
    Ngo(
      name: 'Family Educational Services Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Education and support for deaf and special-needs children.',
      account: '01120100778899',
      bank: 'Meezan Bank',
      icon: Icons.accessibility_new_outlined,
      brandColor: Color(0xFF1565C0),
    ),
    Ngo(
      name: 'Patients Behbud Society, AKUH',
      categories: ['Zakat'],
      description: 'Zakat-funded medical treatment at Aga Khan University Hospital.',
      account: '01130100332211',
      bank: 'Meezan Bank',
      icon: Icons.local_pharmacy_outlined,
      brandColor: Color(0xFF00838F),
    ),
    Ngo(
      name: 'Jamiyat Punjabi Sudagran-e-Delhi',
      categories: ['Zakat', 'Donation'],
      description: 'Community welfare, healthcare and educational scholarships.',
      account: '01140100665544',
      bank: 'Meezan Bank',
      icon: Icons.handshake_outlined,
      brandColor: Color(0xFF4E342E),
    ),
    Ngo(
      name: 'Akhuwat Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Interest-free microfinance and poverty alleviation.',
      account: '01150100112233',
      bank: 'Meezan Bank',
      icon: Icons.account_balance_outlined,
      brandColor: Color(0xFF2E7D32),
      logoAsset: 'assets/images/ngos/akhuwat.png',
    ),
    Ngo(
      name: 'Fatmid Foundation',
      categories: ['Zakat', 'Donation'],
      description: 'Voluntary blood transfusion and hematological care.',
      account: '01160100889900',
      bank: 'Meezan Bank',
      icon: Icons.water_drop_outlined,
      brandColor: Color(0xFFB71C1C),
      logoAsset: 'assets/images/ngos/fatmid.png',
    ),
    Ngo(
      name: 'Saylani Welfare Trust',
      categories: ['Donation'],
      description: 'Mass feeding, IT education, medical and welfare services.',
      account: '01170100456789',
      bank: 'Meezan Bank',
      icon: Icons.restaurant_outlined,
      brandColor: Color(0xFF0288D1),
    ),
    Ngo(
      name: 'Alkhidmat Foundation',
      categories: ['Donation'],
      description: 'Disaster management, clean water, orphan care and health.',
      account: '01180100765432',
      bank: 'Meezan Bank',
      icon: Icons.public_outlined,
      brandColor: Color(0xFF1565C0),
      logoAsset: 'assets/images/ngos/alkhidmat.png',
    ),
    Ngo(
      name: 'LRBT',
      categories: ['Donation'],
      description: 'Free eye care and blindness prevention across Pakistan.',
      account: '01190100345678',
      bank: 'Meezan Bank',
      icon: Icons.visibility_outlined,
      brandColor: Color(0xFF00796B),
    ),
    Ngo(
      name: 'ChildLife Foundation',
      categories: ['Donation'],
      description: '24/7 emergency pediatric care in public hospitals.',
      account: '01200100987654',
      bank: 'Meezan Bank',
      icon: Icons.child_care_outlined,
      brandColor: Color(0xFFE91E63),
      logoAsset: 'assets/images/ngos/childlife.png',
    ),
    Ngo(
      name: 'Ihsan Trust',
      categories: ['Donation'],
      description: 'Qarz-e-Hasna for higher education and social welfare.',
      account: '01210100246810',
      bank: 'Meezan Bank',
      icon: Icons.workspace_premium_outlined,
      brandColor: Color(0xFF51246B),
    ),
    Ngo(
      name: 'Hira Foundation School',
      categories: ['Donation'],
      description: 'Integrated Islamic and modern school education.',
      account: '01220100135790',
      bank: 'Meezan Bank',
      icon: Icons.auto_stories_outlined,
      brandColor: Color(0xFF388E3C),
    ),
    Ngo(
      name: 'Jamia Darul Uloom',
      categories: ['Donation'],
      description: 'Islamic scholarship, religious education and community support.',
      account: '01230100111222',
      bank: 'Meezan Bank',
      icon: Icons.menu_book,
      brandColor: Color(0xFF455A64),
    ),
    Ngo(
      name: 'Imdaad E Mutasireen Aafaat',
      categories: ['Donation'],
      description: 'Emergency relief for natural disaster affected families.',
      account: '01240100333444',
      bank: 'Meezan Bank',
      icon: Icons.emergency_outlined,
      brandColor: Color(0xFFD84315),
    ),
    Ngo(
      name: 'Hadith Encyclopedia Darul Uloom',
      categories: ['Donation'],
      description: 'Research and publication of authentic Hadith literature.',
      account: '01250100555666',
      bank: 'Meezan Bank',
      icon: Icons.library_books_outlined,
      brandColor: Color(0xFF5D4037),
    ),
  ];

  final List<Ngo> customNgos = [];
  List<Ngo> get ngos => [...customNgos, ..._defaultNgos];

  void addFoundation({
    required String name,
    required String account,
    required List<String> categories,
    String? logoAsset,
  }) {
    customNgos.insert(
      0,
      Ngo(
        name: name.trim(),
        categories: categories,
        description: 'Added via Meezan NGO Admin Panel.',
        account: account.trim(),
        bank: 'Meezan Bank',
        icon: Icons.volunteer_activism,
        brandColor: const Color(0xFF51246B),
        logoAsset: (logoAsset != null && logoAsset.trim().isNotEmpty)
            ? logoAsset.trim()
            : 'assets/images/ngos/default_ngo.png',
      ),
    );
    notifyListeners();
  }

  List<Donation> donations = [];
  final favorites = <String>{};
  bool darkMode = false;
  bool initialized = false;

  Future<void> initialize() async {
    await database.init();
    donations = await database.allDonations();
    initialized = true;
    notifyListeners();
  }

  Future<Donation> createDonation({
    required String donorName,
    required String donorAccount,
    required Ngo ngo,
    required String purpose,
    required double amount,
    required String bankName,
  }) async {
    final item = Donation(
      id: 'TX${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}${const Uuid().v4().substring(0, 3).toUpperCase()}',
      date: DateTime.now(),
      donorName: donorName,
      donorAccount: donorAccount,
      ngoName: ngo.name,
      ngoAccount: ngo.account,
      bankName: bankName,
      purpose: purpose,
      amount: amount,
    );
    await database.save(item);
    donations = await database.allDonations();
    notifyListeners();
    return item;
  }

  Future<void> removeDonation(Donation donation) async {
    await database.delete(donation.id);
    donations = await database.allDonations();
    notifyListeners();
  }

  void toggleFavorite(String name) {
    if (!favorites.add(name)) favorites.remove(name);
    notifyListeners();
  }

  double get totalDonated => donations.fold(0, (sum, item) => sum + item.amount);
}
