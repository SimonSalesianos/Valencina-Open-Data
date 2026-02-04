import 'package:equatable/equatable.dart';

sealed class AparcamientoListEvent extends Equatable {
  const AparcamientoListEvent();

  @override
  List<Object?> get props => [];
}

class AparcamientoListRequested extends AparcamientoListEvent {
  const AparcamientoListRequested({this.limit = 20, this.offset = 0});
  final int limit;
  final int offset;

  @override
  List<Object?> get props => [limit, offset];
}
