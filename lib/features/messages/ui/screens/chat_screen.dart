import 'package:homeservice/core/helper/extensions.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/messages/data/models/conversation_model.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.conversation});

  final ConversationModel conversation;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late final List<ChatMessageModel> _messages;

  @override
  void initState() {
    super.initState();
    _messages = [...widget.conversation.messages];
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(
        ChatMessageModel(
          id: 'mine-${_messages.length}',
          text: text,
          timeLabel: 'Now',
          isMine: true,
        ),
      );
      _controller.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final conversation = widget.conversation;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(
                context.sc(12),
                context.sc(12),
                context.sc(20),
                context.sc(12),
              ),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Semantics(
                    button: true,
                    label: 'Back',
                    excludeSemantics: true,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: context.pop,
                      child: SizedBox(
                        width: context.sc(40),
                        height: context.sc(40),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          size: context.sc(24),
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  ClipOval(
                    child: Image.asset(
                      conversation.providerImagePath,
                      width: context.sc(40),
                      height: context.sc(40),
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.medium,
                    ),
                  ),
                  SizedBox(width: context.sc(12)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          conversation.providerName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.font16TextPrimarySemiBold.scaled(
                            context,
                          ),
                        ),
                        Text(
                          conversation.serviceTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.font11TextSubtleRegular.scaled(
                            context,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                controller: _scrollController,
                padding: EdgeInsets.all(context.sc(20)),
                itemCount: _messages.length,
                separatorBuilder: (_, _) => SizedBox(height: context.sc(12)),
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return _MessageBubble(message: message);
                },
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(
                context.sc(20),
                context.sc(12),
                context.sc(20),
                context.sc(20),
              ),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: context.sc(48),
                      padding: EdgeInsets.symmetric(horizontal: context.sc(16)),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(context.sc(24)),
                        border: Border.all(color: AppColors.inactive),
                      ),
                      child: TextField(
                        controller: _controller,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _send(),
                        cursorColor: AppColors.primary,
                        style: AppTextStyle.font14TextPrimaryRegular.scaled(
                          context,
                        ),
                        decoration: InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: 'Type a message',
                          hintStyle: AppTextStyle.font14TextSecondaryRegular
                              .scaled(context),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: context.sc(12)),
                  Semantics(
                    button: true,
                    label: 'Send message',
                    excludeSemantics: true,
                    child: Material(
                      color: AppColors.primary,
                      shape: const CircleBorder(),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: _send,
                        child: SizedBox(
                          width: context.sc(48),
                          height: context.sc(48),
                          child: Icon(
                            Icons.send_rounded,
                            size: context.sc(22),
                            color: AppColors.textOnPrimary,
                          ),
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

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final ChatMessageModel message;

  @override
  Widget build(BuildContext context) {
    final alignment = message.isMine
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.sc(260)),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.sc(14),
              vertical: context.sc(10),
            ),
            decoration: BoxDecoration(
              color: message.isMine
                  ? AppColors.primary
                  : AppColors.surfaceMuted,
              borderRadius: BorderRadius.circular(context.sc(16)),
              border: message.isMine
                  ? null
                  : Border.all(color: AppColors.border),
            ),
            child: Text(
              message.text,
              style:
                  (message.isMine
                          ? AppTextStyle.font14TextPrimaryRegular
                          : AppTextStyle.font14TextPrimaryRegular)
                      .scaled(context)
                      .copyWith(
                        color: message.isMine
                            ? AppColors.textOnPrimary
                            : AppColors.textPrimary,
                      ),
            ),
          ),
        ),
        SizedBox(height: context.sc(4)),
        Text(
          message.timeLabel,
          style: AppTextStyle.font11TextSubtleRegular.scaled(context),
        ),
      ],
    );
  }
}
