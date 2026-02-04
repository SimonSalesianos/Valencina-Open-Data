import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/services/aparcamiento_service.dart';
import 'features/aparcamiento_list/bloc/aparcamiento_list_bloc.dart';
import 'features/aparcamiento_list/ui/aparcamientos_page_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (_) => AparcamientoListBloc(AparcamientoService()),
        child: const AparcamientosPageView(),
      ),
    );
  }
}
