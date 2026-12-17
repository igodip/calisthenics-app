import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_localizations.dart';
import '../notifications/push_notification_service.dart';
import '../utils/app_date_format.dart';
import '../utils/feedback_feeling.dart';

class TraineeFeedbackPage extends StatefulWidget {
  const TraineeFeedbackPage({super.key});

  @override
  State<TraineeFeedbackPage> createState() => _TraineeFeedbackPageState();
}

class _TraineeFeedbackPageState extends State<TraineeFeedbackPage> {
  final _feedbackController = TextEditingController();
  bool _isSubmitting = false;
  bool _isLoadingFeedbacks = false;
  String? _feedbacksError;
  List<_FeedbackEntry> _feedbacks = [];
  bool _didLoadFeedbacks = false;
  RealtimeChannel? _feedbackChannel;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didLoadFeedbacks) return;
    _didLoadFeedbacks = true;
    _loadFeedbacks();
    _subscribeToFeedback();
  }

  @override
  void dispose() {
    final channel = _feedbackChannel;
    if (channel != null) {
      Supabase.instance.client.removeChannel(channel);
    }
    _feedbackController.dispose();
    super.dispose();
  }

  void _subscribeToFeedback() {
    if (_feedbackChannel != null) return;
    final userId = Supabase.instance.client.auth.currentUser?.id;
    if (userId == null) return;
    _feedbackChannel = Supabase.instance.client
        .channel('trainee-feedback-$userId')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'trainee_feedbacks',
          callback: (_) {
            if (mounted) _loadFeedbacks(showLoading: false);
          },
        )
        .subscribe();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.traineeFeedbackSubtitle,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            _FeedbackFieldCard(
              label: l10n.traineeFeedbackQuestionLabel,
              hintText: l10n.traineeFeedbackQuestionHint,
              controller: _feedbackController,
              minLines: 4,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _isSubmitting ? null : _submitFeedback,
              icon: const Icon(Icons.send),
              label: Text(l10n.traineeFeedbackSubmit),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.traineeFeedbackAnsweredTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _isLoadingFeedbacks ? null : _loadFeedbacks,
                  icon: const Icon(Icons.refresh),
                  tooltip: l10n.refresh,
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_isLoadingFeedbacks)
              const Center(child: CircularProgressIndicator())
            else if (_feedbacksError != null)
              Text(
                _feedbacksError!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              )
            else if (_feedbacks.isEmpty)
              Text(
                l10n.traineeFeedbackAnsweredEmpty,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              )
            else
              ..._feedbacks.map(
                (feedback) => _FeedbackCard(
                  feedback: feedback,
                  onDelete: () => _deleteFeedback(feedback),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _submitFeedback() async {
    final l10n = AppLocalizations.of(context)!;
    final client = Supabase.instance.client;
    final userId = client.auth.currentUser?.id;
    if (userId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.unauthenticated)));
      return;
    }

    final feedback = _feedbackController.text.trim();
    if (feedback.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.missingFieldsError)));
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final inserted = await client
          .from('trainee_feedbacks')
          .insert({'trainee_id': userId, 'message': feedback})
          .select('id')
          .single();
      await PushNotificationService.instance.notifyEvent(
        'trainee_feedback_created',
        inserted['id']!,
      );
      if (!mounted) return;
      _feedbackController.clear();
      await _loadFeedbacks();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.traineeFeedbackSubmitted)));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.unexpectedError('$error'))));
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _loadFeedbacks({bool showLoading = true}) async {
    final l10n = AppLocalizations.of(context)!;
    final client = Supabase.instance.client;
    final userId = client.auth.currentUser?.id;
    if (userId == null) {
      setState(() {
        _feedbacksError = l10n.unauthenticated;
        _feedbacks = [];
      });
      return;
    }

    if (showLoading) {
      setState(() {
        _isLoadingFeedbacks = true;
        _feedbacksError = null;
      });
    }

    try {
      final response = await client
          .from('trainee_feedbacks')
          .select(
            'id, message, created_at, answer_message, answered_at, feeling',
          )
          .eq('trainee_id', userId)
          .order('created_at', ascending: false);
      final entries = (response as List<dynamic>)
          .map((row) {
            final data = row as Map<String, dynamic>;
            final createdAt = DateTime.tryParse(
              data['created_at'] as String? ?? '',
            );
            final answeredAt = DateTime.tryParse(
              data['answered_at'] as String? ?? '',
            );
            if (createdAt == null) {
              return null;
            }

            return _FeedbackEntry(
              id: data['id']?.toString() ?? '',
              message: (data['message'] as String? ?? '').trim(),
              createdAt: createdAt,
              answerMessage: (data['answer_message'] as String?)?.trim(),
              answeredAt: answeredAt,
              feeling: (data['feeling'] as num?)?.toInt(),
            );
          })
          .whereType<_FeedbackEntry>()
          .toList();
      if (!mounted) return;
      setState(() {
        _feedbacks = entries;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _feedbacksError = l10n.traineeFeedbackLoadFailed;
      });
    } finally {
      if (mounted && showLoading) {
        setState(() {
          _isLoadingFeedbacks = false;
        });
      }
    }
  }

  Future<void> _deleteFeedback(_FeedbackEntry feedback) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed =
        await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.traineeFeedbackDeleteTitle),
            content: Text(l10n.traineeFeedbackDeleteMessage),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.traineeFeedbackDelete),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirmed || !mounted) return;

    final client = Supabase.instance.client;
    final userId = client.auth.currentUser?.id;
    if (userId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.unauthenticated)));
      return;
    }

    final previousFeedbacks = _feedbacks;
    setState(() {
      _feedbacks = _feedbacks.where((item) => item.id != feedback.id).toList();
    });
    try {
      final deleted = await client
          .from('trainee_feedbacks')
          .delete()
          .eq('id', feedback.id)
          .eq('trainee_id', userId)
          .select('id');
      if ((deleted as List).length != 1) {
        throw StateError('The feedback was not deleted.');
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _feedbacks = previousFeedbacks);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.unexpectedError('$error'))));
    }
  }
}

class _FeedbackFieldCard extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final int minLines;

  const _FeedbackFieldCard({
    required this.label,
    required this.hintText,
    required this.controller,
    this.minLines = 3,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              minLines: minLines,
              maxLines: minLines + 2,
              textInputAction: TextInputAction.newline,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                hintText: hintText,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackEntry {
  final String id;
  final String message;
  final DateTime createdAt;
  final String? answerMessage;
  final DateTime? answeredAt;
  final int? feeling;

  const _FeedbackEntry({
    required this.id,
    required this.message,
    required this.createdAt,
    required this.answerMessage,
    required this.answeredAt,
    required this.feeling,
  });

  bool get isAnswered => answeredAt != null;
}

class _FeedbackCard extends StatelessWidget {
  final _FeedbackEntry feedback;
  final VoidCallback onDelete;

  const _FeedbackCard({required this.feedback, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final sentText = AppDateFormat.date(feedback.createdAt.toLocal());
    final answeredText = feedback.answeredAt == null
        ? null
        : AppDateFormat.dateTime(feedback.answeredAt!.toLocal());
    final feeling = localizedFeedbackFeeling(l10n, feedback.feeling);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(feedback.message, style: theme.textTheme.bodyLarge),
            if (feeling != null) ...[
              const SizedBox(height: 8),
              Chip(label: Text(l10n.trainerWorkoutFeeling(feeling))),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Chip(
                  label: Text(
                    feedback.isAnswered
                        ? l10n.traineeFeedbackAnsweredChip
                        : l10n.traineeFeedbackPendingChip,
                  ),
                  backgroundColor: feedback.isAnswered
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.secondaryContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${l10n.traineeFeedbackSentAt} $sentText',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  tooltip: l10n.traineeFeedbackDelete,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            if (answeredText != null) ...[
              const SizedBox(height: 8),
              Text(
                '${l10n.traineeFeedbackAnsweredAt} $answeredText',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            if ((feedback.answerMessage ?? '').isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                l10n.traineeFeedbackTrainerAnswer,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(feedback.answerMessage!, style: theme.textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}
