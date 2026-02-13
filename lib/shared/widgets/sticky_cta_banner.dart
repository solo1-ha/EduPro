import 'package:flutter/material.dart';

/// Bannière sticky en haut : "🎁 1 cours d'essai gratuit après inscription"
class StickyCtaBanner extends StatefulWidget {
  const StickyCtaBanner({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  State<StickyCtaBanner> createState() => _StickyCtaBannerState();
}

class _StickyCtaBannerState extends State<StickyCtaBanner> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();

    final theme = Theme.of(context);
    return Material(
      elevation: 0,
      color: theme.colorScheme.primaryContainer.withValues(alpha: 0.95),
      child: SafeArea(
        bottom: false,
        child: InkWell(
          onTap: widget.onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                const Text('🎁', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '1 cours d\'essai gratuit après inscription',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.close,
                    size: 20,
                    color: theme.colorScheme.onPrimaryContainer.withValues(
                      alpha: 0.7,
                    ),
                  ),
                  onPressed: () => setState(() => _dismissed = true),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
