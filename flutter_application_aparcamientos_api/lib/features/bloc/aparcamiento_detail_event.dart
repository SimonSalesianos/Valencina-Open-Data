import 'package:equatable/equatable.dart';

sealed class AparcamientoDetailEvent extends Equatable {
  const AparcamientoDetailEvent();

  @override
  List<Object?> get props => [];
}

class AparcamientoDetailRequested extends AparcamientoDetailEvent {
  const AparcamientoDetailRequested(this.objectId);

  final int objectId;

  @override
  List<Object?> get props => [objectId];
}
