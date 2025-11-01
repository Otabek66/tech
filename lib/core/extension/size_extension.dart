import 'package:flutter/cupertino.dart';

extension ContextExtension on BuildContext{
  MediaQueryData get mediaQueryData => MediaQuery.of(this);
  double get height => mediaQueryData.size.height/812;
  double get width => mediaQueryData.size.width/375;
  double get heightAll => mediaQueryData.size.height;
  double get widthAll => mediaQueryData.size.width;
}