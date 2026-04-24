import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/data_entity.dart';
import '../cubit/data_cubit.dart';

class ActionBarWidget extends StatelessWidget {
  const ActionBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: FilledButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text('Process sample data'),
              onPressed: () {
                final data = List.generate(
                  50_000,
                  (i) => DataEntity(id: i, value: 'Item ${50_000 - i}'),
                );
                context.read<DataCubit>().process(data);
              },
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: () {
              context.read<DataCubit>().process(const <DataEntity>[]);
            },
            child: const Text('Empty set'),
          ),
        ],
      ),
    );
  }
}
