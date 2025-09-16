import 'package:complete_advanced_flutter/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';

class NottificationPage extends StatefulWidget {
  const NottificationPage({super.key});

  @override
  State<NottificationPage> createState() => _NottificationPageState();
}

class _NottificationPageState extends State<NottificationPage> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(AppStrings.notification),
    );
  }
}