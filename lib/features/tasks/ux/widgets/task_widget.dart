import 'dart:math';

import 'package:flutter/material.dart';
import 'package:note/core/ux/extensions/context_extensions.dart';

class TaskItem {
  const TaskItem({required this.text, this.completed = false});
  final String text;
  final bool completed;
}

class TaskWidget extends StatelessWidget {
  const TaskWidget({super.key, required this.title, required this.items, this.dateLabel, this.onMenu});

  final String title;
  final List<TaskItem> items;
  final String? dateLabel;
  final void Function(String action)? onMenu; // 'delete' | 'archive' | 'update'

  Color _randomCardColor() {
    final seed = title.hashCode ^ (dateLabel?.hashCode ?? 0) ^ items.length.hashCode;
    final random = Random(seed);
    final baseColors = <Color>[
      const Color(0xFFE53935), // red
      const Color(0xFFFB8C00), // orange
      const Color(0xFFFFD54F), // yellow
      const Color(0xFF43A047), // green
      const Color(0xFF1E88E5), // blue
      const Color(0xFF5C6BC0), // indigo
      const Color(0xFF8E24AA), // violet
    ];
    return baseColors[random.nextInt(baseColors.length)];
  }

  @override
  Widget build(BuildContext context) {
    final background = _randomCardColor();
    /*
    final onCard = ThemeData.estimateBrightnessForColor(background) == Brightness.dark
        ? Colors.white
        : Colors.black87;
    */
    final onCard = context.colorScheme.surface;
    final radiusSmall = context.screenSize.width * 0.04;
    final radiusLarge = context.screenSize.width * 0.09;
    return Container(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radiusSmall),
          topRight: Radius.circular(radiusLarge),
          bottomLeft: Radius.circular(radiusSmall),
          bottomRight: Radius.circular(radiusSmall),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: EdgeInsets.all(context.screenSize.width * 0.04),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: onCard,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  if (dateLabel != null)
                    Text(
                      dateLabel!,
                      style: TextStyle(
                        color: onCard.withOpacity(0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
              SizedBox(height: context.screenSize.height * 0.012),
              for (final item in items) ...[
                _TaskRow(text: item.text, checked: item.completed, color: onCard),
                SizedBox(height: context.screenSize.height * 0.01),
              ],
            ],
          ),
          Positioned(
            right: -context.screenSize.width * 0.02,
            bottom: -context.screenSize.width * 0.02,
            child: PopupMenuButton<String>(
              constraints: BoxConstraints(
                minWidth: context.screenSize.width * 0.12,
                maxWidth: context.screenSize.width * 0.14,
              ),
              color: background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.screenSize.width * 0.02),
              ),
              onSelected: (value) => onMenu?.call(value),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'update',
                  padding: EdgeInsets.symmetric(horizontal: context.screenSize.width * 0.02),
                  child: Icon(Icons.edit_outlined, color: onCard),
                ),
                PopupMenuItem(
                  value: 'archive',
                  padding: EdgeInsets.symmetric(horizontal: context.screenSize.width * 0.02),
                  child: Icon(Icons.archive_outlined, color: onCard),
                ),
                PopupMenuItem(
                  value: 'delete',
                  padding: EdgeInsets.symmetric(horizontal: context.screenSize.width * 0.02),
                  child: Icon(Icons.delete_outline_rounded, color: onCard),
                ),
              ],
              icon: Icon(Icons.more_vert, color: onCard),
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({required this.text, required this.checked, required this.color});
  final String text;
  final bool checked;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final size = context.screenSize.width * 0.055;
    return Row(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: checked ? color : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Icon(Icons.check, size: size * 0.6, color: checked ? Colors.white : Colors.transparent),
        ),
        SizedBox(width: context.screenSize.width * 0.025),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 14,
              decoration: checked ? TextDecoration.lineThrough : null,
            ),
          ),
        ),
      ],
    );
  }
}


