import 'package:equatable/equatable.dart';

enum StateType{
  initial, loading, success, failure
}

class StateBox<T> extends Equatable{
  final StateType type;
  final T? data;
  final String? failure;

  const StateBox({
    required this.type,
    this.data,
    this.failure,
  });

  bool get isFailure => type == StateType.failure;
  bool get isSuccess => type == StateType.success;
  bool get isInitial => type == StateType.initial;
  bool get isLoading => type == StateType.loading;

  const StateBox.initial() : this(type: StateType.initial);
  const StateBox.loading() : this(type: StateType.loading);
  const StateBox.success({required T data}) : this(type: StateType.success, data: data);
  const StateBox.successWithoutData() : this(type: StateType.success);
  const StateBox.failure(String failure) : this(type: StateType.failure, failure: failure);

  @override
  List<Object?> get props => [type, data, failure];
}
