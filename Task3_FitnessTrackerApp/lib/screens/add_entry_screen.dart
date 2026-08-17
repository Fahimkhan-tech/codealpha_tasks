import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import '../models/workout_entry.dart';
import '../theme/app_theme.dart';

/// Screen for logging a new fitness activity manually.
class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _exerciseController = TextEditingController();
  final _durationController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _stepsController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  static const List<Map<String, String>> _quickExercises = [
    {'emoji': '🏃', 'label': 'Running'},
    {'emoji': '🚶', 'label': 'Walking'},
    {'emoji': '🚴', 'label': 'Cycling'},
    {'emoji': '🧘', 'label': 'Yoga'},
    {'emoji': '🏊', 'label': 'Swimming'},
    {'emoji': '🏋️', 'label': 'Gym / Weights'},
  ];

  @override
  void dispose() {
    _exerciseController.dispose();
    _durationController.dispose();
    _caloriesController.dispose();
    _stepsController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration(String label, {String? hint, String? emoji}) {
    return InputDecoration(
      labelText: emoji != null ? '$emoji  $label' : label,
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textMuted),
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.calories, width: 1.5),
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final entry = WorkoutEntry(
      id: const Uuid().v4(),
      exerciseType: _exerciseController.text.trim(),
      durationMinutes: int.parse(_durationController.text.trim()),
      caloriesBurned: int.parse(_caloriesController.text.trim()),
      steps: _stepsController.text.trim().isEmpty
          ? 0
          : int.parse(_stepsController.text.trim()),
      date: _selectedDate,
    );

    Navigator.of(context).pop(entry);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Row(
          children: [
            Text('📝', style: TextStyle(fontSize: 18)),
            SizedBox(width: 8),
            Text('Log Activity'),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _exerciseController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: _fieldDecoration(
                  'Exercise Type',
                  hint: 'e.g. Running, Yoga, Cycling',
                  emoji: '💪',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an exercise type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _quickExercises.map((e) {
                  final selected = _exerciseController.text == e['label'];
                  return ChoiceChip(
                    label: Text('${e['emoji']}  ${e['label']}'),
                    selected: selected,
                    onSelected: (_) {
                      setState(() => _exerciseController.text = e['label']!);
                    },
                    selectedColor: AppColors.calories,
                    labelStyle: TextStyle(
                      color: selected
                          ? AppColors.background
                          : AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                    backgroundColor: AppColors.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: selected
                            ? AppColors.calories
                            : AppColors.border,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _durationController,
                style: const TextStyle(color: AppColors.textPrimary),
                keyboardType: TextInputType.number,
                decoration: _fieldDecoration('Duration (minutes)', emoji: '⏱️'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter duration';
                  }
                  if (int.tryParse(value.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _caloriesController,
                style: const TextStyle(color: AppColors.textPrimary),
                keyboardType: TextInputType.number,
                decoration: _fieldDecoration('Calories Burned', emoji: '🔥'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter calories burned';
                  }
                  if (int.tryParse(value.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stepsController,
                style: const TextStyle(color: AppColors.textPrimary),
                keyboardType: TextInputType.number,
                decoration: _fieldDecoration('Steps (optional)', emoji: '🚶'),
                validator: (value) {
                  if (value != null &&
                      value.trim().isNotEmpty &&
                      int.tryParse(value.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Container(
                decoration: AppTheme.boxCard(),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  leading: const Text('📅', style: TextStyle(fontSize: 18)),
                  title: const Text('Date'),
                  subtitle:
                      Text(DateFormat('EEEE, MMM d, y').format(_selectedDate)),
                  trailing: const Icon(Icons.chevron_right,
                      color: AppColors.textMuted),
                  onTap: _pickDate,
                ),
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.check),
                label: const Text('Save Activity'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
