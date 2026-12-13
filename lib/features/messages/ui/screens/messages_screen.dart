import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/messages/data/messages_data.dart';
import 'package:homeservice/features/messages/data/models/conversation_model.dart';
import 'package:homeservice/features/messages/ui/screens/chat_screen.dart';
import 'package:material_ui/material_ui.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  String _query = '';

  List<ConversationModel> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return sampleConversations;
    return sampleConversations
        .where(
          (c) =>
              c.providerName.toLowerCase().contains(query) ||
              c.serviceTitle.toLowerCase().contains(query),
        )
        .toList();
  }

  void _openChat(ConversationModel conversation) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ChatScreen(conversation: conversation),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final conversations = _filtered;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          context.sc(20),
          context.sc(21),
          context.sc(20),
          context.sc(30),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Message',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.font24TextPrimaryBold.scaled(context),
            ),
            SizedBox(height: context.sc(8)),
            Text(
              'Chat with your service providers',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.font14TextSecondaryRegular.scaled(context),
            ),
            SizedBox(height: context.sc(21)),
            Container(
              height: context.sc(50),
              padding: EdgeInsets.symmetric(horizontal: context.sc(12)),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(context.sc(12)),
                border: Border.all(color: AppColors.inactive),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    size: context.sc(24),
                    color: AppColors.textPrimary,
                  ),
                  SizedBox(width: context.sc(8)),
                  Expanded(
                    child: TextField(
                      textInputAction: TextInputAction.search,
                      onChanged: (value) => setState(() => _query = value),
                      cursorColor: AppColors.primary,
                      style: AppTextStyle.font14TextPrimaryRegular.scaled(
                        context,
                      ),
                      decoration: InputDecoration(
                        isCollapsed: true,
                        border: InputBorder.none,
                        hintText: 'Search messages',
                        hintStyle: AppTextStyle.font14TextSecondaryRegular
                            .scaled(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: context.sc(24)),
            if (conversations.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: context.sc(48)),
                child: Column(
                  children: [
                    Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: context.sc(48),
                      color: AppColors.primary,
                    ),
                    SizedBox(height: context.sc(16)),
                    Text(
                      'No conversations found',
                      style: AppTextStyle.font16TextPrimarySemiBold.scaled(
                        context,
                      ),
                    ),
                  ],
                ),
              )
            else
              for (var i = 0; i < conversations.length; i++) ...[
                if (i > 0) SizedBox(height: context.sc(12)),
                _ConversationTile(
                  conversation: conversations[i],
                  onTap: () => _openChat(conversations[i]),
                ),
              ],
          ],
        ),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({required this.conversation, required this.onTap});

  final ConversationModel conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Chat with ${conversation.providerName}',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(context.sc(12)),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(context.sc(16)),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              ClipOval(
                child: Image.asset(
                  conversation.providerImagePath,
                  width: context.sc(48),
                  height: context.sc(48),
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
                      style: AppTextStyle.font14TextPrimarySemiBold.scaled(
                        context,
                      ),
                    ),
                    SizedBox(height: context.sc(4)),
                    Text(
                      conversation.lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.font14TextSecondaryRegular.scaled(
                        context,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: context.sc(8)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    conversation.timeLabel,
                    maxLines: 1,
                    style: AppTextStyle.font11TextSubtleRegular.scaled(context),
                  ),
                  if (conversation.unreadCount > 0) ...[
                    SizedBox(height: context.sc(6)),
                    Container(
                      width: context.sc(20),
                      height: context.sc(20),
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.notification,
                        shape: BoxShape.circle,
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '${conversation.unreadCount}',
                          style: AppTextStyle.font9TextOnPrimaryBold.scaled(
                            context,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
