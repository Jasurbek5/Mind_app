import 'package:exa_app/3_dars/data/model/mind_model.dart';
import 'package:exa_app/3_dars/services/local_db_services.dart';

class MindRepository {
  LocalDatabase? db;

  MindRepository({required this.db});
  void addMind(MindModel mind) async => await db!.addMind(mind);
  void deleteMind(int id) async => await db!.deleteMind(id);
  void editMind(MindModel mind) async => await db!.editMind(mind);
  Future<List<MindModel>> readMinds() async {
    var result = await db!.getMinds();
    return result.map((e) => MindModel.fromJson(e)).toList();
  }
}
