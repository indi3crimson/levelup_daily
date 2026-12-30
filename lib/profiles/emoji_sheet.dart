import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/emoji.dart';

const _suggested = [
  '🏃', '🚴', '🚶', '🏋️', '🧘', '🤸', '🏊', '🥾', //
  '⚽', '🏏', '🏸', '🎾', '🏀', '🏐', '🏓', '🥊',
  '🏢', '💼', '💻', '📚', '✍️', '🎓', '🧠', '📈',
  '🎵', '🎹', '🎸', '🥁', '🎤', '🎨', '📷', '🎮',
  '💧', '☕', '🥗', '🍎', '🥤', '💊', '🍳', '🚭',
  '😴', '🛏️', '🚿', '🪥', '🧹', '🪴', '🐕', '🙏',
  '⭐', '🔥', '⚡', '🚀', '🌅', '🌙', '🌳', '🏔️',
  '🦊', '🐯', '🐼', '🦁', '🐸', '🦄', '🤖', '👾',
];

final _emojiPattern = RegExp(
  // ignore: valid_regexps, the lint does not know this Unicode property
  r'\p{Extended_Pictographic}|[\u{1F1E6}-\u{1F1FF}]|\u20E3',
  unicode: true,
);

/// One visible emoji, however many code points it is made of.
bool isSingleEmoji(String text) =>
    text.characters.length == 1 && _emojiPattern.hasMatch(text);

/// Null when closed without choosing.
Future<String?> showEmojiSheet(BuildContext context, String current) =>
    showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _EmojiSheet(current),
    );

class _EmojiSheet extends StatefulWidget {
  const _EmojiSheet(this.current);

  final String current;

  @override
  State<_EmojiSheet> createState() => _EmojiSheetState();
}

class _EmojiSheetState extends State<_EmojiSheet> {
  bool _invalid = false;

  void _typed(String text) {
    final emoji = text.trim();
    if (isSingleEmoji(emoji)) {
      Navigator.pop(context, emoji);
    } else {
      setState(() => _invalid = emoji.isNotEmpty);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.pickEmoji, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          TextField(
            onChanged: _typed,
            decoration: InputDecoration(
              labelText: l10n.ownEmoji,
              errorText: _invalid ? l10n.emojiInvalid : null,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              for (final emoji in _suggested)
                Semantics(
                  label: emoji,
                  button: true,
                  selected: emoji == widget.current,
                  child: IconButton(
                    isSelected: emoji == widget.current,
                    style: IconButton.styleFrom(
                      backgroundColor: emoji == widget.current
                          ? Theme.of(context).colorScheme.primaryContainer
                          : null,
                    ),
                    onPressed: () => Navigator.pop(context, emoji),
                    icon: Emoji(emoji, size: 28),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
