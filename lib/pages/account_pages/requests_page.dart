import 'package:flutter/material.dart';
import 'package:oven/widgets/requests_page_widgets/edit_managers_request/branch_managers_options_container.dart';

class RequestsPage extends StatelessWidget {
  const RequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(children: [BranchManagersOptionsContainer()]),
    );
  }
}
