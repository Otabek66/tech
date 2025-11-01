
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:io' show Platform;

import 'package:flutter_svg/svg.dart';


class CustomSliverDelegateGuest extends SliverPersistentHeaderDelegate {
  final double expandedHeight;
  final bool hideTitleWhenExpanded;

  CustomSliverDelegateGuest({
    required this.expandedHeight,
    this.hideTitleWhenExpanded = true,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final appBarSize = expandedHeight - shrinkOffset;
    final cardTopPosition = expandedHeight / 1.2 - shrinkOffset;
    final proportion = 2 - (expandedHeight / appBarSize);
    final percent = proportion < 0 || proportion > 1 ? 0.0 : proportion;

    return 
    SizedBox(
        height: expandedHeight + expandedHeight / 2,
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                bottomRight:appBarSize < kToolbarHeight? const Radius.circular(0):const Radius.circular(20),
                bottomLeft: appBarSize < kToolbarHeight? const Radius.circular(0):const Radius.circular(20),
              ),
              child: SizedBox(
                height: appBarSize < kToolbarHeight ? kToolbarHeight + 50 : appBarSize + 50,
                child: AppBar(
                  backgroundColor:Colors.lightBlue,
                  leading: Builder(
                      builder: (contextBuilder) {
                        return IconButton(
                          icon: Icon(Icons.plus_one),
                          // SvgPicture.asset(AppConstants.moreSvg,width: 32, height: 32,),
                          onPressed: () {
                            Scaffold.of(contextBuilder).openDrawer();
                          },
                        );
                      }
                  ),
                  elevation: 0.0,
                  title: Opacity(
                      opacity: hideTitleWhenExpanded ? 1.0 - percent : 1.0,
                      child: Text("Fair tech",
                      // style: context.textStyle.largeTitle1.copyWith(color: Colors.white, fontSize: 18)
                      )
                  ),
                ),
              ),
            ),
            // AppUtils.kGap24,
            Positioned(
              left: 20.0,
              right: 0.0,
              top: cardTopPosition > 0 ? cardTopPosition - 14 : 0,
              bottom: 30.0,
              child: Opacity(
                opacity:percent,
                child: Padding(
                  padding: const EdgeInsets.only(top: 22),
                  child: Text(
                      'Fair tech',
                      // style: context.textStyle.largeTitle1.copyWith(color: Colors.white)s
                  ),
                ),
              ),
            ),
          ],
        ),
      );
   
  }

  @override
  double get maxExtent => expandedHeight + expandedHeight / 2;

  @override
  double get minExtent => Platform.isAndroid? kToolbarHeight + 35: kToolbarHeight + 50;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}