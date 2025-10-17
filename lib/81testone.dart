// Fix: bind provider details to live favorites using Selector refreshes.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '80MainProvider.dart';
import '82TestTwo.dart';

class ProviderDetailsPage extends StatelessWidget {
  const ProviderDetailsPage({
    super.key,
    required this.provider,
  });

  final ProviderInfo provider;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(provider.name),
      ),
      body: Selector<ProviderCatalog, bool>(
        selector: (context, catalog) => catalog.isFavoriteProvider(provider),
        builder: (context, isFavorite, _) {
          final theme = Theme.of(context);
          final favoriteColor =
              isFavorite ? theme.colorScheme.primary : theme.colorScheme.outline;

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  isFavorite ? Icons.star : Icons.star_border,
                  color: favoriteColor,
                  size: 48,
                ),
                const SizedBox(height: 16),
                Text(
                  'What is ${provider.name}?',
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  provider.description,
                  style: theme.textTheme.bodyLarge,
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const FirestoreUsersPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.people_alt),
                  label: const Text('Explore Firestore users'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Back to list'),
                ),
                const SizedBox(height: 12),
                Text(
                  'Tip: use Provider to scope data to widget trees and rebuild only what needs updates.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
