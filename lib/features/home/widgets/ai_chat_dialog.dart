import 'package:flutter/material.dart';

import '../../../shared/services/gemini_chat_service.dart';

class AiChatDialog extends StatefulWidget {
  const AiChatDialog({super.key});

  @override
  State<AiChatDialog> createState() => _AiChatDialogState();
}

class _AiChatDialogState extends State<AiChatDialog> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      role: 'model',
      text: 'Xin chao, toi la gau Chat AI cua Tokyo Nihongo. '
          'Ban co the hoi tu vung, hoi thoai, ngu phap N5, hoac luyen noi theo chu de.',
    ),
  ];

  static const List<String> _suggestions = [
    'Hay cho toi tu vung buoi sang bang tieng Nhat.',
    'Cho toi 5 cau chao buoi sang trinh do N5.',
    'Giai thich cach dung ohayou va ohayou gozaimasu.',
    'Tao hoi thoai ngan ve di hoc buoi sang.',
  ];

  bool _isSending = false;

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendPrompt([String? prompt]) async {
    final text = (prompt ?? _controller.text).trim();
    if (text.isEmpty || _isSending) {
      return;
    }

    setState(() {
      _messages.add(_ChatMessage(role: 'user', text: text));
      _isSending = true;
      _controller.clear();
    });
    _scrollToBottom();

    try {
      final response = await GeminiChatService.sendMessage(
        _messages
            .map(
              (message) => GeminiChatTurn(
                role: message.role,
                text: message.text,
              ),
            )
            .toList(),
      );

      if (!mounted) {
        return;
      }

      setState(() {
        _messages.add(_ChatMessage(role: 'model', text: response));
      });
      _scrollToBottom();
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _messages.add(
          _ChatMessage(
            role: 'model',
            text: error.toString().replaceFirst('Exception: ', ''),
            isError: true,
          ),
        );
      });
      _scrollToBottom();
    } finally {
      if (mounted) {
        setState(() {
          _isSending = false;
        });
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) {
        return;
      }
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFBF7),
          borderRadius: BorderRadius.circular(28),
        ),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF2E8),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFD27C74)),
                  ),
                  child: const Icon(
                    Icons.smart_toy_rounded,
                    color: Color(0xFFC15D53),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chat AI',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF2C2723),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        'Gemini tutor cho tu vung, ngu phap va hoi thoai',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF7E7771),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _suggestions
                  .map(
                    (suggestion) => InkWell(
                      onTap: _isSending ? null : () => _sendPrompt(suggestion),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFEFF1),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: const Color(0xFFF2CBD2),
                          ),
                        ),
                        child: Text(
                          suggestion,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFFD61F45),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFECE3DD)),
                ),
                child: ListView.separated(
                  controller: _scrollController,
                  itemCount: _messages.length + (_isSending ? 1 : 0),
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    if (_isSending && index == _messages.length) {
                      return const Align(
                        alignment: Alignment.centerLeft,
                        child: _TypingBubble(),
                      );
                    }

                    final message = _messages[index];
                    final isUser = message.role == 'user';

                    return Align(
                      alignment: isUser
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 260),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isUser
                              ? const Color(0xFFD61F45)
                              : message.isError
                                  ? const Color(0xFFFFE8EC)
                                  : const Color(0xFFF8F1EB),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          message.text,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isUser
                                ? Colors.white
                                : message.isError
                                    ? const Color(0xFFC9274D)
                                    : const Color(0xFF332E2B),
                            height: 1.45,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE7DFD8)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendPrompt(),
                      decoration: const InputDecoration(
                        hintText: 'Vi du: hay cho toi tu vung buoi sang...',
                        border: InputBorder.none,
                        isCollapsed: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _isSending ? null : _sendPrompt,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: _isSending
                              ? const Color(0xFFF0E7E2)
                              : const Color(0xFFD61F45),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          _isSending
                              ? Icons.hourglass_top_rounded
                              : Icons.send_rounded,
                          color: _isSending
                              ? const Color(0xFF8A7D74)
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({
    required this.role,
    required this.text,
    this.isError = false,
  });

  final String role;
  final String text;
  final bool isError;
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F1EB),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          _TypingDot(),
          SizedBox(width: 5),
          _TypingDot(),
          SizedBox(width: 5),
          _TypingDot(),
        ],
      ),
    );
  }
}

class _TypingDot extends StatelessWidget {
  const _TypingDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: const BoxDecoration(
        color: Color(0xFFB9A89A),
        shape: BoxShape.circle,
      ),
    );
  }
}
