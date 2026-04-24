import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/data_cubit.dart';
import '../cubit/data_state.dart';
import '../widgets/action_bar_widget.dart';
import '../widgets/content_widget.dart';

class DataPage extends StatelessWidget {
  const DataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Processor")),
      body: BlocBuilder<DataCubit, DataState>(
        builder: (context, state) {
          return Column(
            children: [
              const ActionBarWidget(),
              Expanded(child: ContentWidget(state: state)),
            ],
          );
        },
      ),
    );
  }
}