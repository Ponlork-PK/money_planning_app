import 'package:flutter/material.dart';

class BaseColors {
  // Neutral
  static const white = Color(0xFFFFFFFF);

  // Brand blues
  static const primary = Color(0xFF0797FF); // main blue
  static const primaryLight = Color(0xFF4DB6FF);

  static const lightGrey = Color(0xFFf2f4f5);
  static const lightBlack = Color(0xFF0f0f0f);
  static const black = Color(0xFF000000);
  static const grey = Color(0xFF9E9E9E);
  static const textFieldError = Color(0xFFFA915C);

  // Light mode
  static const background = Color(0xFFF5F5F5); // screen bg
  static const itemIconBg = Color(0xFFD9D9D9);
  static const lightBottomNavBg = white; // bottom nav background
  static const lightInputFill = white; // input field fill
  static const lightChipBg = white; // unselected chip background

  // Dark mode
  static const darkBackground = Color(0xFF050B18);
  static const darkCard = Color(0xFF0F172A);
  static const darkCardBorder = Color(0xFF1F2937);

  // Status
  static const income = Color(0xFF34B230); // green (Income, success)
  static const expense = Color(0xFFE24343); // red (Expense)

  // Appbar
  static const appBarTitle = white;

  // Text
  static const textPrimary = Color(0xFF222222);
  static const textSecondary = Color(0xFF777777);

  static const darkTextPrimary = white;
  static const darkTextSecondary = Color(0xFF9CA3AF);

  // On-color (text/icon on primary buttons, selected chips, etc.)
  static const onPrimaryButton = white; // light & dark
  static const onSelectedChip = white; // selected chip label
  static const onDarkCard = white; // text/icon on dark cards

  static const divider = Color(0xFFE0E0E0);
  static const darkDivider = Color(0xFF1F2933);

  // Active Color for buttons
  static const activeColor = Color(0xFF34B230);
}
