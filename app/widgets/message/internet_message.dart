import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';

showInternetMessage(String message) {
  BotToast.showCustomText(
    align: Alignment.center,
    toastBuilder: (close) {
      return Container(
        color: Colors.black.withOpacity(0.45),
        alignment: Alignment.center,
        child: Container(
          width: 300,
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 70,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xffFCCA3D),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8.0),
                    topRight: Radius.circular(8.0),
                  ),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.wifi_off, color: Colors.white, size: 40),
              ),
              Container(
                height: 56,
                alignment: Alignment.center,
                child: Text(
                  "Tidak Ada Internet",
                  style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFF52575f),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                ),
              ),
              Container(
                height: 44,
                width: double.infinity,
                margin: EdgeInsets.fromLTRB(10, 10, 10, 10),
                child: OutlinedButton(
                  onPressed: close,
                  child: Text(
                    "Oke",
                    style: TextStyle(color: Color(0xffFCCA3D)),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
    duration: null,
    onlyOne: false,
  );
}