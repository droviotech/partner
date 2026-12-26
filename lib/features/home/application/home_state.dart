import 'package:partner/contracts/home/home_models.dart';

class HomeState {
  const HomeState({this.data, this.loading = false, this.error});

  final PartnerHomeDto? data;
  final bool loading;
  final String? error;

  HomeState copyWith({
    PartnerHomeDto? data,
    bool? loading,
    String? error,
    bool clearError = false,
  }) => HomeState(
    data: data ?? this.data,
    loading: loading ?? this.loading,
    error: clearError ? null : error ?? this.error,
  );
}
