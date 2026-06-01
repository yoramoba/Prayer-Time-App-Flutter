import 'package:flutter/material.dart';

import '../../../../core/widgets/app_form_fields.dart';
import '../../../../core/widgets/app_page.dart';
import '../../../../shared/models/tasbih_state.dart';
import '../../domain/entities/tasbih_phrase.dart';

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key, required this.state});

  final TasbihState state;

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  @override
  Widget build(BuildContext context) {
    final progress = widget.state.target == 0
        ? 0.0
        : (widget.state.count / widget.state.target).clamp(0.0, 1.0);

    return AppPage(
      title: 'Tasbih',
      subtitle: 'Digital dhikr counter with target and phrase selection.',
      icon: Icons.touch_app,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                initialValue: widget.state.phrase,
                decoration: appInputDecoration(
                  context,
                  label: 'Dhikr',
                  icon: Icons.favorite,
                ),
                items: tasbihPhrases
                    .map(
                      (phrase) =>
                          DropdownMenuItem(value: phrase, child: Text(phrase)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() => widget.state.phrase = value);
                },
              ),
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 210,
                    height: 210,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 12,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        widget.state.count.toString(),
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      Text('of ${widget.state.target}'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 64,
                child: FilledButton.icon(
                  onPressed: () {
                    setState(() {
                      widget.state.count++;
                      if (widget.state.count == widget.state.target) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Target reached.')),
                        );
                      }
                    });
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Count'),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => setState(() => widget.state.count = 0),
                      icon: const Icon(Icons.restart_alt),
                      label: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: widget.state.target,
                      decoration: appInputDecoration(
                        context,
                        label: 'Target',
                        icon: Icons.flag_outlined,
                      ),
                      items: const [33, 99, 100]
                          .map(
                            (target) => DropdownMenuItem(
                              value: target,
                              child: Text(target.toString()),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => widget.state.target = value);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
