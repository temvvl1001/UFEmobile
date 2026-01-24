import 'package:g_json/g_json.dart';
import 'package:sembast/sembast.dart';
import 'package:ufe/models/student_model.dart';
import 'package:ufe/utils/database/app_database.dart';

class StudentDao {
  static String storeName = 'student';
  final _store = intMapStoreFactory.store(storeName);
  Future<Database> get _db async => await AppDatabase.instance.database;

  Future insert(StudentModel model) async {
    await _store.add(await _db, model.toJson());
  }

  Future delete(StudentModel name) async {
    final finder = Finder(filter: Filter.byKey(name));
    await _store.delete(
      await _db,
      finder: finder,
    );
  }

  Future deleteAll() async {
    await _store.delete(await _db);
  }

  Future<StudentModel> getFirst() async {
    final _list = await getAllSortedByName();
    if (_list.isEmpty)
      return StudentModel.fromJson(JSON.nil);
    else
      return _list.first;
  }

  Future<List<StudentModel>> getAllSortedByName() async {
    final finder = Finder(sortOrders: [
      SortOrder('name'),
    ]);

    final recordSnapshots = await _store.find(
      await _db,
      finder: finder,
    );

    // Making a List<Fruit> out of List<RecordSnapshot>
    return recordSnapshots.map((snapshot) {
      final _user = StudentModel.fromJson(JSON(snapshot.value));
      return _user;
    }).toList();
  }
}
