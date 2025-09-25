import 'package:exa_app/3_dars/data/model/mind_model.dart';
import 'package:exa_app/3_dars/data/repository/mind_repository.dart';
import 'package:flutter/cupertino.dart';

class MindsViewModel extends ChangeNotifier {
  MindRepository? mindRepository;
  MindsViewModel({required this.mindRepository});

  List<MindModel>? minds;
  bool isLoading = false;

  void addMind(MindModel mind) async {
    mindRepository!.addMind(mind);
    minds = await mindRepository!.readMinds();
    notifyListeners();
  }

  void deleteMind(int id) async {
    mindRepository!.deleteMind(id);
    minds = await mindRepository!.readMinds();
    notifyListeners();
  }

  void editMind(MindModel mind) async {
    mindRepository!.editMind(mind);
    minds = await mindRepository!.readMinds();
    notifyListeners();
  }

  void readMinds() async {
    loadingChanger();
    minds = await mindRepository!.readMinds();
    loadingChanger();
  }

  void loadingChanger() {
    isLoading = !isLoading;
    notifyListeners();
  }
}
