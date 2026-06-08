import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../models/user_model.dart';

class LocalDbService {
  LocalDbService._();
  static final LocalDbService instance = LocalDbService._();

  static Database? _db;

  // ── Table & Column Constants ─────────────────────────
  static const String _tableName     = 'users';
  static const String _colId         = 'id';
  static const String _colName       = 'name';
  static const String _colEmail      = 'email';
  static const String _colAddress    = 'address';
  static const String _colPassword   = 'password';
  static const String _colAvatarPath = 'avatar_path';

  // ── Get Database Instance ────────────────────────────
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  // ── Initialize Database ──────────────────────────────
  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path   = join(dbPath, 'food_now.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTable,
    );
  }

  // ── Create Table ─────────────────────────────────────
  Future<void> _createTable(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_tableName (
        $_colId          INTEGER PRIMARY KEY AUTOINCREMENT,
        $_colName        TEXT    NOT NULL,
        $_colEmail       TEXT    NOT NULL UNIQUE,
        $_colAddress     TEXT    NOT NULL,
        $_colPassword    TEXT    NOT NULL,
        $_colAvatarPath  TEXT
      )
    ''');
  }

  // ── Hash Password (SHA-256) ───────────────────────────
  String _hashPassword(String password) {
    final bytes  = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // ── INSERT User ───────────────────────────────────────
  Future<int> insertUser(UserModel user) async {
    final db = await database;

    final userMap = user.toMap()
      ..['password'] = _hashPassword(user.password);

    // Remove id so AUTOINCREMENT works
    userMap.remove('id');

    return await db.insert(
      _tableName,
      userMap,
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // ── GET User (single — profile screen) ───────────────
  Future<UserModel?> getUser() async {
    final db   = await database;
    final maps = await db.query(
      _tableName,
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return UserModel.fromMap(maps.first);
  }

  // ── GET User by ID ────────────────────────────────────
  Future<UserModel?> getUserById(int id) async {
    final db   = await database;
    final maps = await db.query(
      _tableName,
      where: '$_colId = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return UserModel.fromMap(maps.first);
  }

  // ── UPDATE User ───────────────────────────────────────
  Future<int> updateUser(UserModel user) async {
    final db = await database;

    final userMap = user.toMap();

    // Only hash if password looks unhashed (not 64 hex chars)
    if (user.password.length != 64) {
      userMap['password'] = _hashPassword(user.password);
    }

    return await db.update(
      _tableName,
      userMap,
      where: '$_colId = ?',
      whereArgs: [user.id],
    );
  }

  // ── UPDATE Avatar Path only ───────────────────────────
  Future<int> updateAvatar(int userId, String avatarPath) async {
    final db = await database;

    return await db.update(
      _tableName,
      {_colAvatarPath: avatarPath},
      where: '$_colId = ?',
      whereArgs: [userId],
    );
  }

  // ── UPDATE Password only ──────────────────────────────
  Future<int> updatePassword(int userId, String newPassword) async {
    final db = await database;

    return await db.update(
      _tableName,
      {_colPassword: _hashPassword(newPassword)},
      where: '$_colId = ?',
      whereArgs: [userId],
    );
  }

  // ── VERIFY Password (login check) ────────────────────
  Future<bool> verifyPassword(int userId, String inputPassword) async {
    final db   = await database;
    final maps = await db.query(
      _tableName,
      columns: [_colPassword],
      where: '$_colId = ?',
      whereArgs: [userId],
      limit: 1,
    );

    if (maps.isEmpty) return false;

    final storedHash = maps.first[_colPassword] as String;
    return storedHash == _hashPassword(inputPassword);
  }

  // ── DELETE User ───────────────────────────────────────
  Future<int> deleteUser(int userId) async {
    final db = await database;

    return await db.delete(
      _tableName,
      where: '$_colId = ?',
      whereArgs: [userId],
    );
  }

  // ── CHECK if any user exists ──────────────────────────
  Future<bool> hasUser() async {
    final db   = await database;
    final maps = await db.query(_tableName, limit: 1);
    return maps.isNotEmpty;
  }

  // ── Close Database ────────────────────────────────────
  Future<void> closeDb() async {
    final db = await database;
    await db.close();
    _db = null;
  }
}