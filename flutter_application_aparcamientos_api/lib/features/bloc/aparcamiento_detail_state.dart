import 'package:equatable/equatable.dart';
import '../../core/models/aparcamiento_list_response.dart';

sealed class AparcamientoDetailState extends Equatable {
  const AparcamientoDetailState();

  @override
  List<Object?> get props => [];
}

class AparcamientoDetailInitial extends AparcamientoDetailState {
  const AparcamientoDetailInitial();
}

class AparcamientoDetailLoading extends AparcamientoDetailState {
  const AparcamientoDetailLoading();
}

class AparcamientoDetailSuccess extends AparcamientoDetailState {
  const AparcamientoDetailSuccess(this.item);

  final Aparcamiento item;

  @override
  List<Object?> get props => [item];
}

class AparcamientoDetailFailure extends AparcamientoDetailState {
  const AparcamientoDetailFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
