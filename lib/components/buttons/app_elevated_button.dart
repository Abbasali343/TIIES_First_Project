
import 'package:flutter/material.dart';

class AppElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  // Colors
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final Color? shadowColor;

  // Dimensions
  final double? width;
  final double height;
  final double borderRadius;
  final double borderWidth;
  final double elevation;

  // Typography
  final double fontSize;
  final FontWeight fontWeight;

  // Icon
  final IconData? icon;
  final double iconSize;
  final bool iconOnRight;

  // States
  final bool isLoading;
  final bool isDisabled;

  // Additional properties
  final EdgeInsetsGeometry? padding;
  final String? tooltip;

  const AppElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.shadowColor,
    this.width,
    this.height = 48,
    this.borderRadius = 12,
    this.borderWidth = 1,
    this.elevation = 2,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w600,
    this.icon,
    this.iconSize = 20,
    this.iconOnRight = false,
    this.isLoading = false,
    this.isDisabled = false,
    this.padding,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final Color contentColor =
        foregroundColor ?? Theme.of(context).colorScheme.primary;

    final Widget button = SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed:
        isDisabled || isLoading ? null : onPressed,

        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          shadowColor: shadowColor,
          elevation: elevation,
          padding: padding ??
              const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: borderColor != null
                ? BorderSide(
              color: borderColor!,
              width: borderWidth,
            )
                : BorderSide.none,
          ),
          textStyle: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
          ),
        ),

        child: isLoading
            ? SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: contentColor,
            semanticsLabel: 'Loading',
          ),
        )
            : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null && !iconOnRight) ...[
              Icon(icon, size: iconSize),
              const SizedBox(width: 8),
            ],

            Flexible(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            if (icon != null && iconOnRight) ...[
              const SizedBox(width: 8),
              Icon(icon, size: iconSize),
            ],
          ],
        ),
      ),
    );

    return tooltip != null
        ? Tooltip(message: tooltip!, child: button)
        : button;
  }
}
