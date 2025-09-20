import 'package:equatable/equatable.dart';
import 'package:bookitnow/model/api/response/api_response.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final HomeResponse response;

  const HomeLoaded(this.response);

  @override
  List<Object> get props {
    return [response];
  }

  @override
  String toString() {
    return 'HomeLoaded{response: $response}';
  }
}

class HomeNotLoaded extends HomeState {
  final String error;

  const HomeNotLoaded(this.error);

  @override
  List<Object> get props => [error];

  @override
  String toString() {
    return 'HomeNotLoaded{e: $error}';
  }
}
