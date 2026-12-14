import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../models/journal_entry.dart';

class JournalDatabase {
  static final JournalDatabase instance = JournalDatabase._init();
  static Database? _database;

  JournalDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('kazescape_journal.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute("ALTER TABLE journal_entries ADD COLUMN artist_name TEXT NOT NULL DEFAULT ''");
          await db.execute("ALTER TABLE journal_entries ADD COLUMN artwork_url TEXT NOT NULL DEFAULT ''");
        }
        if (oldVersion < 3) {
          await db.execute("ALTER TABLE journal_entries ADD COLUMN song_id TEXT NOT NULL DEFAULT ''");
        }
      },
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE journal_entries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        song_id TEXT NOT NULL DEFAULT '',
        song_name TEXT NOT NULL,
        artist_name TEXT NOT NULL DEFAULT '',
        artwork_url TEXT NOT NULL DEFAULT '',
        mood TEXT NOT NULL,
        note TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertEntry(JournalEntry entry) async {
    final db = await database;
    return db.insert('journal_entries', entry.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<JournalEntry>> getAllEntries() async {
    final db = await database;
    final result = await db.query('journal_entries', orderBy: 'created_at DESC');
    return result.map(JournalEntry.fromMap).toList();
  }

  Future<int> deleteEntry(int id) async {
    final db = await database;
    return db.delete('journal_entries', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
