import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Creamos un Singleton (una única instancia de la base de datos para toda la app)
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // Obtener la base de datos
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('inventario_local.db');
    return _database!;
  }

  // Inicializar la base de datos
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // Al abrir la base de datos, si no existe, llama a _createDB
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // Crear las tablas
  Future<void> _createDB(Database db, int version) async {
    
    // 1. Crear tabla Usuario
    await db.execute('''
      CREATE TABLE usuarios(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        correo TEXT NOT NULL,
        contrasena TEXT NOT NULL
      )
    ''');

    // 2. Crear tabla Espacio
    await db.execute('''
      CREATE TABLE espacios(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        tipo TEXT NOT NULL,
        descripcion TEXT,
        imagen_path TEXT,
        usuario_id INTEGER,
        FOREIGN KEY (usuario_id) REFERENCES usuarios (id) ON DELETE CASCADE
      )
    ''');

    // 3. Crear tabla Objeto
    await db.execute('''
      CREATE TABLE objetos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        imagen_path TEXT,
        espacio_id INTEGER,
        usuario_id INTEGER,
        FOREIGN KEY (espacio_id) REFERENCES espacios (id) ON DELETE CASCADE,
        FOREIGN KEY (usuario_id) REFERENCES usuarios (id) ON DELETE CASCADE
      )
    ''');
  }
}