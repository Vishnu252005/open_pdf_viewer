import 'package:flutter/material.dart';

import '../open_pdf_controller.dart';
import '../open_pdf_theme.dart';

/// Crisp rectangular top toolbar for [OpenPdfViewer].
class OpenPdfToolbar extends StatelessWidget {
  const OpenPdfToolbar({
    super.key,
    required this.controller,
    required this.theme,
    this.title,
    this.leading,
    this.trailing = const [],
    this.showSearchButton = true,
    this.showZoomControls = true,
    this.showReadingModeButton = true,
  });

  final OpenPdfController controller;
  final OpenPdfThemeData theme;
  final Widget? title;
  final Widget? leading;
  final List<Widget> trailing;
  final bool showSearchButton;
  final bool showZoomControls;
  final bool showReadingModeButton;

  @override
  Widget build(BuildContext context) {
    final pageCount = controller.pageCount;
    final currentPage = controller.currentPage;
    final zoomPercent = (controller.currentZoom * 100).round();

    return Container(
      height: theme.toolbarHeight,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: theme.surfaceColor,
        border: Border(
          bottom: BorderSide(color: theme.borderColor),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 520;
          return Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: 8),
              ],
              if (title != null && !isCompact) ...[
                Flexible(
                  child: DefaultTextStyle(
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: theme.foregroundColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                    child: title!,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              _ToolbarButton(
                icon: Icons.chevron_left,
                tooltip: 'Previous page',
                theme: theme,
                onPressed: controller.isReady && currentPage > 1
                    ? controller.previousPage
                    : null,
              ),
              const SizedBox(width: 6),
              Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: theme.backgroundColor,
                  borderRadius: BorderRadius.circular(theme.controlRadius),
                  border: Border.all(color: theme.borderColor),
                ),
                child: Text(
                  pageCount > 0 ? '$currentPage / $pageCount' : '-- / --',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: theme.foregroundColor,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              _ToolbarButton(
                icon: Icons.chevron_right,
                tooltip: 'Next page',
                theme: theme,
                onPressed: controller.isReady && currentPage < pageCount
                    ? controller.nextPage
                    : null,
              ),
              const Spacer(),
              if (showZoomControls && !isCompact) ...[
                _ToolbarButton(
                  icon: Icons.remove,
                  tooltip: 'Zoom out',
                  theme: theme,
                  onPressed: controller.isReady ? controller.zoomOut : null,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    '$zoomPercent%',
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.mutedColor,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                _ToolbarButton(
                  icon: Icons.add,
                  tooltip: 'Zoom in',
                  theme: theme,
                  onPressed: controller.isReady ? controller.zoomIn : null,
                ),
                const SizedBox(width: 8),
              ],
              if (showReadingModeButton) ...[
                _ToolbarButton(
                  icon: _modeIcon(controller.readingMode),
                  tooltip: 'Switch reading mode',
                  theme: theme,
                  onPressed: controller.cycleReadingMode,
                ),
                const SizedBox(width: 6),
              ],
              if (showSearchButton)
                _ToolbarButton(
                  icon: Icons.search,
                  tooltip: 'Search document',
                  theme: theme,
                  active: controller.isSearchOpen,
                  onPressed: controller.toggleSearch,
                ),
              if (trailing.isNotEmpty) ...[
                const SizedBox(width: 6),
                ...trailing,
              ],
            ],
          );
        },
      ),
    );
  }

  IconData _modeIcon(OpenPdfReadingMode mode) => switch (mode) {
        OpenPdfReadingMode.light => Icons.light_mode_outlined,
        OpenPdfReadingMode.dark => Icons.dark_mode_outlined,
        OpenPdfReadingMode.sepia => Icons.auto_stories_outlined,
      };
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.icon,
    required this.tooltip,
    required this.theme,
    this.active = false,
    this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final OpenPdfThemeData theme;
  final bool active;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final bgColor = active ? theme.accentColor : Colors.transparent;
    final fgColor = active
        ? theme.surfaceColor
        : (onPressed != null ? theme.foregroundColor : theme.mutedColor);

    return SizedBox(
      width: 32,
      height: 32,
      child: IconButton(
        padding: EdgeInsets.zero,
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, size: 17),
        color: fgColor,
        style: IconButton.styleFrom(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(theme.controlRadius),
            side: BorderSide(
              color: active ? theme.accentColor : theme.borderColor,
            ),
          ),
        ),
      ),
    );
  }
}
