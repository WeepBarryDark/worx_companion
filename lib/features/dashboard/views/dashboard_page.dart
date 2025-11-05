import 'package:flutter/material.dart';
import 'package:worx_companion/core/responsive/context_extension.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _searchCtrl = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    @override
    void dispose() {
      _searchCtrl.dispose();
      super.dispose();
    }

    return Scaffold(
      appBar: AppBar( 
        leading: Text("here to test"),
        title: Text('Pink Batteries Sites'),
        actions: context.isMedium
          ? [Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  child: Text("test Case"),
                ),
            ]
          : null,
      ),

    );
  }
}

