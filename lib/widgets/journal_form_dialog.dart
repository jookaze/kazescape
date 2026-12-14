import 'package:flutter/material.dart';

import '../models/journal_entry.dart';
import '../models/song.dart';

/// Owns the form controllers for the entire lifetime of the journal dialog.
///
/// Keeping the controllers inside this StatefulWidget prevents the dialog
/// from rebuilding with controllers that have already been disposed.
class JournalFormDialog extends StatefulWidget {
  final Song song;

  const JournalFormDialog({
    super.key,
    required this.song,
  });

  @override
  State<JournalFormDialog> createState() => _JournalFormDialogState();
}

class _JournalFormDialogState extends State<JournalFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;

  static const List<String> _moods = [
    'Reflective',
    'Peaceful',
    'Joyful',
    'Melancholic',
    'Hopeful',
    'Nostalgic',
    'Energised',
  ];

  String _selectedMood = 'Reflective';

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.song.title);
    _noteController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) return;

    final song = widget.song;
    final entry = JournalEntry(
      title: _titleController.text.trim(),
      songId: song.id,
      songName: song.title,
      artistName: song.artist,
      artworkUrl: song.artworkUrl,
      mood: _selectedMood,
      note: _noteController.text.trim(),
      createdAt: DateTime.now().toIso8601String(),
    );

    Navigator.of(context).pop<JournalEntry>(entry);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final song = widget.song;

    return AlertDialog(
      title: const Text('A moment with music'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      song.artworkUrl,
                      width: 54,
                      height: 54,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const SizedBox(
                          width: 54,
                          height: 54,
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      },
                      errorBuilder: (_, _, _) => const SizedBox(
                        width: 54,
                        height: 54,
                        child: Icon(Icons.music_note),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          song.title,
                          style: theme.textTheme.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          song.artist,
                          style: theme.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              TextFormField(
                controller: _titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Journal title',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Give this entry a title.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _selectedMood,
                decoration: const InputDecoration(
                  labelText: 'How does this song feel?',
                ),
                items: _moods
                    .map(
                      (mood) => DropdownMenuItem<String>(
                        value: mood,
                        child: Text(mood),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedMood = value);
                  }
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _noteController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Your thoughts',
                  hintText: 'What did this song bring to mind?',
                  alignLabelWithHint: true,
                ),
                minLines: 3,
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Write a few thoughts first.';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save entry'),
        ),
      ],
    );
  }
}
