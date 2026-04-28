import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/post.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'myblog.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE posts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            body TEXT NOT NULL,
            imagePath TEXT,
            createdAt TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertPost(Post post) async {
    final db = await database;
    return db.insert(
      'posts',
      {
        'title': post.title,
        'body': post.body,
        'imagePath': post.imagePath,
        'createdAt': post.createdAt,
      },
    );
  }

  Future<int> updatePost(Post post) async {
    if (post.id == null) {
      throw ArgumentError('Post id is required for update');
    }
    final db = await database;
    return db.update(
      'posts',
      {
        'title': post.title,
        'body': post.body,
        'imagePath': post.imagePath,
        'createdAt': post.createdAt,
      },
      where: 'id = ?',
      whereArgs: [post.id],
    );
  }

  Future<int> deletePost(int id) async {
    final db = await database;
    return db.delete('posts', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deletePosts(List<int> ids) async {
    if (ids.isEmpty) return;
    final db = await database;
    final placeholders = List.filled(ids.length, '?').join(',');
    await db.rawDelete(
      'DELETE FROM posts WHERE id IN ($placeholders)',
      ids,
    );
  }

  Future<List<Post>> getAllPosts() async {
    final db = await database;
    final maps = await db.query('posts', orderBy: 'createdAt DESC');
    return maps.map(Post.fromMap).toList();
  }
}
