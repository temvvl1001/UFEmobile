import 'package:g_json/g_json.dart';
import 'package:sembast/sembast.dart';
import 'package:ufe/models/token_model.dart';
import 'package:ufe/utils/database/app_database.dart';

class TokenDao {
  static String storeName = 'token';
  final _store = intMapStoreFactory.store(storeName);
  Future<Database> get _db async => await AppDatabase.instance.database;

  Future insert(TokenModel model) async {
    await _store.add(await _db, model.toJson());
  }

  Future delete(TokenModel name) async {
    final finder = Finder(filter: Filter.byKey(name));
    await _store.delete(
      await _db,
      finder: finder,
    );
  }

  Future deleteAll() async {
    await _store.delete(await _db);
  }

  Future<TokenModel> getFirst() async {
    final _list = await getAllSortedByName();
    if (_list.isEmpty)
      return TokenModel.fromJson(JSON.nil);
    else
      return _list.first;
  }

  Future<List<TokenModel>> getAllSortedByName() async {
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
      final _user = TokenModel.fromJson(JSON(snapshot.value));
      return _user;
    }).toList();
  }
}
