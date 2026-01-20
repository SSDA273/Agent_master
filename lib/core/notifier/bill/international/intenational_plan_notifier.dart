import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/bill/international/international_plan_api.dart';
import '../../../../models/international_plan_model/international_plan_model.dart';

class InternationalPlanNotifier extends ChangeNotifier {
  final InternationalPlanAPI internationalPlanAPI = InternationalPlanAPI();

  InternationalPlanModel? _internationalPlanModel;
  bool _isLoading = false;

  InternationalPlanModel? get getPlanModel => _internationalPlanModel;

  bool get getIsLoading => _isLoading;

  Future<void> getPlan({
    required BuildContext context,
    required String productId,
    required String serviceId,
    required String circleId,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();
      final listData = await internationalPlanAPI.getInternationalPlan(
          productId: productId, serviceId: serviceId,circleId: circleId);

      _internationalPlanModel = InternationalPlanModel.fromJson(listData);
      _isLoading = false;
      notifyListeners();
    } catch (error) {
      rethrow;
    }
  }
}
