import 'dart:math';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:audioplayers/audioplayers.dart';

import 'message_model.dart';
import 'local_storage_service.dart';
import 'openai_service.dart';
import 'favorites_screen.dart';
import 'auth_service.dart';
import 'login_screen.dart';

class AppPage extends StatefulWidget {
  final bool isDarkMode;
  final Future<void> Function(bool) onToggleTheme;

  const AppPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<AppPage> createState() => _AppPageState();
}

class _AppPageState extends State<AppPage> with TickerProviderStateMixin {
  final LocalStorageService _localStorageService = LocalStorageService();
  final OpenAIService _openAIService = OpenAIService();
  final AuthService _authService = AuthService();

  List<Message> _messages = [];
  bool _isLoading = false;

  // 🔊 Som da chuva
  late final AudioPlayer _audioPlayer;
  bool _isMuted = false;

  // 🌧️ Controle da chuva
  late final AnimationController _rainController;
  final List<Offset> _drops = List.generate(
    64,
        (_) => Offset(Random().nextDouble(), Random().nextDouble()),
  );

  // ✨ Animações
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // ☁️ Posição do botão flutuante (mute)
  Offset _buttonPosition = const Offset(16, 100);

  Message? get _currentMessage => _messages.isNotEmpty ? _messages.first : null;

  @override
  void initState() {
    super.initState();
    _initAudio();
    _initAnimations();
    _loadMessages();
  }

  // ==========================
  // 🎵 ÁUDIO E CHUVA
  // ==========================
  void _initAudio() {
    _audioPlayer = AudioPlayer();
    _audioPlayer.setReleaseMode(ReleaseMode.loop);
    _playRainSound();
  }

  Future<void> _playRainSound() async {
    try {
      await _audioPlayer.play(AssetSource('sounds/light_rain.mp3'));
      setState(() => _isMuted = false);
    } catch (e) {
      debugPrint('Erro ao reproduzir som: $e');
      setState(() => _isMuted = true);
    }
  }

  Future<void> _toggleMute() async {
    if (_isMuted) {
      await _audioPlayer.resume();
    } else {
      await _audioPlayer.pause();
    }
    setState(() => _isMuted = !_isMuted);
  }

  void _initAnimations() {
    // Fade in do texto
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    // Pulso do coração (corrigido range)
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _pulseAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    // Animação da chuva
    _rainController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    _rainController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  // ==========================
  // 📜 LÓGICA DE MENSAGENS
  // ==========================
  Future<void> _loadMessages() async {
    final messages = await _localStorageService.loadMessages();
    setState(() => _messages = messages);
    if (_messages.isNotEmpty) _fadeController.forward(from: 0);
  }

  Future<void> _generateMessage() async {
    setState(() => _isLoading = true);
    try {
      final newText = await _openAIService.generateMotivationalMessage();
      final newMessage = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: "Mensagem do dia 💧",
        text: newText,
        footer: "Compartilhe um pouco de felicidade!",
      );

      setState(() {
        _messages.insert(0, newMessage);
        _isLoading = false;
      });

      await _localStorageService.saveMessages(_messages);
      _fadeController.forward(from: 0);
    } catch (_) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Erro ao gerar mensagem')),
        );
      }
    }
  }

  Future<void> _toggleFavorite(Message message) async {
    _pulseController.forward(from: 0).then((_) => _pulseController.reverse());
    setState(() => message.isFavorite = !message.isFavorite);
    await _localStorageService.saveMessages(_messages);
  }

  Future<void> _openFavorites() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FavoritesScreen(
          allMessages: _messages,
          onToggleFavorite: (msg) async {
            await _toggleFavorite(msg);
            setState(() {});
          },
        ),
      ),
    );
    final refreshed = await _localStorageService.loadMessages();
    setState(() => _messages = refreshed);
  }

  Future<void> _shareOnWhatsApp(String message) async {
    final text = Uri.encodeComponent(message);
    final whatsappUrl = Uri.parse("whatsapp://send?text=$text");
    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('WhatsApp não encontrado neste dispositivo.')),
        );
      }
    }
  }

  // ==========================
  // 🚪 LOGOUT
  // ==========================
  Future<void> _logout() async {
    await _authService.signOut();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          onLoginSuccess: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => AppPage(
                  isDarkMode: widget.isDarkMode,
                  onToggleTheme: widget.onToggleTheme,
                ),
              ),
            );
          },
          isDarkMode: widget.isDarkMode,
          onToggleTheme: widget.onToggleTheme,
        ),
      ),
    );
  }

  // ==========================
  // 🎨 INTERFACE
  // ==========================
  @override
  Widget build(BuildContext context) {
    final messageStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      height: 1.5,
    );

    final metaStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w400,
    );

    final isDark = widget.isDarkMode;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text('Gotas da Felicidade'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Favoritos',
            icon: const Icon(Icons.favorite),
            onPressed: _openFavorites,
          ),
          IconButton(
            tooltip: isDark ? 'Modo Claro' : 'Modo Escuro',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () async => await widget.onToggleTheme(!isDark),
          ),
          IconButton(
            tooltip: 'Sair',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: Stack(
        children: [
          // 🌧️ Fundo animado da chuva
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _rainController,
              builder: (context, _) {
                return CustomPaint(
                  painter: _RainPainter(_drops, _rainController.value, isDark),
                );
              },
            ),
          ),

          // 🌸 Conteúdo principal
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : (_currentMessage == null)
                        ? const Text(
                      'Clique em "Gerar Mensagem" para criar sua primeira gota 🌸',
                      style: TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    )
                        : FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(_currentMessage!.title,
                              textAlign: TextAlign.center,
                              style: metaStyle),
                          const SizedBox(height: 12),
                          Text(_currentMessage!.text,
                              textAlign: TextAlign.center,
                              style: messageStyle),
                          const SizedBox(height: 12),
                          Text(_currentMessage!.footer,
                              textAlign: TextAlign.center,
                              style: metaStyle),
                          const SizedBox(height: 12),

                          // ❤️ Pulso favorito
                          ScaleTransition(
                            scale: _pulseAnimation,
                            child: IconButton(
                              tooltip: _currentMessage!.isFavorite
                                  ? 'Remover dos favoritos'
                                  : 'Adicionar aos favoritos',
                              icon: Icon(
                                _currentMessage!.isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: Colors.pinkAccent,
                                size: 30,
                              ),
                              onPressed: () =>
                                  _toggleFavorite(_currentMessage!),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 🌈 Rodapé com botões
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Tooltip(
                          message: 'Favoritos',
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: _openFavorites,
                            child: const Icon(Icons.favorite_border, size: 24),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Tooltip(
                          message: 'Compartilhar',
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: (_currentMessage == null)
                                ? null
                                : () => Share.share(_currentMessage!.text),
                            child:
                            const Icon(Icons.share, color: Colors.white, size: 24),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Tooltip(
                          message: 'WhatsApp',
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: (_currentMessage == null)
                                ? null
                                : () => _shareOnWhatsApp(_currentMessage!.text),
                            child: const Icon(FontAwesomeIcons.whatsapp,
                                color: Colors.white, size: 24),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _isLoading ? null : _generateMessage,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Gerar Mensagem',
                        style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),

          // 🔘 Botão flutuante (som)
          Positioned(
            left: _buttonPosition.dx,
            top: _buttonPosition.dy,
            child: Draggable(
              feedback: _buildMuteFab(),
              childWhenDragging: const SizedBox.shrink(),
              onDragEnd: (details) {
                setState(() {
                  _buttonPosition = details.offset;
                });
              },
              child: _buildMuteFab(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMuteFab() {
    return FloatingActionButton(
      mini: true,
      onPressed: _toggleMute,
      tooltip: _isMuted ? 'Ativar som da chuva' : 'Desativar som da chuva',
      child: Icon(_isMuted ? Icons.volume_off : Icons.volume_up),
    );
  }
}

class _RainPainter extends CustomPainter {
  final List<Offset> drops;
  final double progress;
  final bool isDark;

  _RainPainter(this.drops, this.progress, this.isDark);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = (isDark ? Colors.white54 : Colors.blueAccent).withOpacity(0.25)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    for (final drop in drops) {
      final dy = (drop.dy + progress) % 1.0;
      final offset = Offset(drop.dx * size.width, dy * size.height);
      canvas.drawLine(offset, offset.translate(0, 12), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RainPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.isDark != isDark;
}
