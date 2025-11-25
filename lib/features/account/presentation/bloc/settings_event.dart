part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object> get props => [];
}

class ToggleBiometricsEvent extends SettingsEvent {
  final bool isEnabled;

  const ToggleBiometricsEvent(this.isEnabled);

  @override
  List<Object> get props => [isEnabled];
}

class ChangeLanguageEvent extends SettingsEvent {
  final String languageCode;

  const ChangeLanguageEvent(this.languageCode);

  @override
  List<Object> get props => [languageCode];
}
