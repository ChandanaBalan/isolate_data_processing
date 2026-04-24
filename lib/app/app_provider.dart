import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../injection/injection_container.dart';
import '../features/data_processing/presentation/cubit/data_cubit.dart';

class AppProvider extends StatelessWidget {
  final Widget child;

  const AppProvider({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DataCubit>(
          create: (_) => sl<DataCubit>(),
        ),
      ],
      child: child,
    );
  }
}