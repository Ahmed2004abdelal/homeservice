import 'package:material_ui/material_ui.dart';

import 'responsive.dart';

SizedBox vSpace(BuildContext context, double height) =>
    SizedBox(height: context.sc(height));

SizedBox hSpace(BuildContext context, double width) =>
    SizedBox(width: context.sc(width));
