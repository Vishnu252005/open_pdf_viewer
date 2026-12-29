import 'package:flutter/material.dart';

import '../open_pdf_controller.dart';
import '../open_pdf_strings.dart';
import '../open_pdf_theme.dart';

/// Crisp rectangular top toolbar for [OpenPdfViewer].
class OpenPdfToolbar extends StatelessWidget {
  const OpenPdfToolbar({
    super.key,
    required this.controller,
    required this.theme,
    this.strings = const OpenPdfStrings(),
    this.title,
    this.leading,
    this.trailing = const [],
    this.showSearchButton = true,
    this.showZoomControls = true,
    this.showReadingModeButton = true,
  });

  final OpenPdfController controller;
  final OpenPdfThemeData theme;
  final OpenPdfStrings strings;
  final Widget? title;
  final Widget? leading;
  final List<Widget> trailing;
  final bool showSearchButton;
  final bool showZoomControls;
  final bool showReadingModeButton;

  Future<void> _showJumpToPageDialog(BuildContext context) async {
    final pageCount = controller.pageCount;
    if (!controller.isReady || pageCount <= 0) return;

    final textController = TextEditingController(
      text: controller.currentPage.toString(),
    );
    textController.selection = TextSelection(
      baseOffset: 0,
      extentOffset: textController.text.length,
    );

    final result = await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        void submit() {
          final parsed = int.tryParse(textController.text.trim());
          if (parsed != null) {
            Navigator.of(dialogContext).pop(parsed);
          }
        }

        return AlertDialog(
          backgroundColor: theme.surfaceColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(theme.controlRadius),
            side: BorderSide(color: theme.borderColor),
          ),
          title: Text(
            strings.jumpToPageTitle,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: theme.foregroundColor,
            ),
          ),
          content: TextField(
            controller: textController,
            autofocus: true,
            keyboardType: TextInputType.number,
            style: TextStyle(color: theme.foregroundColor, fontSize: 14),
            decoration: InputDecoration(
              hintText: '${strings.jumpToPageHint} (1–$pageCount)',
              hintStyle: TextStyle(color: theme.mutedColor, fontSize: 13),
              filled: true,
              fillColor: theme.backgroundColor,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(theme.controlRadius),
                borderSide: BorderSide(color: theme.borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(theme.controlRadius),
                borderSide: BorderSide(color: theme.borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(theme.controlRadius),
                borderSide: BorderSide(color: theme.accentColor),
              ),
            ),
            onSubmitted: (_) => submit(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: TextButton.styleFrom(
                foregroundColor: theme.mutedColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(theme.controlRadius),
                ),
              ),
              child: Text(strings.cancelLabel),
            ),
            FilledButton(
              onPressed: submit,
              style: FilledButton.styleFrom(
                backgroundColor: theme.accentColor,
                foregroundColor: theme.surfaceColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(theme.controlRadius),
                ),
              ),
              child: Text(strings.goLabel),
            ),
          ],
        );
      },
    );

    textController.dispose();
    if (result != null) {
      await controller.goToPage(result);
    }
  }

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
                tooltip: strings.previousPageTooltip,
                theme: theme,
                onPressed: controller.isReady && currentPage > 1
                    ? controller.previousPage
                    : null,
              ),
              const SizedBox(width: 6),
              Tooltip(
                message: strings.jumpToPageTitle,
                child: InkWell(
                  borderRadius: BorderRadius.circular(theme.controlRadius),
                  onTap: controller.isReady && pageCount > 0
                      ? () => _showJumpToPageDialog(context)
                      : null,
                  child: Container(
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
                ),
              ),
              const SizedBox(width: 6),
              _ToolbarButton(
                icon: Icons.chevron_right,
                tooltip: strings.nextPageTooltip,
                theme: theme,
                onPressed: controller.isReady && currentPage < pageCount
                    ? controller.nextPage
                    : null,
              ),
              const Spacer(),
              if (showZoomControls && !isCompact) ...[
                _ToolbarButton(
                  icon: Icons.remove,
                  tooltip: strings.zoomOutTooltip,
                  theme: theme,
                  onPressed: controller.isReady ? controller.zoomOut : null,
                ),
                Tooltip(
                  message: strings.resetZoomTooltip,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(theme.controlRadius),
                    onTap: controller.isReady ? controller.resetZoom : null,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      child: Text(
                        '$zoomPercent%',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.mutedColor,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                ),
                _ToolbarButton(
                  icon: Icons.add,
                  tooltip: strings.zoomInTooltip,
                  theme: theme,
                  onPressed: controller.isReady ? controller.zoomIn : null,
                ),
                const SizedBox(width: 8),
              ],
              if (showReadingModeButton) ...[
                _ToolbarButton(
                  icon: _modeIcon(controller.readingMode),
                  tooltip: strings.readingModeTooltip,
                  theme: theme,
                  onPressed: controller.cycleReadingMode,
                ),
                const SizedBox(width: 6),
              ],
              if (showSearchButton)
                _ToolbarButton(
                  icon: Icons.search,
                  tooltip: strings.searchTooltip,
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
