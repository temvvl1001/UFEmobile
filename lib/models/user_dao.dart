import 'package:g_json/g_json.dart';
import 'package:sembast/sembast.dart';
import 'package:ufe/models/user_model.dart';
import 'package:ufe/utils/database/app_database.dart';

class UserDao {
  static String storeName = 'users';
  final _store = intMapStoreFactory.store(storeName);
  Future<Database> get _db async => await AppDatabase.instance.database;

  Future insert(UserModel model) async {
    await _store.add(await _db, model.toJson());
  }

  Future update(UserModel model) async {
    final finder = Finder(filter: Filter.byKey(model.firstName));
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

  Future<UserModel> getFirst() async {
    final _list = await getAllSortedByName();
    if (_list.isEmpty)
      return UserModel.fromJson(JSON.nil);
    else
      return _list.first;
  }

  Future<List<UserModel>> getAllSortedByName() async {
    // Finder object can also sort data.
    final finder = Finder(sortOrders: [
      SortOrder('name'),
    ]);

    final recordSnapshots = await _store.find(
      await _db,
      finder: finder,
    );

    // Making a List<Fruit> out of List<RecordSnapshot>
    return recordSnapshots.map((snapshot) {
      final _user = UserModel.fromJson(JSON(snapshot.value));
      return _user;
    }).toList();
  }
}
