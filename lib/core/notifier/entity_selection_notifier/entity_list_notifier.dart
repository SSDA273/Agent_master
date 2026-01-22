// import 'package:flutter/material.dart';
// import 'package:unitey_agent/core/api/entity_selection/entity_list_api.dart';
// import 'package:unitey_agent/models/entity_list_model/entity_list_model.dart';

// class EntityListNotifier extends ChangeNotifier {
//   final EntityListAPI _entityListAPI = EntityListAPI();
//   EntityListModel? _entityListModel;
//    String? _fullName;
//   int _totalEntityLength = 0;
// String? get fullName=>_fullName;
//   int get getTotalLength => _totalEntityLength;
//   EntityListModel? get getEntityList => _entityListModel;
//   bool isLoading = true;

//   Future<void> getEntityLists({
//     required BuildContext context,
//   }) async {
//     try {
//       isLoading = true;
//       final data = await _entityListAPI.getEntityList();
//       _entityListModel = EntityListModel.fromJson(data);
//       _totalEntityLength = _entityListModel!.result!.entities!.length;
//       _fullName= (_entityListModel!.result!.firstName! + _entityListModel!.result!.lastName.toString());
//       isLoading = false;
//       notifyListeners();
//     }catch(error){
//       rethrow;
//     }
//   }
// }


import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/entity_selection/entity_list_api.dart';
import 'package:unitey_agent/models/entity_list_model/entity_list_model.dart';

class EntityListNotifier extends ChangeNotifier {
  final EntityListAPI _entityListAPI = EntityListAPI();
  EntityListModel? _entityListModel;
  String? _fullName;
  int _totalEntityLength = 0;
  
  String? get fullName => _fullName;
  int get getTotalLength => _totalEntityLength;
  EntityListModel? get getEntityList => _entityListModel;
  bool isLoading = true;

  Future<void> getEntityLists({
    required BuildContext context,
  }) async {
    try {
      isLoading = true;
      notifyListeners(); // Notify that loading started
      
      final data = await _entityListAPI.getEntityList();
      _entityListModel = EntityListModel.fromJson(data);
      
      // Safe null checking for entity length
      _totalEntityLength = _entityListModel?.result?.entities?.length ?? 0;
      
      // Safe null checking for full name construction
      final firstName = _entityListModel?.result?.firstName ?? '';
      final lastName = _entityListModel?.result?.lastName ?? '';
      _fullName = firstName.isNotEmpty || lastName.isNotEmpty 
          ? '$firstName $lastName'.trim() 
          : null;
      
      isLoading = false;
      notifyListeners();
    } catch(error) {
      isLoading = false;
      notifyListeners();
      rethrow;
    }
  }
}