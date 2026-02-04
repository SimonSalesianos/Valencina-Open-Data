import 'package:equatable/equatable.dart';
import 'package:flutter_application_aparcamientos_api/core/models/aparcamiento_list_response.dart';

sealed class AparcamientoListState extends Equatable {
  const AparcamientoListState();

  @override
  List<Object?> get props => [];
}

class AparcamientoListInitial extends AparcamientoListState {
  const AparcamientoListInitial();
}

class AparcamientoListLoading extends AparcamientoListState {
  const AparcamientoListLoading();
}

class AparcamientoListSuccess extends AparcamientoListState {
  const AparcamientoListSuccess(this.items);
  final List<Aparcamiento> items;

  @override
  List<Object?> get props => [items];
}

class AparcamientoListFailure extends AparcamientoListState {
  const AparcamientoListFailure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
