import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';
import 'crossword_generator_widget.dart';
import 'crossword_puzzle_widget.dart';
import 'puzzle_completed_widget.dart';

class CrosswordPuzzleApp extends StatelessWidget {
  const CrosswordPuzzleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return _EagerInitialization(
      child: Scaffold(
        appBar: AppBar(
          actions: [_CrosswordPuzzleAppMenu()],
          titleTextStyle: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          title: Text('Crossword Puzzle'),
        ),
        body: SafeArea(
          child: Consumer(
            builder: (context, ref, _) {
              final workQueueAsync = ref.watch(workQueueProvider);
              final puzzleSolved = ref.watch(
                puzzleProvider.select((puzzle) => puzzle.solved),
              );

              return workQueueAsync.when(
                data: (workQueue) {
                  if (puzzleSolved) {
                    return PuzzleCompletedWidget();
                  }
                  if (workQueue.isCompleted &&
                      workQueue.crossword.characters.isNotEmpty) {
                    return CrosswordPuzzleWidget();
                  }
                  return CrosswordGeneratorWidget();
                },
                loading: () => Center(child: CircularProgressIndicator()),
                error: (error, stackTrace) => Center(child: Text('$error')),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _EagerInitialization extends ConsumerWidget {
  const _EagerInitialization({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(wordListProvider);
    return child;
  }
}

class _CrosswordPuzzleAppMenu extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectivity = ref.watch(connectivityStatusProvider);
    final source = ref.watch(currentCrosswordSourceProvider);

    return MenuAnchor(
      menuChildren: [
        SubmenuButton(
          menuChildren: [
            for (final entry in CrosswordSize.values)
              MenuItemButton(
                onPressed: () => ref.read(sizeProvider.notifier).setSize(entry),
                leadingIcon: entry == ref.watch(sizeProvider)
                    ? Icon(Icons.radio_button_checked_outlined)
                    : Icon(Icons.radio_button_unchecked_outlined),
                child: Text(entry.label),
              ),
          ],
          child: Text('Grid Size'),
        ),
        SubmenuButton(
          menuChildren: [
            MenuItemButton(
              onPressed: connectivity.when(
                data: (status) => status != ConnectivityResult.none
                    ? () => ref
                        .read(currentCrosswordSourceProvider.notifier)
                        .setSource(CrosswordSource.remote)
                    : null,
                loading: () => null,
                error: (error, stackTrace) => null,
              ),
              leadingIcon: source == CrosswordSource.remote
                  ? Icon(Icons.radio_button_checked_outlined)
                  : Icon(Icons.radio_button_unchecked_outlined),
              child: Text('Alumnos'),
            ),
            MenuItemButton(
              onPressed: () => ref
                  .read(currentCrosswordSourceProvider.notifier)
                  .setSource(CrosswordSource.local),
              leadingIcon: source == CrosswordSource.local
                  ? Icon(Icons.radio_button_checked_outlined)
                  : Icon(Icons.radio_button_unchecked_outlined),
              child: Text('Aleatorio'),
            ),
          ],
          child: Text('Crossword Source'),
        ),
      ],
      builder: (context, controller, child) => IconButton(
        onPressed: () => controller.open(),
        icon: Icon(Icons.settings),
      ),
    );
  }
}