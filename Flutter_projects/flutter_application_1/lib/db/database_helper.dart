import 'dart:async';
import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/member.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;
  static List<Member> _webMembers = []; // Simple in-memory storage for web

  DatabaseHelper._init();

  Future<Database?> get database async {
    if (kIsWeb) return null; // Use in-memory storage for web
    if (_database != null) return _database!;
    print('Initializing database...');
    _database = await _initDB('gym.db');
    print('Database initialized successfully');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    // Only for mobile/desktop platforms
    final path = join(await getDatabasesPath(), fileName);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE members (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      phone TEXT NOT NULL,
      email TEXT NOT NULL,
      membershipPlan TEXT NOT NULL,
      feesDueDate TEXT NOT NULL,
      paymentStatus TEXT NOT NULL,
      paymentHistory TEXT,
      attendance INTEGER
    )
    ''');
  }

  Future<Member> insertMember(Member member) async {
    print('Attempting to insert member: ${member.name}');
    try {
      if (kIsWeb) {
        // Web: use in-memory storage
        member.id = _webMembers.length + 1;
        _webMembers.add(member);
        print('Member inserted with ID: ${member.id} (web)');
        return member;
      } else {
        // Mobile/Desktop: use SQLite
        final db = await instance.database;
        print('Database obtained successfully');
        final id = await db!.insert('members', member.toMap());
        print('Member inserted with ID: $id');
        member.id = id;
        return member;
      }
    } catch (e) {
      print('Error in insertMember: $e');
      rethrow;
    }
  }

  Future<List<Member>> getMembers() async {
    if (kIsWeb) {
      // Web: return in-memory list
      return List.from(_webMembers);
    } else {
      // Mobile/Desktop: query SQLite
      final db = await instance.database;
      final maps = await db!.query('members', orderBy: 'name');
      return maps.map((m) => Member.fromMap(m)).toList();
    }
  }

  Future<int> updateMember(Member member) async {
    if (kIsWeb) {
      // Web: update in-memory list
      final index = _webMembers.indexWhere((m) => m.id == member.id);
      if (index != -1) {
        _webMembers[index] = member;
        return 1; // Success
      }
      return 0; // Not found
    } else {
      // Mobile/Desktop: update SQLite
      final db = await instance.database;
      return db!.update('members', member.toMap(),
          where: 'id = ?', whereArgs: [member.id]);
    }
  }

  Future<int> deleteMember(int id) async {
    if (kIsWeb) {
      // Web: remove from in-memory list
      final index = _webMembers.indexWhere((m) => m.id == id);
      if (index != -1) {
        _webMembers.removeAt(index);
        return 1; // Success
      }
      return 0; // Not found
    } else {
      // Mobile/Desktop: delete from SQLite
      final db = await instance.database;
      return await db!.delete('members', where: 'id = ?', whereArgs: [id]);
    }
  }

  Future close() async {
    if (!kIsWeb && _database != null) {
      _database!.close();
    }
  }
}
