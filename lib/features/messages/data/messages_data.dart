import 'package:homeservice/features/messages/data/models/conversation_model.dart';

const List<ConversationModel> sampleConversations = [
  ConversationModel(
    id: 'conversation-mark',
    providerName: 'Mark Willions',
    providerImagePath: 'assets/images/home/avatar_mark.png',
    serviceTitle: 'Complete Kitchen Cleaning',
    timeLabel: '10:30 AM',
    unreadCount: 2,
    messages: [
      ChatMessageModel(
        id: 'mark-1',
        text: 'Hello, I can help with your kitchen cleaning.',
        timeLabel: '10:20 AM',
        isMine: false,
      ),
      ChatMessageModel(
        id: 'mark-2',
        text: 'Great, tomorrow at 10:00 AM works for me.',
        timeLabel: '10:22 AM',
        isMine: true,
      ),
      ChatMessageModel(
        id: 'mark-3',
        text: 'Perfect, I will bring all the cleaning tools.',
        timeLabel: '10:30 AM',
        isMine: false,
      ),
    ],
  ),
  ConversationModel(
    id: 'conversation-jane',
    providerName: 'Jane Cooper',
    providerImagePath: 'assets/images/home/avatar_jane.png',
    serviceTitle: 'Window Cleaning',
    timeLabel: 'Yesterday',
    unreadCount: 0,
    messages: [
      ChatMessageModel(
        id: 'jane-1',
        text: 'Hi, your window cleaning is confirmed.',
        timeLabel: 'Yesterday',
        isMine: false,
      ),
      ChatMessageModel(
        id: 'jane-2',
        text: 'Thank you, see you soon.',
        timeLabel: 'Yesterday',
        isMine: true,
      ),
    ],
  ),
  ConversationModel(
    id: 'conversation-ronald',
    providerName: 'Ronald Mark',
    providerImagePath: 'assets/images/home/avatar_ronald.png',
    serviceTitle: 'Living Room Cleaning',
    timeLabel: 'Mon',
    unreadCount: 1,
    messages: [
      ChatMessageModel(
        id: 'ronald-1',
        text: 'The living room cleaning is completed.',
        timeLabel: 'Mon',
        isMine: false,
      ),
    ],
  ),
  ConversationModel(
    id: 'conversation-james',
    providerName: 'James Wilson',
    providerImagePath: 'assets/images/home/avatar_james.png',
    serviceTitle: 'AC Service',
    timeLabel: 'Sun',
    unreadCount: 0,
    messages: [
      ChatMessageModel(
        id: 'james-1',
        text: 'Your AC service booking is done.',
        timeLabel: 'Sun',
        isMine: false,
      ),
    ],
  ),
];
