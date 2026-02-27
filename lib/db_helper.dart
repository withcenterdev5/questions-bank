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

    db.execute("create table if not exists questions (id varchar(64), name text, answer text, timer text)");

    return db;
  }

  // ── Create ────────────────────────────────────────────
  static void insertQuestion(Question question) {
    database.execute(
      'INSERT INTO questions (id, name, answer, timer) VALUES (?, ?, ?, ?)',
      [question.id, question.name, question.answer, question.timer],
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
  static void updateQuestion(String id, Question question) {
    // database.execute(
    //   'UPDATE questions SET name = ?, answer = ?, timer = ?, WHERE id = ?',
    //   [question.name, question.answer, question.timer, id],
    // );
    // use single quote inside double quotes is the correct way
    database.execute("UPDATE questions SET name = '${question.name}', answer = '${question.answer}', timer = '${question.timer}' WHERE id = $id");
    debugPrint('Question updated sucessfully.');
  }

  // ── Delete ────────────────────────────────────────────
  static void deleteQuestion(String id) {
    database.execute('DELETE FROM questions WHERE id = ?', [id]);
    debugPrint('Question deleted sucessfully.');
  }

  // ── Close (call when done) ────────────────────────────
  static void close() {
    _db = null;
  }
}