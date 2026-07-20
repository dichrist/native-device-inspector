import 'package:flutter/material.dart';
import 'package:native_device_inspector/app/widgets/app_scaffold.dart';

import '../widgets/overview_content.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(title: 'Overview', body: OverviewContent());
  }
}
