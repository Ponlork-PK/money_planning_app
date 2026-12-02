import 'package:flutter/material.dart';
import 'package:money_planning_app/utils/base_colors.dart';

enum SnackBarTypes {
  success(Icons.check_circle_rounded, BaseColors.activeColor, 'success'),
  error(Icons.error_rounded, BaseColors.expense, 'error'),
  warning(Icons.warning_rounded, BaseColors.textFieldError, 'warning'),
  info(Icons.info_rounded, BaseColors.primary, 'info');

  const SnackBarTypes(this.icon, this.color, this.titleKey);

  final IconData icon;
  final Color color;
  final String titleKey;
}
