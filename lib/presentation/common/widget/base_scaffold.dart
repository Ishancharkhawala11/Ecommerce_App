import 'package:ecommerce/core/constants/color_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BaseScaffold extends StatelessWidget {
  final Widget body;
  final AppBar? appBar;
  final Color ? backgroundColor;
  const BaseScaffold({super.key,required this.body,this.backgroundColor,this.appBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body,
      backgroundColor: backgroundColor?? ColorConstants.backgroundColor,
      appBar: appBar,
    );
  }
}
