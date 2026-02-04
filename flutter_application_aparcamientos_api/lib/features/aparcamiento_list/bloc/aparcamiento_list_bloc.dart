import 'dart:convert';

import 'package:flutter_application_aparcamientos_api/core/models/aparcamiento_list_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/aparcamiento_service.dart';
import 'aparcamiento_list_event.dart';
import 'aparcamiento_list_state.dart';

class AparcamientoListBloc extends Bloc<AparcamientoListEvent, AparcamientoListState> {
  AparcamientoListBloc(this._service) : super(const AparcamientoListInitial()) {
    on<AparcamientoListRequested>(_onRequested);
  }

  final AparcamientoService _service;

  Future<void> _onRequested(
    AparcamientoListRequested event,
    Emitter<AparcamientoListState> emit,
  ) async {
    emit(const AparcamientoListLoading());
    try {
      final response = await _service.fetchAparcamientos(
        limit: event.limit,
        offset: event.offset,
      );

      if (response.statusCode != 200) {
        emit(AparcamientoListFailure('HTTP ${response.statusCode}: ${response.body}'));
        return;
      }

      final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
      final List results = (json['results'] as List?) ?? const [];

      final items = results
          .whereType<Map>()
          .map((e) => Aparcamiento.fromJson(e.cast<String, dynamic>()))
          .toList();

      emit(AparcamientoListSuccess(items));
    } catch (e) {
      emit(AparcamientoListFailure(e.toString()));
    }
  }
}
