
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Helper{

  Database? db;

  Future<Database>create_db()async{
    if(db==null)
    {
      Directory dir = await getApplicationDocumentsDirectory();
      String path = join(dir.path,"Student_db");
      var db = await openDatabase(path,version: 1,onCreate: create_table);
      return db;
    }
    else
    {

      return db!;
    }

  }
  create_table(Database db, int version){
    db.execute("create table Student(sid integer primary key autoincrement,name text,EnrollmentNo integer,Sem integer)");

    print("table created");
  }
  Future<int> addstudent(Name,EnrollmentNo,Sem)async{

    var db = await create_db();
    var id = await db.rawInsert("insert into Student(name,EnrollmentNo,Sem) values (?,?,?)",[Name,EnrollmentNo,Sem]);
    return id;
    // print("object");
  }

  Future<List> getallStudent()async{
    var db = await create_db();
    var data =await db.rawQuery("select * from Student");
    return data.toList();
  }

  Future<int>deleteStudent(sid)async{
    var db = await create_db();
    var status = await db.rawDelete("delete from Student where sid=?",[sid]);
    return status;
  }


  Future<List>getsingledata(Studentid)async{
    var db = await create_db();
    var list =await  db.rawQuery("select * from Student where sid=?",[Studentid]);
    return list.toList();
  }

  Future<int>savedata(Name,EnrollmentNo,Sem,Studentid)async{
    var db = await create_db();
    var status = await db.rawUpdate("update Student set Name=?,EnrollmentNO=?,Sem=? where pid=?",[Name,EnrollmentNo,Sem,Studentid]);
    return status;
  }
}