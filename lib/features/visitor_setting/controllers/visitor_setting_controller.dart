import 'package:flutter/foundation.dart';
import 'package:worx_companion/features/dashboard/models/site_item.dart';

import '../models/printer_model.dart';

class VisitorSettingController extends ChangeNotifier {
  // === 站点 ===
  List<SiteItem> sites;
  SiteItem? currentSite;

  // === 打印机状态 ===
  bool initialized = false;
  String printerName = 'Not connected';
  String printerIp = '-';

  // === 下拉：打印选项 & 纸张尺寸 ===
  PrintOption printOption = PrintOption.visitorSmall;
  PaperSize paperSize = PaperSize.size62;

  // === 勾选：访客必填字段 ===
  bool reqFullName = true;
  bool reqPhone = true;
  bool reqEmail = false;
  bool reqWorkType = false;
  bool reqCompany = true;

  VisitorSettingController({
    required this.sites,
    SiteItem? initialSite,
  }) {
    currentSite = initialSite ?? (sites.isNotEmpty ? sites.first : null);
  }

  // —— 站点选择 ——
  void selectSite(SiteItem? site) {
    currentSite = site;
    notifyListeners();
  }

  // —— 打印机初始化（示例） ——
  Future<void> initializePrinter() async {
    await Future.delayed(const Duration(milliseconds: 500));
    initialized = true;
    printerName = 'Brother QL-820NWB';
    printerIp = '192.168.1.68';
    notifyListeners();
  }

  // —— 下拉变更 ——
  void setPrintOption(PrintOption v) {
    printOption = v;
    notifyListeners();
  }

  void setPaperSize(PaperSize v) {
    paperSize = v;
    notifyListeners();
  }

  // —— 勾选变更 ——
  void setReqFullName(bool v) {
    reqFullName = v;
    notifyListeners();
  }

  void setReqPhone(bool v) {
    reqPhone = v;
    notifyListeners();
  }

  void setReqEmail(bool v) {
    reqEmail = v;
    notifyListeners();
  }

  void setReqWorkType(bool v) {
    reqWorkType = v;
    notifyListeners();
  }

  void setReqCompany(bool v) {
    reqCompany = v;
    notifyListeners();
  }

  // —— 保存（示例：返回一个结构，接你后端即可） ——
  Map<String, dynamic> buildPayload() {
    return {
      'siteId': currentSite?.id,
      'printOption': printOption.name,
      'paperSize': paperSize.name,
      'requiredFields': {
        'fullName': reqFullName,
        'phone': reqPhone,
        'email': reqEmail,
        'workType': reqWorkType,
        'company': reqCompany,
      },
    };
  }
}