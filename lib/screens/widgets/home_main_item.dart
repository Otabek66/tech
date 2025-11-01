import 'package:fairtech/core/constants/color/color_const.dart';
import 'package:fairtech/core/extension/size_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeMainItem extends StatelessWidget {
  const HomeMainItem({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    required this.subTitle,
  });

  final String icon;
  final String title;
  final String subTitle;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 30),
        height: context.height * 180,
        width: context.width * 160,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          border: Border.all(width: 2, color: ColorsConst.l246256),
        ),
        child: Column(
          children: [
            Expanded(
                flex: 5,
                child: Container(
                    margin: const EdgeInsets.only(top: 15),
                    height: context.height * 50,
                    child: SvgPicture.asset("assets/icons/appeal_create.svg"))),
            Expanded(
                flex: 1,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                )),
            const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Divider(
                  color: ColorsConst.l246256,
                )),
            Expanded(
                flex: 3,
                child: Text(
                  subTitle,
                  style: const TextStyle(),
                  textAlign: TextAlign.center,
                )),
          ],
        ),
      ),
    );
  }
}
