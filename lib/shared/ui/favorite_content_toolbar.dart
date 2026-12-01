import 'package:material_ui/material_ui.dart';

import '../../domain/favorite_content_filter.dart';
import '../../l10n/l10n.dart';
import 'content_search_field.dart';

class FavoriteContentToolbar extends StatefulWidget {
  const FavoriteContentToolbar({
    super.key,
    required this.title,
    this.onBack,
    this.backTooltip,
    this.playAll,
    this.filter = defaultFavoriteContentFilter,
    this.onChanged,
    this.allowAllFolders = false,
  });

  final String title;
  final String? backTooltip;
  final VoidCallback? onBack;
  final Widget? playAll;
  final FavoriteContentFilter filter;
  final ValueChanged<FavoriteContentFilter>? onChanged;
  final bool allowAllFolders;

  @override
  State<FavoriteContentToolbar> createState() => _FavoriteContentToolbarState();
}

class _FavoriteContentToolbarState extends State<FavoriteContentToolbar> {
  late final _keyword = TextEditingController(text: widget.filter.keyword);

  static String _label(AppLocalizations l10n, FavoriteContentOrder order) =>
      switch (order) {
        FavoriteContentOrder.recentlySaved =>
          l10n.sharedFavoriteOrderRecentlySaved,
        FavoriteContentOrder.mostPlayed => l10n.sharedFavoriteOrderMostPlayed,
        FavoriteContentOrder.recentlyPublished =>
          l10n.sharedFavoriteOrderRecentlyPublished,
      };

  @override
  void dispose() {
    _keyword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final title = Row(
      children: [
        if (widget.onBack != null)
          IconButton(
            tooltip: widget.backTooltip ?? l10n.sharedBackToList,
            onPressed: widget.onBack,
            icon: const Icon(Icons.arrow_back),
          ),
        Expanded(
          child: Text(
            widget.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
    Widget header({Widget? filters}) => Row(
      children: [
        Expanded(child: title),
        if (filters != null) ...[
          const SizedBox(width: 12),
          Expanded(flex: 2, child: filters),
          const SizedBox(width: 12),
        ],
        ?widget.playAll,
      ],
    );

    final onChanged = widget.onChanged;
    if (onChanged == null) return header();
    final filter = widget.filter;
    void submit(String text) => onChanged((
      keyword: text.trim(),
      order: filter.order,
      allFolders: filter.allFolders,
    ));

    final scope = widget.allowAllFolders
        ? PopupMenuButton<bool>(
            key: const ValueKey('favorite-search-scope'),
            tooltip: l10n.sharedSearchScope,
            icon: Icon(
              filter.allFolders
                  ? Icons.folder_copy_outlined
                  : Icons.folder_open_outlined,
              size: 20,
            ),
            itemBuilder: (context) => [
              CheckedPopupMenuItem(
                value: false,
                checked: !filter.allFolders,
                child: Text(l10n.sharedFavoriteScopeCurrent),
              ),
              CheckedPopupMenuItem(
                value: true,
                checked: filter.allFolders,
                child: Text(l10n.sharedFavoriteScopeAll),
              ),
            ],
            onSelected: (allFolders) => onChanged((
              keyword: _keyword.text.trim(),
              order: filter.order,
              allFolders: allFolders,
            )),
          )
        : null;
    final search = ValueListenableBuilder(
      valueListenable: _keyword,
      builder: (context, value, _) => ContentSearchField(
        key: const ValueKey('favorite-content-search'),
        controller: _keyword,
        hintText: filter.allFolders
            ? l10n.sharedFavoriteSearchAllHint
            : l10n.sharedFavoriteSearchFolderHint,
        searchTooltip: l10n.sharedFavoriteSearchTooltip,
        prefixIcon: scope,
        onSearch: (text) {
          FocusScope.of(context).unfocus();
          submit(text);
        },
        onClear: value.text.isNotEmpty || filter.keyword.isNotEmpty
            ? () {
                _keyword.clear();
                submit('');
              }
            : null,
      ),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final inline = constraints.maxWidth >= 600;
        final showOrderLabel = constraints.maxWidth >= (inline ? 760 : 440);
        final filters = Row(
          mainAxisAlignment: inline
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: [
            Flexible(
              fit: inline ? FlexFit.loose : FlexFit.tight,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: inline ? 260 : double.infinity,
                ),
                child: search,
              ),
            ),
            const SizedBox(width: 8),
            PopupMenuButton<FavoriteContentOrder>(
              key: const ValueKey('favorite-content-sort'),
              tooltip: l10n.sharedSortBy(_label(l10n, filter.order)),
              icon: showOrderLabel ? null : const Icon(Icons.sort),
              onSelected: (order) => onChanged((
                keyword: _keyword.text.trim(),
                order: order,
                allFolders: filter.allFolders,
              )),
              itemBuilder: (context) => [
                for (final order in FavoriteContentOrder.values)
                  CheckedPopupMenuItem(
                    value: order,
                    checked: filter.order == order,
                    child: Text(_label(l10n, order)),
                  ),
              ],
              child: showOrderLabel
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.sort, size: 20),
                          const SizedBox(width: 8),
                          Text(_label(l10n, filter.order)),
                        ],
                      ),
                    )
                  : null,
            ),
          ],
        );
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: inline
              ? header(filters: filters)
              : Column(
                  children: [header(), const SizedBox(height: 8), filters],
                ),
        );
      },
    );
  }
}
