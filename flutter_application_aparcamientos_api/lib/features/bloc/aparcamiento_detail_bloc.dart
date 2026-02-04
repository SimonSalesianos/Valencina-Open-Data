import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/interfaces/aparcamiento_interface.dart';
import '../../core/models/aparcamiento_list_response.dart';
import 'aparcamiento_detail_event.dart';
import 'aparcamiento_detail_state.dart';

class AparcamientoDetailBloc
    extends Bloc<AparcamientoDetailEvent, AparcamientoDetailState> {
  AparcamientoDetailBloc(this._repo) : super(const AparcamientoDetailInitial()) {
    on<AparcamientoDetailRequested>(_onRequested);
  }

  final AparcamientoRepository _repo;

  Future<void> _onRequested(
    AparcamientoDetailRequested event,
    Emitter<AparcamientoDetailState> emit,
  ) async {
    emit(const AparcamientoDetailLoading());
    try {
     
      final data = await _repo.getAparcamientos(limit: 100, offset: 0);
      final Aparcamiento item = data.results.firstWhere((e) => e.objectId == event.objectId);
      emit(AparcamientoDetailSuccess(item));
    } catch (e) {
      emit(AparcamientoDetailFailure(e.toString()));
    }
  }
}
