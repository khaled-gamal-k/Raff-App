import 'package:flutter/material.dart';

import 'app_loader.dart';

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
  });

  final bool isLoading;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isLoading,
      child: Stack(
        children: [
          child,
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: isLoading
                  ? const Stack(
                      key: ValueKey('loading'),
                      children: [
                        ModalBarrier(
                          color: Color(0x99121016),
                          dismissible: false,
                        ),
                        Center(child: AppLoader(withBackground: true)),
                      ],
                    )
                  : const SizedBox.shrink(key: ValueKey('idle')),
            ),
          ),
        ],
      ),
    );
  }
}
