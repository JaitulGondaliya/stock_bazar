import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'settings_event.dart';
part 'settings_state.dart';

@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsState()) {
    on<ToggleBiometricsEvent>(_onToggleBiometrics);
    on<ChangeLanguageEvent>(_onChangeLanguage);
  }

  void _onToggleBiometrics(
    ToggleBiometricsEvent event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(isBiometricsEnabled: event.isEnabled));
  }

  void _onChangeLanguage(
    ChangeLanguageEvent event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(languageCode: event.languageCode));
  }
}
