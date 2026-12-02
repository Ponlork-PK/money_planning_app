import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:money_planning_app/utils/base_colors.dart';

class ItemListWidget extends StatelessWidget {
  final String? id;
  final IconData icons;
  final String itemName;
  final String price;
  final Color color;
  final bool isSlidable;
  final void Function(BuildContext)? onDelete;
  const ItemListWidget(
      {super.key,
      this.id,
      required this.icons,
      required this.itemName,
      required this.price,
      required this.color,
      this.isSlidable = true,
      this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(id),
      enabled: isSlidable,
      endActionPane: ActionPane(
          motion: const BehindMotion(),
          extentRatio: 0.25,
          children: [
            SlidableAction(
              onPressed: onDelete,
              backgroundColor: BaseColors.expense,
              foregroundColor: BaseColors.white,
              icon: Icons.delete,
              label: 'delete'.tr,
              alignment: Alignment.center,
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(14),
                  topRight: Radius.circular(14)),
            )
          ]),
      child: SizedBox(
        child: Row(
          spacing: 10,
          children: [
            CircleAvatar(
                radius: 26,
                backgroundColor: Theme.of(context).colorScheme.onSurface,
                child: Icon(icons, size: 32, color: BaseColors.iconColor)),
            Expanded(
              child: Text(
                itemName,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Text(price,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: color, fontWeight: FontWeight.bold))
          ],
        ),
      ),
    );
  }
}
