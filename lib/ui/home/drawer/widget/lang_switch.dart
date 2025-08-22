import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageSwitcher extends StatefulWidget {
  @override
  State<LanguageSwitcher> createState() => _LanguageSwitcherState();
}

class _LanguageSwitcherState extends State<LanguageSwitcher> {
  @override
  Widget build(BuildContext context) {
    bool isEnglish = context.locale.languageCode == 'en';

    return GestureDetector(
      onTap: () {
        context.setLocale(isEnglish ? Locale('ar') : Locale('en'));
        setState(() {});
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          isEnglish ? 'english'.tr() : 'arabic'.tr(),
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
