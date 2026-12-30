import '../bloc/history_cubit.dart';
import '../../domain/repositories/home_changes.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

import '../widgets/dashboard_card.dart';
import '../widgets/states/loading_view.dart';
import '../widgets/states/error_view.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final bloc = getIt<HomeBloc>()..add(const HomeEvent.load());
        if (getIt.isRegistered<HomeChanges>()) {
          bloc.watchCatalog(getIt<HomeChanges>().watch());
        }
        return bloc;
      },
      child: BlocProvider<HistoryCubit>(
        create: (_) => getIt<HistoryCubit>(),
        child: const _HomeView(),
      ),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Directionality.of(context),
      child: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeLoaded) {
            context.read<HistoryCubit>().refresh();
          }
        },
        buildWhen: (previous, current) =>
            current is! HomeLoading || previous is HomeError,
        builder: (context, state) {
          if (state is HomeError) return ErrorView(message: state.message);
          if (state is! HomeLoaded) return const LoadingView();
          return DashboardView(dashboard: state.dashboard);
        },
      ),
    );
  }
}
