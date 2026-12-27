import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/sync_repository.dart';
import '../feature/notifications/notifications_cubit.dart';
import '../feature/user/user_bloc.dart';
import '../feature/user/user_event.dart';
import '../feature/user/user_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.repository});

  final SyncRepository repository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<SyncRepository>.value(
      value: repository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (ctx) => UserBloc(repository)..add(const UserRequested()),
          ),
          BlocProvider(create: (ctx) => NotificationsCubit(repository)),
        ],
        // Builder donne un context placé sous les providers : avec celui de
        // HomeScreen, context.read<UserBloc>() lèverait
        // ProviderNotFoundException.
        child: Builder(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Synchronisation TP')),
            body: const _Body(),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () =>
                  context.read<UserBloc>().add(const UserRefreshed()),
              icon: const Icon(Icons.refresh),
              label: const Text('Rafraîchir user'),
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  static const _titleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const Text('Utilisateur', style: _titleStyle),
          const SizedBox(height: 8),
          // Utilisateur (Future -> BLoC)
          BlocConsumer<UserBloc, UserState>(
            listener: (context, state) {
              if (state.error != null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.error!)));
              }
            },
            builder: (context, state) {
              if (state.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.error != null) return Text('Erreur : ${state.error}');
              final user = state.data;
              if (user == null) return const Text('Aucune donnée.');
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(user['name']!),
                  subtitle: Text('Email: ${user['email']} — ID: ${user['id']}'),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          const Text('Notifications (Stream)', style: _titleStyle),
          const SizedBox(height: 8),
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () => context.read<NotificationsCubit>().start(),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Démarrer'),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () => context.read<NotificationsCubit>().stop(),
                icon: const Icon(Icons.stop),
                label: const Text('Arrêter'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Notifications (Stream -> Cubit)
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              if (state.error != null) {
                return Text('Erreur stream : ${state.error}');
              }
              if (!state.listening && state.items.isEmpty && !state.completed) {
                return const Text(
                  'Appuyez sur “Démarrer” pour écouter le flux.',
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (state.listening) const LinearProgressIndicator(),
                  for (final item in state.items)
                    ListTile(
                      leading: const Icon(Icons.notification_important),
                      title: Text(item),
                    ),
                  if (state.completed)
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text('Flux terminé.'),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
