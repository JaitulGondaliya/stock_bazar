part of 'settings_bloc.dart';

class SettingsState extends Equatable {
  final bool isBiometricsEnabled;
  final String languageCode;

  const SettingsState({
    this.isBiometricsEnabled = false,
    this.languageCode = 'en',
  });

  SettingsState copyWith({bool? isBiometricsEnabled, String? languageCode}) {
    return SettingsState(
      isBiometricsEnabled: isBiometricsEnabled ?? this.isBiometricsEnabled,
      languageCode: languageCode ?? this.languageCode,
    );
  }

  @override
  List<Object> get props => [isBiometricsEnabled, languageCode];
}
