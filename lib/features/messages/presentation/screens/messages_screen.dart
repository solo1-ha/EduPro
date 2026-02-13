import 'package:flutter/material.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/spacing.dart';
import '../../../../core/design_system/theme.dart';

/// Écran Messages type maquette : sidebar "Messages Récents" + zone chat active.
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  int _selectedIndex = 0;
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  static const _conversations = [
    _Conversation(
      name: 'Sarah Jenkins',
      subject: 'Maths',
      lastMessage: 'J\'ai revu tes devoirs de calcul...',
      time: '10:45',
      online: true,
      read: true,
    ),
    _Conversation(
      name: 'David Chen',
      subject: 'Physique',
      lastMessage: 'N\'oublie pas la préparation pour demain.',
      time: 'Hier',
      online: false,
      read: false,
    ),
    _Conversation(
      name: 'Elena Rodriguez',
      subject: 'Anglais',
      lastMessage: 'See you in class!',
      time: '12 oct.',
      online: false,
      read: false,
    ),
    _Conversation(
      name: 'Marcus Knight',
      subject: 'Chimie',
      lastMessage: 'Pièce jointe : tableau_periodique.pdf',
      time: '10 oct.',
      online: false,
      read: false,
      hasAttachment: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 800;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: narrow
          ? _buildNarrowLayout(context)
          : Row(
              children: [
                SizedBox(
                  width: 360,
                  child: _ConversationList(
                    conversations: _conversations,
                    selectedIndex: _selectedIndex,
                    onSelect: (i) => setState(() => _selectedIndex = i),
                  ),
                ),
                Expanded(
                  child: _ChatPanel(
                    conversation: _conversations[_selectedIndex],
                    messageController: _messageController,
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildNarrowLayout(BuildContext context) {
    if (_selectedIndex < 0) {
      return _ConversationList(
        conversations: _conversations,
        selectedIndex: _selectedIndex,
        onSelect: (i) => setState(() => _selectedIndex = i),
        onBack: null,
      );
    }
    return _ChatPanel(
      conversation: _conversations[_selectedIndex],
      messageController: _messageController,
      onBack: () => setState(() => _selectedIndex = -1),
    );
  }
}

class _Conversation {
  const _Conversation({
    required this.name,
    required this.subject,
    required this.lastMessage,
    required this.time,
    required this.online,
    required this.read,
    this.hasAttachment = false,
  });
  final String name;
  final String subject;
  final String lastMessage;
  final String time;
  final bool online;
  final bool read;
  final bool hasAttachment;
}

class _ConversationList extends StatelessWidget {
  const _ConversationList({
    required this.conversations,
    required this.selectedIndex,
    required this.onSelect,
    this.onBack,
  });

  final List<_Conversation> conversations;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          right: BorderSide(color: AppColors.border),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              children: [
                if (onBack != null)
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded),
                    onPressed: onBack,
                  ),
                Text(
                  'EduPro',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.settings_rounded),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MESSAGES RÉCENTS',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                        letterSpacing: 0.5,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Rechercher profs ou élèves...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 22),
                    filled: true,
                    fillColor: AppColors.backgroundInput,
                    border: OutlineInputBorder(
                      borderRadius: AppTheme.borderRadiusMd,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: ListView.builder(
              itemCount: conversations.length,
              itemBuilder: (context, index) {
                final c = conversations[index];
                final selected = selectedIndex == index;
                return Material(
                  color: selected
                      ? AppColors.backgroundLightBlue.withValues(alpha: 0.5)
                      : Colors.transparent,
                  child: InkWell(
                    onTap: () => onSelect(index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      decoration: BoxDecoration(
                        border: selected
                            ? const Border(
                                left: BorderSide(
                                    color: AppColors.primary, width: 3),
                              )
                            : null,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: AppColors.backgroundBadge,
                                child: Text(
                                  c.name.isNotEmpty
                                      ? c.name[0].toUpperCase()
                                      : '?',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if (c.online)
                                Positioned(
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    width: 12,
                                    height: 12,
                                    decoration: const BoxDecoration(
                                      color: AppColors.success,
                                      shape: BoxShape.circle,
                                      border: Border.fromBorderSide(
                                        BorderSide(
                                            color: AppColors.surface,
                                            width: 2),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${c.name} (${c.subject})',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        c.lastMessage,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            Theme.of(context).textTheme.bodySmall,
                                      ),
                                    ),
                                    if (c.read)
                                      Icon(Icons.done_all_rounded,
                                          size: 16, color: AppColors.primary),
                                  ],
                                ),
                                if (c.hasAttachment)
                                  Text(
                                    c.lastMessage,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: AppColors.primary,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                          ),
                          Text(
                            c.time,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatPanel extends StatelessWidget {
  const _ChatPanel({
    required this.conversation,
    required this.messageController,
    this.onBack,
  });

  final _Conversation conversation;
  final TextEditingController messageController;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg, vertical: AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border(bottom: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: [
              if (onBack != null)
                IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: onBack,
                ),
              Stack(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.backgroundBadge,
                    child: Text(
                      conversation.name.isNotEmpty
                          ? conversation.name[0].toUpperCase()
                          : '?',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (conversation.online)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                          border: Border.fromBorderSide(
                              BorderSide(color: AppColors.surface, width: 2)),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conversation.name,
                      style:
                          Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                    ),
                    Text(
                      'En ligne',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.success,
                          ),
                    ),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.calendar_today_rounded, size: 18),
                label: const Text('Planifier un cours'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_vert_rounded),
                onPressed: () {},
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md, vertical: AppSpacing.xs),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundLightBlue.withValues(alpha: 0.5),
                    borderRadius: AppTheme.borderRadiusMd,
                  ),
                  child: Text(
                    'AUJOURD\'HUI',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              _MessageBubble(
                text:
                    'Bonjour ! J\'ai fini de revoir ton dernier devoir. On se retrouve à 16h pour la séance ?',
                isFromMe: false,
                time: '10:32',
                avatar: conversation.name[0],
              ),
              const SizedBox(height: AppSpacing.md),
              _MessageBubble(
                text:
                    'Ça me semble parfait. J\'ai un peu galéré sur les dérivées.',
                isFromMe: true,
                time: '10:40',
                read: true,
              ),
              const SizedBox(height: AppSpacing.md),
              _MessageBubble(
                text:
                    'Oui, 16h ça marche ! Voici la fiche d\'exercices pour préparer la séance.',
                isFromMe: false,
                time: '10:45',
                avatar: conversation.name[0],
                attachment: const _AttachmentPreview(
                  name: 'Fiche_Maths_04.pdf',
                  size: '1.2 Mo',
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file_rounded),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.emoji_emotions_outlined),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: InputDecoration(
                        hintText: 'Écrivez votre message ici...',
                        filled: true,
                        fillColor: AppColors.backgroundInput,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusXl),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Material(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(24),
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(24),
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child: Icon(
                          Icons.send_rounded,
                          color: AppColors.textOnPrimary,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(Icons.shield_rounded,
                      size: 14, color: AppColors.textHint),
                  const SizedBox(width: 4),
                  Text(
                    'Les conversations sont surveillées pour la sécurité et la qualité éducative.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textHint,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.text,
    required this.isFromMe,
    required this.time,
    this.avatar,
    this.read = false,
    this.attachment,
  });

  final String text;
  final bool isFromMe;
  final String time;
  final String? avatar;
  final bool read;
  final Widget? attachment;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          isFromMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!isFromMe && avatar != null)
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.backgroundBadge,
            child: Text(
              avatar!,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        if (!isFromMe && avatar != null) const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Column(
            crossAxisAlignment:
                isFromMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: isFromMe
                      ? AppColors.primary
                      : AppColors.backgroundInput,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: Radius.circular(isFromMe ? 16 : 4),
                    bottomRight: Radius.circular(isFromMe ? 4 : 16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: isFromMe
                                ? AppColors.textOnPrimary
                                : AppColors.textPrimary,
                          ),
                    ),
                    if (attachment != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      attachment!,
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    time,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isFromMe
                              ? AppColors.textOnPrimary.withValues(alpha: 0.8)
                              : AppColors.textHint,
                        ),
                  ),
                  if (isFromMe && read) ...[
                    const SizedBox(width: 4),
                    Icon(Icons.done_all_rounded,
                        size: 14,
                        color: AppColors.textOnPrimary.withValues(alpha: 0.8)),
                  ],
                ],
              ),
            ],
          ),
        ),
        if (isFromMe) const SizedBox(width: AppSpacing.sm),
      ],
    );
  }
}

class _AttachmentPreview extends StatelessWidget {
  const _AttachmentPreview({required this.name, required this.size});

  final String name;
  final String size;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusSm,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(Icons.description_rounded,
              color: AppColors.primary, size: 28),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                ),
                Text(
                  size,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.download_rounded),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
