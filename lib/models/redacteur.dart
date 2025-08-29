// redacteur.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// --------- Modèle Redacteur ----------
class Redacteur {
  final int? id;
  final String nom;
  final String? prenoms;
  final String email;

  Redacteur({
    this.id,
    required this.nom,
    this.prenoms,
    required this.email,
  });

  // --- Convertir en Map (pour la base) ---
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'prenoms': prenoms,
      'email': email,
    };
  }

  // --- Créer un Redacteur depuis une ligne de la base ---
  factory Redacteur.fromMap(Map<String, dynamic> map) {
    return Redacteur(
      id: map['id'] as int?,
      nom: map['nom'] as String,
      prenoms: map['prenoms'] as String?,
      email: map['email'] as String,
    );
  }

  @override
  String toString() {
    return 'Redacteur(id: $id, nom: $nom, prenoms: $prenoms, email: $email)';
  }
}

// --------- Service Base de données ----------
class DatabaseService {
  static Database? _database;

  // --- Initialisation ---
  Future<void> initialisation() async {
    if (_database != null) return; // Déjà initialisée
    
    final databasePath = join(await getDatabasesPath(), 'redacteurs_database.db');
    
    _database = await openDatabase(
      databasePath,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE redacteurs(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT NOT NULL,
            prenoms TEXT,
            email TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          // Ajouter le champ prenoms pour les bases existantes
          try {
            await db.execute("ALTER TABLE redacteurs ADD COLUMN prenoms TEXT");
          } catch (e) {
            // La colonne existe peut-être déjà, on continue
          }
        }
      },
      version: 2,
    );
  }

  // --- Récupérer tous les rédacteurs ---
  Future<List<Redacteur>> getAllRedacteurs() async {
    final db = _database;
    if (db == null) throw Exception("Database not initialized");

    final List<Map<String, dynamic>> maps = await db.query('redacteurs');
    return maps.map(Redacteur.fromMap).toList();
  }

  // --- Insérer un rédacteur ---
  Future<int> insertRedacteur(Redacteur redacteur) async {
    final db = _database;
    if (db == null) throw Exception("Database not initialized");

    return await db.insert('redacteurs', redacteur.toMap());
  }

  // --- Mettre à jour un rédacteur ---
  Future<int> updateRedacteur(Redacteur redacteur) async {
    final db = _database;
    if (db == null) throw Exception("Database not initialized");

    return await db.update(
      'redacteurs',
      redacteur.toMap(),
      where: 'id = ?',
      whereArgs: [redacteur.id],
    );
  }

  // --- Supprimer un rédacteur ---
  Future<int> deleteRedacteur(int id) async {
    final db = _database;
    if (db == null) throw Exception("Database not initialized");

    return await db.delete(
      'redacteurs',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}