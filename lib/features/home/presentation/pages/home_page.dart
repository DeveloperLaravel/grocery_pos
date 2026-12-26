import 'package:grocery_pos/features/master_data/products/data/catalog_repository.dart';
import '../../../../app/navigation/navigation_drawer.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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
        if (getIt.isRegistered<CatalogRepository>()) {
          bloc.watchCatalog(getIt<CatalogRepository>().dashboardChanges());
        }
        return bloc;
      },
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        drawer: const StoreNavigationDrawer(),
        appBar: AppBar(
          title: const Text('الرئيسية'),
          actions: [
            IconButton(
              tooltip: 'حالة الترخيص',
              onPressed: () => context.push('/license/status'),
              icon: const Icon(Icons.verified_user_outlined),
            ),
          ],
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              return state.maybeWhen(
                initial: () => const LoadingView(),
                loading: () => const LoadingView(),
                error: (message) => ErrorView(message: message),
                loaded: (dashboard) => DashboardView(dashboard: dashboard),
                orElse: () => const LoadingView(),
              );
            },
          ),
        ),
      ),
    );
  }
}
