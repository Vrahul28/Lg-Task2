import 'package:flutter/material.dart';

class ConnectionWidget extends StatelessWidget {
  final Color color;
  final String connection;
  const ConnectionWidget({
    required this.color,
    required this.connection,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color
              // color: lgService.isConnected
              //     ? AppTheme.getSuccessColor(isColorblindMode)
              //     : AppTheme.getErrorColor(isColorblindMode),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            // lgService.isConnected ? 'Connected' : 'Disconnected',
            connection,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
