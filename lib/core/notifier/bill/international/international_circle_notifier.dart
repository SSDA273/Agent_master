import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/bill/international/international_circle_api.dart';
import 'package:unitey_agent/models/circle_model/circle_model.dart';

class InternationalCircleNotifier extends ChangeNotifier {
  final InternationalCircleAPI _circleAPI = InternationalCircleAPI();

  CircleModel? _circleModel;
  bool _isLoading = false;

  CircleModel? get getCircleModel => _circleModel;

  bool get getIsLoading => _isLoading;

  Future<void> getCircle({
    required BuildContext context,
    required String country,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();
      final listData =
          await _circleAPI.getInternationalCircle(country: country);

      _circleModel = CircleModel.fromJson(listData);
      _isLoading = false;
      notifyListeners();
    } catch (error) {
      rethrow;
    }
  }
}
