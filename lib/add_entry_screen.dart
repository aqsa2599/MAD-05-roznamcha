
import 'package:material_ui/material_ui.dart';

import '../entry.dart';
import '../widgets/mood_icon.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key, required this.onSave});

  final ValueChanged<Entry> onSave;

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  Mood _mood = Mood.happy;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  String? _validateTitle(String? value) {
    final title = value?.trim() ?? '';

    if (title.isEmpty) {
      return 'Please enter a title.';
    }

    return null;
  }

  // TODO 7 SOLVED
  void _save() {
    if (_formKey.currentState!.validate()) {
      final entry = Entry(
        title: _titleController.text.trim(),
        body: _bodyController.text.trim(),
        date: DateTime.now(),
        mood: _mood,
      );

      widget.onSave(entry);

      Navigator.pop(context);
    }
  }

  Widget _moodChip(Mood mood) {
    return ChoiceChip(
      avatar: Icon(moodIcon(mood), size: 18),
      label: Text(mood.label),
      showCheckmark: false,
      selected: _mood == mood,
      onSelected: (_) {
        setState(() {
          _mood = mood;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('New entry'),
      ),

      body: Form(
        key: _formKey,

        child: ListView(
          padding: const EdgeInsets.all(24),

          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              validator: _validateTitle,
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: _bodyController,
              decoration: const InputDecoration(
                labelText: 'What happened today?',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
            ),

            const SizedBox(height: 16),

            Text('Mood', style: text.titleSmall),

            const SizedBox(height: 8),

            Wrap(
              spacing: 8,
              children: [
                _moodChip(Mood.happy),
                _moodChip(Mood.okay),
                _moodChip(Mood.sad),
              ],
            ),

            const SizedBox(height: 24),

            FilledButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
