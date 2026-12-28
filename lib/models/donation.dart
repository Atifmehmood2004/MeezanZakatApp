class Donation {
  final String id;
  final DateTime date;
  final String donorName;
  final String donorAccount;
  final String ngoName;
  final String ngoAccount;
  final String bankName;
  final String purpose;
  final double amount;
  final String status;

  const Donation({
    required this.id,
    required this.date,
    required this.donorName,
    required this.donorAccount,
    required this.ngoName,
    required this.ngoAccount,
    required this.bankName,
    required this.purpose,
    required this.amount,
    this.status = 'Recorded',
  });

  Map<String, Object?> toMap() => {
    'id': id, 'date': date.toIso8601String(), 'donorName': donorName,
    'donorAccount': donorAccount, 'ngoName': ngoName, 'ngoAccount': ngoAccount,
    'bankName': bankName, 'purpose': purpose, 'amount': amount, 'status': status,
  };

  factory Donation.fromMap(Map<String, Object?> map) => Donation(
    id: map['id'] as String,
    date: DateTime.parse(map['date'] as String),
    donorName: map['donorName'] as String,
    donorAccount: map['donorAccount'] as String,
    ngoName: map['ngoName'] as String,
    ngoAccount: map['ngoAccount'] as String,
    bankName: map['bankName'] as String,
    purpose: map['purpose'] as String,
    amount: (map['amount'] as num).toDouble(),
    status: map['status'] as String? ?? 'Recorded',
  );
}
