import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../extensions/extensions.dart';

/// 月表示ページ
class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.yearmonth, super.key});

  final DateTime yearmonth;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                ElevatedButton(
                  onPressed: () => context.go('/month/${DateTime(yearmonth.year, yearmonth.month - 1).yyyymm}'),
                  child: const Text('先月'),
                ),

                Text(yearmonth.yyyymm, style: const TextStyle(fontSize: 30)),

                ElevatedButton(
                  onPressed: () => context.go('/month/${DateTime(yearmonth.year, yearmonth.month + 1).yyyymm}'),
                  child: const Text('来月'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
