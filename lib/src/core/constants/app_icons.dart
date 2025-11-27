library app_icons;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AppIcons {
  // Common Icons
  static const IconData home = Icons.home;
  static const IconData settings = Icons.settings;
  static const IconData person = Icons.person;
  static const IconData email = Icons.email;
  static const IconData lock = Icons.lock;
  static const IconData visibility = Icons.visibility;
  static const IconData visibilityOff = Icons.visibility_off;
  // static const IconData arrowBack = Icons.arrow_back;
  static const IconData menu = Icons.menu;
  static const IconData search = Icons.search;
  static const IconData notification = Icons.notifications;
  static const IconData favorite = Icons.favorite;
  static const IconData share = Icons.share;
  static const IconData info = Icons.info;
  static const IconData error = Icons.error;
  static const IconData success = Icons.check_circle;
  static const IconData warning = Icons.warning;
  static const IconData delete = Icons.delete;
  static const IconData edit = Icons.edit;
  static const IconData add = FontAwesomeIcons.add;
  static const IconData close = Icons.close;
  static const IconData refresh = Icons.refresh;
  static const IconData download = Icons.download;
  static const IconData upload = Icons.upload;
  static const IconData calendar = Icons.calendar_today;
  static const IconData location = Icons.location_on;
  static const IconData phone = Icons.phone;
  static const IconData link = Icons.link;
  static const IconData chevronRight = FontAwesomeIcons.chevronRight;
  static const IconData chevronLeft = FontAwesomeIcons.chevronLeft;

  static const IconData chevronDown = FontAwesomeIcons.chevronDown;

  // Directional Icons (RTL support)
  static String arrowForward(bool isRTL) =>
      isRTL ? 'assets/icons/arrow_back.svg' : 'assets/icons/arrow_forward.svg';
  static String arrowBack(bool isRTL) =>
      isRTL ? 'assets/icons/arrow_forward.svg' : 'assets/icons/arrow_back.svg';
  // Helper method to get RTL-aware icon
  static String getDirectionalIcon(String baseIcon, bool isRTL) {
    final Map<String, String> rtlMap = {
      'arrow_forward': arrowForward(isRTL),
      'arrow_back': arrowBack(isRTL),
    };
    return rtlMap[baseIcon] ?? baseIcon;
  }
}
