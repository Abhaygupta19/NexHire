import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  final String loadingText;
  final bool fullScreen;

  const LoadingWidget({
    super.key,
    this.loadingText = "Loading...",
    this.fullScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          const CircularProgressIndicator(),

          const SizedBox(height: 16),

          Text(
            loadingText,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );

    if (fullScreen) {
      return Scaffold(
        body: content,
      );
    }

    return content;
  }
}