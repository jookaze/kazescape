import 'package:flutter/material.dart';

import '../../models/journal_entry.dart';
import '../../models/song.dart';
import '../../services/database/journal_database.dart';
import '../../widgets/song_picker_dialog.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({super.key});
  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  List<JournalEntry> _entries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    try {
      final entries = await JournalDatabase.instance.getAllEntries();
      if (!mounted) return;
      setState(() {
        _entries = entries;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not load your journal.')),
      );
    }
  }

  Future<void> _addEntry() async {
    final song = await showDialog<Song>(
      context: context,
      builder: (_) => const SongPickerDialog(),
    );
    if (song == null || !mounted) return;

    final titleController = TextEditingController(text: song.title);
    final noteController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String selectedMood = 'Reflective';

    final entry = await showDialog<JournalEntry>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('A moment with music'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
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
                          errorBuilder: (_, __, ___) => const SizedBox(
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
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              song.artist,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  TextFormField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Journal title',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Give this entry a title.'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    value: selectedMood,
                    decoration: const InputDecoration(
                      labelText: 'How does this song feel?',
                    ),
                    items:
                        const [
                              'Reflective',
                              'Peaceful',
                              'Joyful',
                              'Melancholic',
                              'Hopeful',
                              'Nostalgic',
                              'Energised',
                            ]
                            .map(
                              (mood) => DropdownMenuItem(
                                value: mood,
                                child: Text(mood),
                              ),
                            )
                            .toList(),
                    onChanged: (value) {
                      if (value != null)
                        setDialogState(() => selectedMood = value);
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: noteController,
                    decoration: const InputDecoration(
                      labelText: 'Your thoughts',
                      hintText: 'What did this song bring to mind?',
                    ),
                    minLines: 3,
                    maxLines: 5,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Write a few thoughts first.'
                        : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                Navigator.pop(
                  dialogContext,
                  JournalEntry(
                    title: titleController.text.trim(),
                    songId: song.id,
                    songName: song.title,
                    artistName: song.artist,
                    artworkUrl: song.artworkUrl,
                    mood: selectedMood,
                    note: noteController.text.trim(),
                    createdAt: DateTime.now().toIso8601String(),
                  ),
                );
              },
              child: const Text('Save entry'),
            ),
          ],
        ),
      ),
    );

    titleController.dispose();
    noteController.dispose();
    if (entry == null) return;

    try {
      await JournalDatabase.instance.insertEntry(entry);
      await _loadEntries();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save this journal entry.')),
      );
    }
  }

  Future<bool> _confirmDelete() async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete journal entry?'),
            content: const Text('This entry will be permanently deleted.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Keep it'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _deleteEntry(int id) async {
    try {
      await JournalDatabase.instance.deleteEntry(id);
      await _loadEntries();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete this entry.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('My Wind Journal')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addEntry,
        icon: const Icon(Icons.edit_outlined),
        label: const Text('New entry'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _entries.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.auto_stories_outlined,
                      size: 52,
                      color: theme.colorScheme.secondary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Your listening story starts here.',
                      style: theme.textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Choose a song from the music catalog, then write down the mood, memory, or thought it leaves with you.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: _addEntry,
                      icon: const Icon(Icons.add),
                      label: const Text('Write your first entry'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 90),
              itemCount: _entries.length,
              itemBuilder: (context, index) {
                final entry = _entries[index];
                return Dismissible(
                  key: ValueKey(entry.id),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) => _confirmDelete(),
                  onDismissed: (_) => _deleteEntry(entry.id!),
                  background: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    alignment: Alignment.centerRight,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.error,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.delete_outline,
                      color: Colors.white,
                    ),
                  ),
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              if (entry.artworkUrl.isNotEmpty)
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    entry.artworkUrl,
                                    width: 52,
                                    height: 52,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        const SizedBox(
                                          width: 52,
                                          height: 52,
                                          child: Icon(Icons.music_note),
                                        ),
                                  ),
                                )
                              else
                                const SizedBox(
                                  width: 52,
                                  height: 52,
                                  child: Icon(Icons.music_note),
                                ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      entry.title,
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      '${entry.songName}${entry.artistName.isEmpty ? '' : ' • ${entry.artistName}'}',
                                      style: theme.textTheme.bodySmall,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                tooltip: 'Delete entry',
                                onPressed: () async {
                                  if (await _confirmDelete())
                                    _deleteEntry(entry.id!);
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Chip(
                              label: Text(entry.mood),
                              visualDensity: VisualDensity.compact,
                            ),
                          ),
                          Text(entry.note, style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 8),
                          Text(
                            _formatDate(entry.createdAt),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  String _formatDate(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return value;
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}
