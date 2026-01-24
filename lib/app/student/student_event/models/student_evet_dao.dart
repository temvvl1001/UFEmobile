import 'package:g_json/g_json.dart';
import 'package:sembast/sembast.dart';
import 'package:ufe/app/student/student_event/models/student_event_model.dart';
import 'package:ufe/utils/database/app_database.dart';

class StudentEventDao {
  static String storeName = 'events';
  final _store = intMapStoreFactory.store(storeName);
  Future<Database> get _db async => await AppDatabase.instance.database;

  Future insert(StudentEventModel model) async {
    await _store.add(await _db, model.toJson());
  }

  Future update(StudentEventModel model) async {
    final finder = Finder(filter: Filter.byKey(model.id));
    await _store.update(
      await _db,
      model.toJson(),
      finder: finder,
    );
  }

  Future delete(String name) async {
    final finder = Finder(filter: Filter.byKey(name));
    await _store.delete(
      await _db,
      finder: finder,
    );
  }

  Future deleteAll() async {
    await _store.delete(await _db);
  }

  Future<StudentEventModel> getFirst() async {
    final _list = await getAllSortedByName();
    if (_list.isEmpty)
      return StudentEventModel(JSON.nil);
    else
      return _list.first;
  }

  Future<List<StudentEventModel>> getAllSortedByName() async {
    // Finder object can also sort data.
    final finder = Finder(sortOrders: [
      SortOrder('date'),
    ]);

    final recordSnapshots = await _store.find(
      await _db,
      finder: finder,
    );

    // Making a List<Fruit> out of List<RecordSnapshot>
    return recordSnapshots.map((snapshot) {
      final _user = StudentEventModel(JSON(snapshot.value));
      return _user;
    }).toList();
  }
}
