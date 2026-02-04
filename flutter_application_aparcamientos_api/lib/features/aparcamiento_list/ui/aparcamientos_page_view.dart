import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/aparcamiento_list_bloc.dart';
import '../bloc/aparcamiento_list_event.dart';
import '../bloc/aparcamiento_list_state.dart';
import 'aparcamiento_list_item_widget.dart';

class AparcamientosPageView extends StatefulWidget {
  const AparcamientosPageView({super.key});

  @override
  State<AparcamientosPageView> createState() => _AparcamientosPageViewState();
}

class _AparcamientosPageViewState extends State<AparcamientosPageView> {
  @override
  void initState() {
    super.initState();
    context
        .read<AparcamientoListBloc>()
        .add(const AparcamientoListRequested(limit: 20));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aparcamientos bici')),
      body: BlocBuilder<AparcamientoListBloc, AparcamientoListState>(
        builder: (context, state) {
          return switch (state) {
            AparcamientoListInitial() => const SizedBox.shrink(),
            AparcamientoListLoading() =>
              const Center(child: CircularProgressIndicator()),
            AparcamientoListFailure(:final message) =>
              Center(child: Text('Error: $message')),

            AparcamientoListSuccess(:final items) => RefreshIndicator(
              onRefresh: () async {
                context
                    .read<AparcamientoListBloc>()
                    .add(const AparcamientoListRequested(limit: 20));
              },
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) =>
                    AparcamientoListItemWidget(item: items[i]),
              ),
            ),
          };
        },
      ),
    );
  }
}
