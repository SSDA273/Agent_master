import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/agent/bills_report.dart';

class BillsReportNotifier extends ChangeNotifier {
  final BillsReportAPI _billsReportAPI = BillsReportAPI();

  int? _today;
  int? _thisWeek;
  int? _thisMonth;
  bool isLoading = true;
  // int _totalShiftLength = 0;
  // int get getTotalLength => _totalShiftLength;

  int? get getTodayReport => _today;
  int? get getWeekReport => _thisWeek;
  int? get getMonthReport => _thisMonth;

  Future<void> getBillsReport({
    required BuildContext context,
    required DateTime fromDate,
    required DateTime toDate,
    required int type // type 1 = today, type 2 = week and type 3 = month
  }) async {
    try {
      isLoading = true;
      notifyListeners();
      final detailsData = await _billsReportAPI.getBillsReportDetails(fromDate: fromDate, toDate: toDate);
      final statusCode = detailsData['statusCode'];
      if(statusCode == 200){
        if(type==1){
          isLoading = false;
          _today = detailsData['result']['amount'];
          notifyListeners();
        }else if(type ==2){
          isLoading = false;
          _thisWeek = detailsData['result']['amount'];
          notifyListeners();
        }else{
          isLoading = false;
          _thisMonth = detailsData['result']['amount'];
          notifyListeners();
        }
      }

      isLoading = false;
      notifyListeners();
    }catch(error){
      isLoading = false;
      notifyListeners();
      rethrow;
    }
  }
}
