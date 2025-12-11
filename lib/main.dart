//import 'package:db003_b_try/sqldb.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or simply save your changes to "hot reload" in a Flutter IDE).
        // Notice that the counter didn't reset back to zero; the application
        // is not restarted.
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  SqlDb sqlDb=SqlDb();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: MaterialButton(
                color: Colors.amber,
                onPressed:() async{
                  int response = await sqlDb.insertData("INSERT INTO 'notes' ('note') VALUES ('my note is ..... some text over here ')");
                  print(response);
                },
                child:Text("Insert data"),
              ),
            ),
            Center(
              child: MaterialButton(
                color: Colors.blue,
                onPressed:() async{
                  List<Map> response=  await sqlDb.readData("SELECT * FROM 'notes' where id=1");
                  print(response);

                },
                child:Text("Read data"),
              ),
            ),
            Center(
              child: MaterialButton(
                color: Colors.blue,
                onPressed:() async{
                  int response=  await sqlDb.deleteData("DELETE FROM 'notes' WHERE id=1");
                  print(response);

                },
                child:Text("Delete data"),
              ),
            ),
            Center(
              child: MaterialButton(
                color: Colors.blue,
                onPressed:() async{
                  int response=  await sqlDb.updateData("UPDATE 'notes' SET note = 'not two' WHERE id = 2");
                  print(response);

                },
                child:Text("update data"),
              ),
            )
          ],
        ),
      ),       // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


class SecondScreen extends StatelessWidget {
  final String data;

  SecondScreen({required this.data});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go back to First Screen'),
            ),
            SizedBox(height: 20),
            Text(data)
          ],
        ),
      ),
    );
  }
}
// يجب حفظ هذا الملف لإنشاء اي قاعدة بيانات

class SqlDb {
  // this is made to not make init again and again
  static Database? _db;
  Future<Database?> get db async{
    if (_db ==null){
      _db = await initalDb();
      return _db;
    }else{
      return _db;
    }
  }
  // here we init the database and creat the tables
  initalDb() async{
    String databasepath = await getDatabasesPath();
    String path = join(databasepath, 'mazdb.db');
    Database mydb = await openDatabase(path, onCreate: _onCreate, version:2, onUpgrade:_onUpgrade);
    return mydb;

  }
  _onUpgrade(Database db, int oldversion, int newversion)async{
    await db.execute('''
        CREATE TABLE "products"(
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        "pro_name" TEXT NOT NULL,
        "pro_type" TEXT NOT NULL,
        "pro_desc" TEXT NOT NULL
        )
        ''');

    print("onUpgrae =========================");
  }
  _onCreate(Database db, int version) async{
    await db.execute('''
        CREATE TABLE "notes"(
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        "note" TEXT NOT NULL
        )
        ''');
    await db.execute('''
        CREATE TABLE "users"(
        "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        "user_name" TEXT NOT NULL,
        "user_password" TEXT NOT NULL
        )
        ''');
    print("======onCreat database and tables ================");
  }


// SELECT
  readData(String sql) async{
    Database? mydb = await db;
    List<Map> response = await mydb!.rawQuery(sql);
    return response;
  }
// INSERT
  insertData(String sql) async{
    Database? mydb = await db;
    int response = await mydb!.rawInsert(sql);
    return response;
  }
// UPDATE
  updateData(String sql) async{
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }
// DELETE
  deleteData(String sql) async{
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    return response;
  }
}

extension on Database {
  Future<int> rawDelete(String sql) {}
}

class Database {
  Future<int> rawInsert(String sql) async {}
  
  Future<int> rawUpdate(String sql) async {}
}