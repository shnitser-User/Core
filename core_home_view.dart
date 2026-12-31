import 'package:flutter/material.dart';
import '../controllers/core_controller.dart';

/// Головний екран шаблону CORE.
class CoreHomeView extends StatelessWidget {
  final CoreController controller;

  const CoreHomeView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final state = controller.tokenState;
        return Scaffold(
          appBar: AppBar(title: const Text('CORE — SNT')),
          body: Center(
            child: Text(
              'Баланс: ${state.balance.toStringAsFixed(2)} ${state.symbol}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        );
      },
    );
  }
}
