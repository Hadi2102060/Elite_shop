import 'package:flutter/material.dart';

class ESectionHeading extends StatelessWidget {
  const ESectionHeading({
    super.key,
    this.textColor,
    this.buttonTitle = "See All",
    this.showActionButton = true,
    required this.title,
    this.onPressed,
    this.textStyle,
  });

  final Color? textColor;
  final bool showActionButton;
  final String title, buttonTitle;
  final void Function()? onPressed;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style:
              textStyle ??
              Theme.of(
                context,
              ).textTheme.titleMedium!.apply(color: textColor ?? Colors.black),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),

        if (showActionButton)
          TextButton(onPressed: onPressed, child: Text(buttonTitle)),
      ],
    );
  }
}
