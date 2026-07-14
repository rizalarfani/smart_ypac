import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';
import 'package:smart_ypac/app/widgets/loading_dialog_widget.dart';

class ConstantUtils {
  static String baseUrl = "http://pembayaran.ypac-semarang.or.id/api/v1";
  // static String baseUrl = "http://192.168.21.197/pasBayar/api/v1";
  static Map<String, String> headers = {'Accept': 'application/json'};

  static void showLoadingDialog() {
    Get.defaultDialog(
      barrierDismissible: false,
      radius: 5,
      contentPadding: const EdgeInsets.all(0),
      titlePadding: const EdgeInsets.all(0),
      title: '',
      content: const LoadingDialogWidget(),
    );
  }

  static void showToastDanger(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: ColorsTheme.dangerColor,
      textColor: Colors.white,
      fontSize: 15,
    );
  }

  static void showToastSuccess(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      textColor: Colors.white,
      fontSize: 15,
    );
  }

  static String getInitials(String string, {int? limitTo}) {
    var buffer = StringBuffer();
    var wordList = string.trim().split(' ');
    if (string.isEmpty) return string;
    if (wordList.length <= 1) return string.characters.first;
    if (limitTo != null && limitTo > wordList.length) {
      for (var i = 0; i < wordList.length; i++) {
        buffer.write(wordList[i][0]);
      }
      return buffer.toString();
    }
    for (var i = 0; i < (limitTo ?? wordList.length); i++) {
      buffer.write(wordList[i][0]);
    }
    return buffer.toString();
  }
}
