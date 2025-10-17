// Fix: hardened Firestore parsing and RGB button integrations.

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'widgets/rgb_flash_controls.dart';

class FirestoreUsersPage extends StatelessWidget {
  const FirestoreUsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FirestoreUsersNotifier()),
        ChangeNotifierProvider(create: (_) => UserFilterNotifier()),
      ],
      child: const _FirestoreUsersView(),
    );
  }
}

class _FirestoreUsersView extends StatefulWidget {
  const _FirestoreUsersView();

  @override
  State<_FirestoreUsersView> createState() => _FirestoreUsersViewState();
}

class _FirestoreUsersViewState extends State<_FirestoreUsersView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    final filter = context.read<UserFilterNotifier>();
    _searchController = TextEditingController(text: filter.query);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters(UserFilterNotifier filter) {
    _searchController.clear();
    filter.reset();
  }

  void _showUserDetails(BuildContext context, UserRecord user) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final localizations = MaterialLocalizations.of(sheetContext);
        final createdLabel = user.createdAt != null
            ? '${localizations.formatMediumDate(user.createdAt!)} at '
                '${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(user.createdAt!))}'
            : 'Unknown';

        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    child: Text(user.initials),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name,
                          style: Theme.of(sheetContext).textTheme.titleLarge,
                        ),
                        Text(
                          user.email,
                          style: Theme.of(sheetContext)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(sheetContext)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _DetailRow(
                icon: Icons.verified_user,
                label: 'Role',
                value: user.role ?? 'Unspecified',
              ),
              _DetailRow(
                icon: Icons.brightness_5,
                label: 'Status',
                value: user.isActive ? 'Active' : 'Disabled',
              ),
              _DetailRow(
                icon: Icons.timer,
                label: 'Created',
                value: createdLabel,
              ),
              if (user.phoneNumber != null && user.phoneNumber!.isNotEmpty)
                _DetailRow(
                  icon: Icons.phone,
                  label: 'Phone',
                  value: user.phoneNumber!,
                ),
              const Spacer(),
              RgbFlashButton.icon(
                onPressed: () => Navigator.of(sheetContext).pop(),
                icon: const Icon(Icons.close),
                label: const Text('Close'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userState = context.watch<FirestoreUsersNotifier>();
    final filter = context.watch<UserFilterNotifier>();
    final rawUsers = userState.users;
    final filteredUsers = filter.apply(rawUsers);
    final roleFilters = rawUsers
        .map((user) => user.role?.trim())
        .whereType<String>()
        .where((role) => role.isNotEmpty)
        .toSet()
        .toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Firestore users'),
        actions: [
          if (filter.hasActiveFilters)
            IconButton(
              tooltip: 'Clear filters',
              icon: const Icon(Icons.filter_alt_off),
              onPressed: () => _clearFilters(filter),
            ),
          if (userState.hasError)
            IconButton(
              tooltip: 'Retry connection',
              icon: const Icon(Icons.refresh),
              onPressed: userState.retry,
            ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (userState.isLoading)
            const LinearProgressIndicator(minHeight: 2),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: context.read<UserFilterNotifier>().updateQuery,
              decoration: InputDecoration(
                labelText: 'Search users',
                hintText: 'Filter by name, email, or role',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: filter.query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.clear),
                        onPressed: () => _clearFilters(filter),
                      ),
              ),
              textInputAction: TextInputAction.search,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '${filteredUsers.length} of ${rawUsers.length} users visible',
              style: theme.textTheme.bodyMedium,
            ),
          ),
          if (roleFilters.isNotEmpty) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilterChip(
                    label: const Text('All roles'),
                    selected: filter.selectedRole == null,
                    onSelected: (_) => filter.setRole(null),
                  ),
                  for (final role in roleFilters)
                    FilterChip(
                      label: Text(role),
                      selected: filter.selectedRole == role,
                      onSelected: (selected) =>
                          filter.setRole(selected ? role : null),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Expanded(
            child: Builder(
              builder: (context) {
                if (userState.isLoading && rawUsers.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (userState.hasError && rawUsers.isEmpty) {
                  return _EmptyPlaceholder(
                    icon: Icons.cloud_off,
                    title: 'Could not reach Firestore',
                    message: userState.errorMessage ??
                        'Check your connection and retry.',
                    actionLabel: 'Retry',
                    onAction: userState.retry,
                  );
                }

                if (filteredUsers.isEmpty) {
                  return _EmptyPlaceholder(
                    icon: Icons.person_search,
                    title: 'No users match your filters',
                    message:
                        'Try updating the search term or clearing the role filter.',
                    actionLabel: 'Clear filters',
                    onAction: filter.hasActiveFilters
                        ? () => _clearFilters(filter)
                        : null,
                  );
                }

                return ListView.separated(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: filteredUsers.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final user = filteredUsers[index];
                    return Card(
                      child: ListTile(
                        isThreeLine: true,
                        leading: CircleAvatar(
                          child: Text(user.initials),
                        ),
                        title: Text(user.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(user.email),
                            if (user.role != null && user.role!.isNotEmpty)
                              Text('Role: ${user.role}'),
                            Text(
                              user.isActive ? 'Active' : 'Disabled',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: user.isActive
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.error,
                              ),
                            ),
                          ],
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _showUserDetails(context, user),
                      ),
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

class _EmptyPlaceholder extends StatelessWidget {
  const _EmptyPlaceholder({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 24),
              RgbFlashButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelMedium
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FirestoreUsersNotifier extends ChangeNotifier {
  FirestoreUsersNotifier() {
    _subscribe();
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _subscription;
  List<UserRecord> _users = const [];
  bool _isLoading = true;
  String? _errorMessage;

  List<UserRecord> get users => List.unmodifiable(_users);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;

  void retry() {
    _subscribe();
  }

  void _subscribe() {
    _subscription?.cancel();
    _isLoading = true;
    notifyListeners();

    _subscription = _firestore.collection('users').snapshots().listen(
      (snapshot) {
        final records = snapshot.docs
            .map((doc) => UserRecord.fromDocument(doc))
            .toList()
          ..sort(
            (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
          );
        _users = records;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (error, stackTrace) {
        _errorMessage = error.toString();
        _isLoading = false;
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stackTrace,
            library: 'firestore users stream',
            context: ErrorDescription('listening to users collection'),
          ),
        );
        notifyListeners();
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

class UserFilterNotifier extends ChangeNotifier {
  String _query = '';
  String? _selectedRole;

  String get query => _query;
  String? get selectedRole => _selectedRole;

  bool get hasActiveFilters => _query.trim().isNotEmpty || _selectedRole != null;

  void updateQuery(String value) {
    final sanitized = value.trim();
    if (sanitized == _query) return;
    _query = sanitized;
    notifyListeners();
  }

  void setRole(String? role) {
    final normalized = role?.trim();
    final nextValue = normalized?.isEmpty == true ? null : normalized;
    if (_selectedRole == nextValue) return;
    _selectedRole = nextValue;
    notifyListeners();
  }

  void reset() {
    if (!hasActiveFilters) return;
    _query = '';
    _selectedRole = null;
    notifyListeners();
  }

  List<UserRecord> apply(List<UserRecord> users) {
    final normalizedQuery = _query.toLowerCase();
    final normalizedRole = _selectedRole?.toLowerCase();
    return users.where((user) {
      final matchesRole = normalizedRole == null ||
          (user.role ?? '').toLowerCase() == normalizedRole;
      final matchesQuery = normalizedQuery.isEmpty ||
          user.matchesQuery(normalizedQuery);
      return matchesRole && matchesQuery;
    }).toList();
  }
}

String _stringOrFallback(dynamic raw, String fallback) {
  if (raw is String) {
    final trimmed = raw.trim();
    if (trimmed.isNotEmpty) {
      return trimmed;
    }
  }
  if (raw != null && raw is! String) {
    _logDataWarning('Unexpected string value type, using fallback.', value: raw);
  }
  return fallback;
}

String? _optionalString(dynamic raw) {
  if (raw is String) {
    final trimmed = raw.trim();
    return trimmed.isNotEmpty ? trimmed : null;
  }
  if (raw != null) {
    _logDataWarning('Unexpected optional string type, ignoring value.', value: raw);
  }
  return null;
}

bool _flexibleBool(dynamic raw, {required bool defaultValue}) {
  if (raw is bool) {
    return raw;
  }
  if (raw is num) {
    return raw != 0;
  }
  if (raw is String) {
    final normalized = raw.trim().toLowerCase();
    if (normalized.isEmpty) {
      return defaultValue;
    }
    if (['true', '1', 'yes', 'y', 'enabled'].contains(normalized)) {
      return true;
    }
    if (['false', '0', 'no', 'n', 'disabled'].contains(normalized)) {
      return false;
    }
  }
  if (raw != null) {
    _logDataWarning('Unexpected boolean value, using default.', value: raw);
  }
  return defaultValue;
}

DateTime? _parseFirestoreDate(dynamic raw) {
  if (raw == null) {
    return null;
  }
  if (raw is Timestamp) {
    return raw.toDate();
  }
  if (raw is DateTime) {
    return raw;
  }
  if (raw is num) {
    final value = raw.toInt();
    if (value <= 0) {
      return null;
    }
    if (value > 1000000000000) {
      return DateTime.fromMillisecondsSinceEpoch(value, isUtc: true).toLocal();
    }
    if (value > 1000000000) {
      return DateTime.fromMillisecondsSinceEpoch(value * 1000, isUtc: true)
          .toLocal();
    }
  }
  if (raw is String) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    final numeric = int.tryParse(trimmed);
    if (numeric != null) {
      return _parseFirestoreDate(numeric);
    }
    final parsed = DateTime.tryParse(trimmed);
    if (parsed != null) {
      return parsed;
    }
  }
  _logDataWarning('Unsupported createdAt value, ignoring.', value: raw);
  return null;
}

void _logDataWarning(String message, {Object? value}) {
  debugPrint(
    'FirestoreUsers warning: $message${value != null ? ' (value: $value)' : ''}',
  );
}

class UserRecord {
  UserRecord({
    required this.id,
    required this.name,
    required this.email,
    this.role,
    this.phoneNumber,
    this.createdAt,
    this.isActive = true,
  });

  final String id;
  final String name;
  final String email;
  final String? role;
  final String? phoneNumber;
  final DateTime? createdAt;
  final bool isActive;

  factory UserRecord.fromDocument(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();

    return UserRecord(
      id: doc.id,
      name: _stringOrFallback(data['name'], 'Unnamed user'),
      email: _stringOrFallback(data['email'], 'unknown@example.com'),
      role: _optionalString(data['role']),
      phoneNumber: _optionalString(data['phone']),
      createdAt: _parseFirestoreDate(data['createdAt']),
      isActive: _flexibleBool(data['isActive'], defaultValue: true),
    );
  }

  String get initials {
    final segments = name.split(RegExp(r'\s+')).where((part) => part.isNotEmpty);
    final firstTwo =
        segments.map((part) => part[0].toUpperCase()).take(2).join();
    return firstTwo.isNotEmpty ? firstTwo : '?';
  }

  bool matchesQuery(String normalizedQuery) {
    final values = [
      name.toLowerCase(),
      email.toLowerCase(),
      if (role != null) role!.toLowerCase(),
      if (phoneNumber != null) phoneNumber!.toLowerCase(),
    ];
    return values.any((value) => value.contains(normalizedQuery));
  }
}
