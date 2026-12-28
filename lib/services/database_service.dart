import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/donation.dart';

class DatabaseService {
  Database? _db;

  Future<void> init() async {
    final path = p.join(await getDatabasesPath(), 'epay_v13.db');
    _db = await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE donations(
          id TEXT PRIMARY KEY, date TEXT NOT NULL, donorName TEXT NOT NULL,
          donorAccount TEXT NOT NULL, ngoName TEXT NOT NULL, ngoAccount TEXT NOT NULL,
          bankName TEXT NOT NULL, purpose TEXT NOT NULL, amount REAL NOT NULL,
          status TEXT NOT NULL
        )
      ''');
    });
  }

  Future<List<Donation>> allDonations() async {
    final rows = await _db!.query('donations', orderBy: 'date DESC');
    return rows.map(Donation.fromMap).toList();
  }

  Future<void> save(Donation donation) async {
    await _db!.insert('donations', donation.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> delete(String id) async {
    await _db!.delete('donations', where: 'id = ?', whereArgs: [id]);
  }
}
