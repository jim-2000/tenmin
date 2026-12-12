import 'package:flutter/material.dart';

import 'package:tenmin/features/notices/presentation/widgets/filters/filter_chips_bar.dart';
import 'package:tenmin/features/notices/presentation/widgets/notices_content.dart';

// Filter chips on top, the current state below.
class NoticesBody extends StatelessWidget {
  const NoticesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        FilterChipsBar(),
        Expanded(child: NoticesContent()),
      ],
    );
  }
}
