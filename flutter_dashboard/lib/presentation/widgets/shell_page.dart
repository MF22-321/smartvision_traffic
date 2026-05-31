import 'package:flutter/material.dart';
import 'package:flutter_dashboard/presentation/widgets/sidebar.dart';

class ShellPage extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget> actions;

  const ShellPage({
    super.key,
    required this.title,
    required this.child,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 920;

    return Scaffold(
      drawer: isWide ? null : const Sidebar(),
      appBar: AppBar(
        title: Text(title),
        actions: actions,
        backgroundColor: const Color(0xFF141B21),
      ),
      body: Row(
        children: [
          if (isWide) const SizedBox(width: 248, child: Sidebar()),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
