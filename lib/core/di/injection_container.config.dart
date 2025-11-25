// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/account/data/datasources/account_local_data_source.dart'
    as _i36;
import '../../features/account/data/repositories/account_repository_impl.dart'
    as _i857;
import '../../features/account/domain/repositories/account_repository.dart'
    as _i1067;
import '../../features/account/domain/usecases/change_password_usecase.dart'
    as _i874;
import '../../features/account/domain/usecases/get_bank_accounts_usecase.dart'
    as _i782;
import '../../features/account/domain/usecases/get_profile_usecase.dart'
    as _i682;
import '../../features/account/domain/usecases/update_profile_usecase.dart'
    as _i23;
import '../../features/account/presentation/bloc/account_bloc.dart' as _i708;
import '../../features/account/presentation/bloc/profile_bloc.dart' as _i254;
import '../../features/account/presentation/bloc/settings_bloc.dart' as _i13;
import '../../features/ipo/data/datasources/ipo_local_data_source.dart'
    as _i1042;
import '../../features/ipo/data/repositories/ipo_repository_impl.dart' as _i182;
import '../../features/ipo/domain/repositories/ipo_repository.dart' as _i890;
import '../../features/ipo/domain/usecases/get_ipos_usecase.dart' as _i875;
import '../../features/ipo/presentation/bloc/ipo_bloc.dart' as _i740;
import '../../features/portfolio/data/datasources/portfolio_local_data_source.dart'
    as _i497;
import '../../features/portfolio/data/repositories/portfolio_repository_impl.dart'
    as _i452;
import '../../features/portfolio/domain/repositories/portfolio_repository.dart'
    as _i965;
import '../../features/portfolio/domain/usecases/get_holdings_usecase.dart'
    as _i344;
import '../../features/portfolio/presentation/bloc/portfolio_bloc.dart'
    as _i716;
import '../../features/stock_market/data/datasources/stock_local_data_source.dart'
    as _i798;
import '../../features/stock_market/data/repositories/stock_repository_impl.dart'
    as _i519;
import '../../features/stock_market/domain/repositories/stock_repository.dart'
    as _i68;
import '../../features/stock_market/domain/usecases/get_stock_details_usecase.dart'
    as _i994;
import '../../features/stock_market/domain/usecases/get_watchlist_usecase.dart'
    as _i410;
import '../../features/stock_market/presentation/bloc/stock_detail_bloc.dart'
    as _i144;
import '../../features/stock_market/presentation/bloc/watchlist_bloc.dart'
    as _i269;
import '../services/auth_service.dart' as _i745;
import '../theme/bloc/theme_bloc.dart' as _i279;
import 'injection_container.dart' as _i809;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.factory<_i13.SettingsBloc>(() => _i13.SettingsBloc());
    gh.lazySingleton<_i745.AuthService>(() => _i745.AuthService());
    gh.lazySingleton<_i798.StockLocalDataSource>(
      () => _i798.StockLocalDataSourceImpl(),
    );
    gh.factory<_i279.ThemeBloc>(
      () => _i279.ThemeBloc(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i36.AccountLocalDataSource>(
      () => _i36.AccountLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i1067.AccountRepository>(
      () => _i857.AccountRepositoryImpl(gh<_i36.AccountLocalDataSource>()),
    );
    gh.lazySingleton<_i1042.IpoLocalDataSource>(
      () => _i1042.IpoLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i497.PortfolioLocalDataSource>(
      () => _i497.PortfolioLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i890.IpoRepository>(
      () => _i182.IpoRepositoryImpl(gh<_i1042.IpoLocalDataSource>()),
    );
    gh.lazySingleton<_i68.StockRepository>(
      () => _i519.StockRepositoryImpl(gh<_i798.StockLocalDataSource>()),
    );
    gh.lazySingleton<_i874.ChangePasswordUseCase>(
      () => _i874.ChangePasswordUseCase(gh<_i1067.AccountRepository>()),
    );
    gh.lazySingleton<_i782.GetBankAccountsUseCase>(
      () => _i782.GetBankAccountsUseCase(gh<_i1067.AccountRepository>()),
    );
    gh.lazySingleton<_i682.GetProfileUseCase>(
      () => _i682.GetProfileUseCase(gh<_i1067.AccountRepository>()),
    );
    gh.lazySingleton<_i23.UpdateProfileUseCase>(
      () => _i23.UpdateProfileUseCase(gh<_i1067.AccountRepository>()),
    );
    gh.lazySingleton<_i875.GetIposUseCase>(
      () => _i875.GetIposUseCase(gh<_i890.IpoRepository>()),
    );
    gh.factory<_i708.AccountBloc>(
      () => _i708.AccountBloc(
        gh<_i682.GetProfileUseCase>(),
        gh<_i745.AuthService>(),
      ),
    );
    gh.lazySingleton<_i965.PortfolioRepository>(
      () => _i452.PortfolioRepositoryImpl(gh<_i497.PortfolioLocalDataSource>()),
    );
    gh.factory<_i254.ProfileBloc>(
      () => _i254.ProfileBloc(gh<_i23.UpdateProfileUseCase>()),
    );
    gh.lazySingleton<_i994.GetStockDetailsUseCase>(
      () => _i994.GetStockDetailsUseCase(gh<_i68.StockRepository>()),
    );
    gh.lazySingleton<_i410.GetWatchlistUseCase>(
      () => _i410.GetWatchlistUseCase(gh<_i68.StockRepository>()),
    );
    gh.factory<_i740.IpoBloc>(() => _i740.IpoBloc(gh<_i875.GetIposUseCase>()));
    gh.factory<_i144.StockDetailBloc>(
      () => _i144.StockDetailBloc(gh<_i994.GetStockDetailsUseCase>()),
    );
    gh.lazySingleton<_i344.GetHoldingsUseCase>(
      () => _i344.GetHoldingsUseCase(gh<_i965.PortfolioRepository>()),
    );
    gh.factory<_i716.PortfolioBloc>(
      () => _i716.PortfolioBloc(gh<_i344.GetHoldingsUseCase>()),
    );
    gh.factory<_i269.WatchlistBloc>(
      () => _i269.WatchlistBloc(gh<_i410.GetWatchlistUseCase>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i809.RegisterModule {}
