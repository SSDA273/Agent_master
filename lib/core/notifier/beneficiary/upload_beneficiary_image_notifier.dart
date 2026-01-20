import 'dart:io';
import 'package:flutter/material.dart';
import 'package:unitey_agent/core/api/beneficiary/upload_beneficiary_image_api.dart';
import 'package:unitey_agent/models/beneficiary_image_upload_model/beneficiary_image_upload_model.dart';

class UploadBeneficiaryImageNotifier extends ChangeNotifier {
  final UploadBeneficiaryImageAPI _beneficiaryImageAPI = UploadBeneficiaryImageAPI();
  BeneficiaryImageUploadModel? _beneficiaryImageUploadModel;

  Future<BeneficiaryImageUploadModel?> addImageToBeneficiary({
    required BuildContext context,
    required File image,
    required String type,
  }) async {
    try {
      final listData = await _beneficiaryImageAPI.uploadImage(image: image,type: type);
      _beneficiaryImageUploadModel = BeneficiaryImageUploadModel.fromJson(listData);
      notifyListeners();
      return _beneficiaryImageUploadModel;
    } catch(error){
      rethrow;
    }
  }
}
