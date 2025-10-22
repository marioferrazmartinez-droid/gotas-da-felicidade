import 'package:flutter/material.dart';
import 'message_model.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Message> allMessages;
  final Future<void> Function(Message) onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.allMessages,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final favorites =
    allMessages.where((m) => m.isFavorite == true).toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoritos'),
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          'Você ainda não favoritou nenhuma mensagem.',
          style: TextStyle(fontSize: 16, color: Colors.black54),
          textAlign: TextAlign.center,
        ),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final msg = favorites[index];
          return Card(
            child: ListTile(
              title: Text(
                msg.title,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6.0),
                child: Text(
                  msg.text,
                  style: const TextStyle(fontSize: 16, height: 1.4),
                ),
              ),
              trailing: IconButton(
                tooltip: 'Remover dos favoritos',
                icon: const Icon(Icons.favorite, color: Colors.pinkAccent),
                onPressed: () async {
                  msg.isFavorite = false;
                  await onToggleFavorite(msg);
                  (context as Element).markNeedsBuild();
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
