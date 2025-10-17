// Fix: align theming with Material 3 updates and live provider bindings.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '81testone.dart';
import '82TestTwo.dart';
import 'widgets/rgb_flash_controls.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeModeController()),
        ChangeNotifierProvider(create: (_) => ProviderCatalog()),
        ChangeNotifierProvider(create: (_) => ProviderFilter()),
      ],
      child: Consumer<ThemeModeController>(
        builder: (context, themeController, _) {
          final lightScheme =
              ColorScheme.fromSeed(seedColor: Colors.cyan, brightness: Brightness.light);
          final darkScheme =
              ColorScheme.fromSeed(seedColor: Colors.cyan, brightness: Brightness.dark);

          final lightTheme = ThemeData(
            colorScheme: lightScheme,
            useMaterial3: true,
            scaffoldBackgroundColor: lightScheme.surface,
            appBarTheme: AppBarTheme(
              backgroundColor: lightScheme.surface,
              foregroundColor: lightScheme.onSurface,
              elevation: 0,
            ),
            cardTheme: CardTheme(
              color: lightScheme.surface,
              margin: EdgeInsets.zero,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ).data,
            floatingActionButtonTheme: FloatingActionButtonThemeData(
              backgroundColor: lightScheme.primary,
              foregroundColor: lightScheme.onPrimary,
            ),
            listTileTheme: ListTileThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              tileColor: lightScheme.surface,
            ),
          );

          final darkTheme = ThemeData(
            colorScheme: darkScheme,
            useMaterial3: true,
            scaffoldBackgroundColor: darkScheme.surface,
            appBarTheme: AppBarTheme(
              backgroundColor: darkScheme.surface,
              foregroundColor: darkScheme.onSurface,
              elevation: 0,
            ),
            cardTheme: CardTheme(
              color: darkScheme.surface,
              margin: EdgeInsets.zero,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: darkScheme.outline),
              ),
            ).data,
            floatingActionButtonTheme: FloatingActionButtonThemeData(
              backgroundColor: darkScheme.primary,
              foregroundColor: darkScheme.onPrimary,
            ),
            listTileTheme: ListTileThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              tileColor: darkScheme.surface,
            ),
            switchTheme: SwitchThemeData(
              thumbColor: MaterialStateProperty.resolveWith(
                (states) => states.contains(MaterialState.selected)
                    ? darkScheme.primary
                    : darkScheme.outline,
              ),
              trackColor: MaterialStateProperty.resolveWith(
                (states) => states.contains(MaterialState.selected)
                    ? darkScheme.primaryContainer
                    : darkScheme.outlineVariant,
              ),
            ),
          );

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeController.themeMode,
            home: const ProviderHomePage(),
          );
        },
      ),
    );
  }
}

class ProviderHomePage extends StatelessWidget {
  const ProviderHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider Playground'),
        actions: [
          Consumer<ThemeModeController>(
            builder: (context, controller, _) => IconButton(
              tooltip: controller.isDarkMode ? 'Switch to light mode' : 'Switch to dark mode',
              icon: Icon(controller.isDarkMode ? Icons.dark_mode : Icons.light_mode),
              onPressed: controller.toggleMode,
            ),
          ),
          IconButton(
            tooltip: 'Firestore users',
            icon: const Icon(Icons.people_alt),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const FirestoreUsersPage(),
                ),
              );
            },
          ),
          Consumer<ProviderCatalog>(
            builder: (context, catalog, _) => IconButton(
              tooltip: 'Reset list',
              icon: const Icon(Icons.refresh),
              onPressed: catalog.resetToDefaults,
            ),
          ),
        ],
      ),
      floatingActionButton: RgbFlashFloatingActionButton(
        onPressed: () => context.read<ProviderCatalog>().addSampleProvider(),
        icon: const Icon(Icons.add),
        label: const Text('Add Provider'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Selector<ProviderCatalog, String>(
              selector: (context, catalog) {
                final favoriteCount = catalog.favorites.length;
                return 'You have ${catalog.providers.length} providers '
                    '($favoriteCount favorited)';
              },
              builder: (context, message, _) => Text(
                message,
                style: theme.textTheme.titleMedium,
              ),
            ),
          ),
          Consumer2<ProviderFilter, ProviderCatalog>(
            builder: (context, filter, catalog, _) => SwitchListTile(
              value: filter.showFavoritesOnly,
              onChanged: filter.toggleFavoritesOnly,
              title: const Text('Show favorites only'),
              subtitle: const Text('Keep the list focused on your picks'),
              secondary: Icon(
                filter.showFavoritesOnly ? Icons.star : Icons.star_border,
              ),
            ),
          ),
          const Divider(height: 0),
          Expanded(
            child: Consumer2<ProviderFilter, ProviderCatalog>(
              builder: (context, filter, catalog, _) {
                final providers = filter.showFavoritesOnly
                    ? catalog.favorites
                    : catalog.providers;

                if (providers.isEmpty) {
                  return const Center(
                    child: Text('Nothing here yet. Add a provider!'),
                  );
                }

                return ListView.builder(
                  itemCount: providers.length,
                  itemBuilder: (context, index) {
                    final providerInfo = providers[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.secondaryContainer,
                        foregroundColor: theme.colorScheme.onSecondaryContainer,
                        child: Text(
                          providerInfo.displayInitial,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      title: Text(providerInfo.name),
                      subtitle: Text(providerInfo.description),
                      trailing: IconButton(
                        icon: Icon(
                          providerInfo.isFavorite
                              ? Icons.star
                              : Icons.star_border,
                          color: providerInfo.isFavorite
                              ? theme.colorScheme.primary
                              : null,
                        ),
                        onPressed: () =>
                            context.read<ProviderCatalog>().toggleFavorite(
                                  providerInfo,
                                ),
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ProviderDetailsPage(
                              provider: providerInfo,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProviderInfo {
  ProviderInfo({
    required this.name,
    required this.description,
    this.isFavorite = false,
  });

  final String name;
  final String description;
  bool isFavorite;

  String get displayInitial => name.isNotEmpty ? name[0].toUpperCase() : '?';
}

class ProviderCatalog extends ChangeNotifier {
  ProviderCatalog() {
    _providers = _defaultProviders();
  }

  late List<ProviderInfo> _providers;
  int _dynamicProviderSeed = 0;

  List<ProviderInfo> get providers => List.unmodifiable(_providers);

  List<ProviderInfo> get favorites =>
      _providers.where((element) => element.isFavorite).toList();

  bool isFavoriteProvider(ProviderInfo info) {
    final index = _providers.indexOf(info);
    if (index >= 0) {
      return _providers[index].isFavorite;
    }
    return info.isFavorite;
  }

  void toggleFavorite(ProviderInfo info) {
    info.isFavorite = !info.isFavorite;
    notifyListeners();
  }

  void addSampleProvider() {
    _dynamicProviderSeed += 1;
    final providerNumber = _providers.length + 1;
    _providers.add(
      ProviderInfo(
        name: 'Provider $providerNumber',
        description:
            'Dynamically added provider example #$_dynamicProviderSeed.',
      ),
    );
    notifyListeners();
  }

  void resetToDefaults() {
    _dynamicProviderSeed = 0;
    _providers = _defaultProviders();
    notifyListeners();
  }

  List<ProviderInfo> _defaultProviders() {
    return [
      ProviderInfo(
        name: 'ChangeNotifierProvider',
        description:
            'Provides a ChangeNotifier down the tree. Great for simple state.',
        isFavorite: true,
      ),
      ProviderInfo(
        name: 'FutureProvider',
        description:
            'Builds widgets based on a Future. Handy for async loading.',
      ),
      ProviderInfo(
        name: 'StreamProvider',
        description:
            'Listens to a stream and updates dependents in real-time.',
      ),
      ProviderInfo(
        name: 'ProxyProvider',
        description:
            'Combines values from other providers into a new provider output.',
      ),
    ];
  }
}

class ProviderFilter extends ChangeNotifier {
  bool _showFavoritesOnly = false;

  bool get showFavoritesOnly => _showFavoritesOnly;

  void toggleFavoritesOnly(bool value) {
    if (_showFavoritesOnly == value) return;
    _showFavoritesOnly = value;
    notifyListeners();
  }
}

class ThemeModeController extends ChangeNotifier {
  ThemeModeController()
      : _themeMode =
            WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark
                ? ThemeMode.dark
                : ThemeMode.light;

  ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleMode() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
