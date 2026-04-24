import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/data_cubit.dart';
import '../cubit/data_state.dart';
import 'status_banner_widget.dart';

class ContentWidget extends StatelessWidget {
  const ContentWidget({super.key, required this.state});

  final DataState state;

  @override
  Widget build(BuildContext context) {
    if (state is Loading) {
      return Column(
        children: [
          const StatusBannerWidget(
            text: 'Processing on a background isolate…',
            color: Colors.blue,
          ),
          const Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Working; the UI should stay responsive.'),
                ],
              ),
            ),
          ),
        ],
      );
    }

    if (state is Loaded) {
      final s = state as Loaded;
      if (s.data.isEmpty) {
        return Column(
          children: [
            const StatusBannerWidget(
              text: 'No records to show',
              color: Colors.orange,
            ),
            const Expanded(
              child: Center(
                child: Text('Add or process data to see results here.'),
              ),
            ),
          ],
        );
      }

      return Column(
        children: [
          const StatusBannerWidget(
            text: 'Results ready',
            color: Colors.green,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: s.data.length,
              itemBuilder: (_, i) {
                final item = s.data[i];
                return ListTile(
                  leading: CircleAvatar(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.all(2),
                        child: Text(
                          '${item.id}',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                  ),
                  title: Text(item.value),
                );
              },
            ),
          ),
        ],
      );
    }

    if (state is ErrorState) {
      final s = state as ErrorState;
      return Column(
        children: [
          const StatusBannerWidget(
            text: 'Something went wrong',
            color: Colors.red,
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(s.message, textAlign: TextAlign.center),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<DataCubit>().retry(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return const Center(
      child: Text('Use “Process” to run heavy work in a background isolate.'),
    );
  }
}
