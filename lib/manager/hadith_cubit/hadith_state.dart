part of 'hadith_cubit.dart';

sealed class HadithState extends Equatable {
  const HadithState();

  @override
  List<Object> get props => [];
}

final class HadithInitial extends HadithState {}

final class HadithLoad extends HadithState {}

final class HadithLoadFailure extends HadithState {
  final String errorMessage;

  HadithLoadFailure({required this.errorMessage});
}

final class HadithSuccessLOad extends HadithState {
  final List<Hadith> hadiths;

  HadithSuccessLOad({required this.hadiths});
}
