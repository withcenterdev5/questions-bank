import 'package:code_without_ai/models/question/question.model.dart';
import 'package:flutter/material.dart';
import 'package:sqlite3/sqlite3.dart';
import 'dart:io';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  // ── Init ──────────────────────────────────────────────
  static Database get database {
    if (_db != null) return _db!;
    _db = _initDB();
    return _db!;
  }

  static Database _initDB() {
    final path = join(Directory.systemTemp.path, 'app.db');
    final db = sqlite3.open(path);

    db.execute('''
      CREATE TABLE IF NOT EXISTS questions (
        id    INTEGER PRIMARY KEY AUTOINCREMENT,
        name  TEXT NOT NULL,
        answer TEXT NOT NULL,
        timer INT NOT NULL,
      )
    ''');

    return db;
  }

  // ── Create ────────────────────────────────────────────
  static void insertQuestion(Question question) {
    database.execute(
      'INSERT INTO users (name, answer, timer) VALUES (?, ?, ?)',
      [question.name, question.answer, question.timer],
    );
    debugPrint('Question inserted sucessfully.');
  }

  // ── Read ──────────────────────────────────────────────
  static ResultSet getQuestions() {
    final ResultSet resultSet = database.select('SELECT * FROM questions');
    debugPrint('Questions fetched sucessfully.');
    return(resultSet);
  }

  // ── Update ────────────────────────────────────────────
  static void updateQuestion(int id, Question question) {
    database.execute(
      'UPDATE questions SET name = ?, answer = ?, timer = ?, WHERE id = ?',
      [question.name, question.answer, question.timer, id],
    );
    debugPrint('Question updated sucessfully.');
  }

  // ── Delete ────────────────────────────────────────────
  static void deleteQuestion(int id) {
    database.execute('DELETE FROM questions WHERE id = ?', [id]);
    debugPrint('Question deleted sucessfully.');
  }

  // ── Close (call when done) ────────────────────────────
  static void close() {
    _db = null;
  }
}