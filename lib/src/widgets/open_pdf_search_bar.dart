import 'package:flutter/material.dart';

import '../open_pdf_controller.dart';
import '../open_pdf_strings.dart';
import '../open_pdf_theme.dart';

/// Collapsible in-document text search bar with match counter and navigation.
class OpenPdfSearchBar extends StatefulWidget {
  const OpenPdfSearchBar({
    super.key,
    required this.controller,
    required this.theme,
    this.strings = const OpenPdfStrings(),
  });

  final OpenPdfController controller;
  final OpenPdfThemeData theme;
  final OpenPdfStrings strings;

  @override
  State<OpenPdfSearchBar> createState() => _OpenPdfSearchBarState();
}

class _OpenPdfSearchBarState extends State<OpenPdfSearchBar> {
  final TextEditingController _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final ctrl = widget.controller;
    final strings = widget.strings;
    final countLabel = ctrl.matchCount > 0
        ? '${ctrl.activeMatchNumber} / ${ctrl.matchCount}'
        : _inputController.text.trim().isEmpty
            ? ''
            : strings.noMatchesLabel;

    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: theme.surfaceColor,
        border: Border(
          bottom: BorderSide(color: theme.borderColor),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 32,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: theme.backgroundColor,
                borderRadius: BorderRadius.circular(theme.controlRadius),
                border: Border.all(color: theme.borderColor),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 16, color: theme.mutedColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      autofocus: true,
                      style: TextStyle(fontSize: 13, color: theme.foregroundColor),
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: strings.searchPlaceholder,
                        hintStyle: TextStyle(fontSize: 13, color: theme.mutedColor),
                      ),
                      onChanged: (value) {
                        setState(() {});
                        ctrl.search(value);
                      },
                      onSubmitted: (_) => ctrl.nextMatch(),
                    ),
                  ),
                  if (countLabel.isNotEmpty)
                    Text(
                      countLabel,
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.mutedColor,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          _SearchIconButton(
            icon: Icons.keyboard_arrow_up,
            tooltip: strings.previousMatchTooltip,
            theme: theme,
            onPressed: ctrl.matchCount > 0 ? ctrl.previousMatch : null,
          ),
          const SizedBox(width: 4),
          _SearchIconButton(
            icon: Icons.keyboard_arrow_down,
            tooltip: strings.nextMatchTooltip,
            theme: theme,
            onPressed: ctrl.matchCount > 0 ? ctrl.nextMatch : null,
          ),
          const SizedBox(width: 4),
          _SearchIconButton(
            icon: Icons.close,
            tooltip: strings.closeSearchTooltip,
            theme: theme,
            onPressed: () {
              _inputController.clear();
              ctrl.setSearchOpen(false);
            },
          ),
        ],
      ),
    );
  }
}

class _SearchIconButton extends StatelessWidget {
  const _SearchIconButton({
    required this.icon,
    required this.tooltip,
    required this.theme,
    this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final OpenPdfThemeData theme;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      height: 32,
      child: IconButton(
        padding: EdgeInsets.zero,
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        color: onPressed != null ? theme.foregroundColor : theme.mutedColor,
        style: IconButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(theme.controlRadius),
            side: BorderSide(color: theme.borderColor),
          ),
        ),
      ),
    );
  }
}
