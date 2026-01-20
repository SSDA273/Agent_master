import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:unitey_agent/constant/color_manger.dart';
import 'package:unitey_agent/constant/font_manager.dart';
import 'package:unitey_agent/constant/style_manager.dart';
import 'package:unitey_agent/constant/values_manger.dart';
import 'package:unitey_agent/core/notifier/agent/bills_report_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/remittance_report_notifier.dart';
import 'package:unitey_agent/core/notifier/agent/users_report_notifier.dart';
import 'package:unitey_agent/widgets/circular_indicator_widget.dart';

import '../../../../generated/l10n.dart';

class AgentTableWidget extends StatelessWidget {
  const AgentTableWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final billsReport =
    Provider.of<BillsReportNotifier>(context, listen: false);
    final userReport = Provider.of<UsersReportNotifier>(context, listen: false);
    return Consumer<RemittanceReportNotifier>(
        builder: (context, snapshot, _) {
          return snapshot.isLoading
              ? const Center(child: CircularIndicatorWidget())
              : Container(
            margin:const  EdgeInsets.symmetric(
                horizontal: AppPadding.p12),
            // color: Colors.white10,
            child: SingleChildScrollView(
              child: DataTable(
                horizontalMargin: 0,
                // showBottomBorder: true,
                headingRowHeight: 40,
                columnSpacing: 20.w,
                dataTextStyle: getSemiBoldStyle(
                    color: ColorManager.primary,
                    fontSize: FontSize.s16),
                border: TableBorder(
                  // borderRadius: BorderRadius.circular(20),
                  // bottom: BorderSide(color:ColorManager.secondaryDark,width: 10),
                  bottom: BorderSide(
                      color: ColorManager.primary
                          .withOpacity(0.12),
                      width: 2),
                  // left: BorderSide(color:ColorManager.secondaryDark,width: 1),
                  // right: BorderSide(color:ColorManager.secondaryDark,width: 1),
                  top: BorderSide(
                      color: ColorManager.primary
                          .withOpacity(0.12),
                      width: 5),
                  // horizontalInside: BorderSide(color: ColorManager.grey5),
                  // verticalInside: BorderSide(color: ColorManager.grey5),
                ),

                headingTextStyle: getRegularStyle(
                  color: ColorManager.black,
                  fontSize: FontSize.s14,
                ),
                columns: [
                  DataColumn(
                    label: Text(
                      '',
                    ),
                  ),
                  DataColumn(
                    // numeric: true,
                    label: Text(
                      S.of(context).today,
                    ),
                  ),
                  DataColumn(
                    // numeric: true,
                    label: Text(
                      S.of(context).week,
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  DataColumn(
                    // numeric: true,
                    label: Text(
                      S.of(context).month,
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                rows: <DataRow>[
                  DataRow(
                    cells: <DataCell>[
                      DataCell(Text(
                        S.of(context).remittance,
                        style: getBoldStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s14),
                        // textAlign: TextAlign.center,
                      )),
                      DataCell(Center(
                        child: Text(
                            "${snapshot.getTodayReport ?? "0"}"),
                      )),
                      DataCell(
                          Center(
                            child: Text(
                                "${snapshot.getWeekReport ?? "0"}"),
                          )),
                      DataCell(Center(
                        child: Text(
                            "${snapshot.getMonthReport ?? "0"}"),
                      )),
                    ],
                  ),
                  DataRow(
                    cells: <DataCell>[
                      DataCell(
                        Text(
                          S.of(context).billPayment,
                          style: getBoldStyle(
                              color: ColorManager.black,
                              fontSize: FontSize.s14),
                          // textAlign: TextAlign.center,
                        ),
                      ),
                      DataCell(Center(
                        child: Text(
                            "${billsReport.getTodayReport ?? "0"}"),
                      )),
                      DataCell(Center(
                        child: Text(
                            "${billsReport.getWeekReport ?? "0"}"),
                      )),
                      DataCell(Center(
                        child: Text(
                            "${billsReport.getMonthReport ?? "0"}"),
                      )),
                    ],
                  ),
                  DataRow(
                    cells: <DataCell>[
                      DataCell(Text(
                        S.of(context).custServiced,
                        style: getBoldStyle(
                            color: ColorManager.black,
                            fontSize: FontSize.s14),
                        // textAlign: TextAlign.center,
                      )),
                      DataCell(Center(
                        child: Text(
                            "${userReport.getTodayReport ?? "0"}"),
                      )),
                      DataCell(Center(
                        child: Text(
                            "${userReport.getWeekReport ?? "0"}"),
                      )),
                      DataCell(Center(
                        child: Text(
                            "${userReport.getMonthReport ?? "0"}"),
                      )),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
  }
}
