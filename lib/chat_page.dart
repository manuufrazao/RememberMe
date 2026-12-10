import 'package:flutter/material.dart';
import 'package:rememberme/routine_shell.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text: 'Oi! Pode me contar o que está deixando essa tarefa difícil. Vou ouvir sem julgamentos e, se você quiser, pensamos juntos em um primeiro passo.',
      isAssistant: true,
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: text, isAssistant: false));
      _messages.add(_ChatMessage(text: _replyTo(text), isAssistant: true));
      _messageController.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _replyTo(String message) {
    final lower = message.toLowerCase();
    if (lower.contains('cansad') ||
        lower.contains('exaust') ||
        lower.contains('energia')) {
      return 'Faz sentido que seja mais difícil quando você está sem energia. Não precisamos resolver tudo agora: uma pausa curta ou só preparar o que vai precisar já pode contar como começo. Qual dessas opções parece mais leve?';
    }
    if (lower.contains('medo') ||
        lower.contains('ansios') ||
        lower.contains('preocup')) {
      return 'Obrigado por dividir isso comigo. Quando algo preocupa, podemos diminuir o tamanho do próximo passo. O que seria uma versão bem pequena e segura dessa tarefa para hoje?';
    }
    if (lower.contains('tempo') ||
        lower.contains('ocupad') ||
        lower.contains('corrid')) {
      return 'Parece que seu dia está cheio. Em vez de tentar encaixar tudo, que tal escolher só 5 minutos ou separar um horário realista? Você prefere adaptar a tarefa ou deixá-la para outro momento?';
    }
    return 'Entendo. Obrigado por me contar. O que você sente que está por trás dessa dificuldade: falta de tempo, energia, clareza ou outra coisa? Podemos encontrar juntos um passo pequeno, sem pressão.';
  }

  @override
  Widget build(BuildContext context) {
    return RoutineShell(
      selectedIndex: 1,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Estou aqui para ouvir.',
                  style: TextStyle(
                    color: routineInk,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Sem julgamentos. No seu ritmo.',
                  style: TextStyle(color: routineMuted, fontSize: 14),
                ),
                SizedBox(height: 8),
                Text(
                  'Apoio para sua rotina — não substitui acompanhamento profissional.',
                  style: TextStyle(color: routineMuted, fontSize: 12),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
              itemCount: _messages.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text(
                      'CONVERSA COM O ASSISTENTE',
                      style: TextStyle(
                        color: routineMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                      ),
                    ),
                  );
                }
                final message = _messages[index - 1];
                return Align(
                  alignment: message.isAssistant
                      ? Alignment.centerLeft
                      : Alignment.centerRight,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 330),
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      color: message.isAssistant
                          ? Colors.white
                          : const Color(0xFFDCE8FF),
                      borderRadius: BorderRadius.circular(18),
                      border: message.isAssistant
                          ? Border.all(color: routineBorder)
                          : null,
                    ),
                    child: Text(
                      message.text,
                      style: const TextStyle(
                        color: routineInk,
                        fontSize: 15,
                        height: 1.45,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      minLines: 1,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Escreva o que está sentindo...',
                        hintStyle: const TextStyle(color: routineMuted),
                        filled: true,
                        fillColor: routineBackground,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Enviar mensagem',
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.arrow_upward_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.text, required this.isAssistant});

  final String text;
  final bool isAssistant;
}
