// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';


class CustomElevatedButton extends StatelessWidget {
  final String? label;
  final void Function()? onTap;
  final double height;
  final double width;
  final double labelSize;
  final Color? color;
  final Color? loadingColor;
  final bool loading;
  final double loadingSize;



  const CustomElevatedButton({
    Key? key,
   required this.label,
    required this.onTap,
    this.width = double.infinity,
    this.height = 45.0,
    this.labelSize = 16.0,
    this.color,
    required this.loading,
    required this.loadingSize, 
    required this.loadingColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: (loading == false)
            ? Text(
                label!,
                maxLines: 1,
                style: theme.textTheme.subtitle1!.copyWith(
                  color: loadingColor,
                  fontSize: labelSize,
                ),
              )
            :  SpinKitCircle(
          color:  loadingColor??Colors.white,
          size: loadingSize,
        ),
      ),
    );
  }
}
