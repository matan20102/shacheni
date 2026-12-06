part of 'building_app.dart';

// Board tab: the timeline, post cards, composing, conversations and reports.
extension _BoardTab on _BuildingExperienceState {
  Widget _board() {
    final posts = vm.posts;
    final pinned = posts.where((p) => p.pinned).toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Eyebrow(context.l10n.boardEyebrow),
                    const SizedBox(height: Space.xs),
                    Text(
                      context.l10n.tabBoard,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
              IconButton(
                key: const Key('board-search'),
                onPressed: vm.active == null ? null : _search,
                tooltip: context.l10n.boardSearchTooltip,
                icon: const Icon(Icons.search_rounded),
              ),
              const SizedBox(width: Space.xs),
              IconButton.filled(
                key: const Key('board-new-post'),
                onPressed: vm.active == null ? null : _compose,
                tooltip: context.l10n.boardNewPost,
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
        ),
        if (pinned.isNotEmpty) _pinnedBanner(pinned),
        Expanded(
          child: vm.active == null
              ? ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    _notResident(
                      Icons.forum_outlined,
                      context.l10n.boardNotResidentWhat,
                    ),
                  ],
                )
              : posts.isEmpty
              ? ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    _empty(
                      context.l10n.boardEmptyTitle,
                      context.l10n.boardEmptyText,
                      _compose,
                    ),
                  ],
                )
              : BoardTimeline(
                  key: timelineKey,
                  buildingId: vm.active!.id,
                  posts: posts.reversed.toList(),
                  readStore: vm.readStore,
                  itemBuilder: _postCard,
                  header: vm.mayHaveOlder ? _olderPostsButton() : null,
                ),
        ),
      ],
    );
  }

  Widget _olderPostsButton() => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Column(
      children: [
        TextButton.icon(
          key: const Key('board-older-posts'),
          onPressed: vm.loadingOlder ? null : vm.loadOlder,
          icon: vm.loadingOlder
              ? const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.history_rounded, size: 18),
          label: Text(context.l10n.boardLoadOlder),
        ),
        if (vm.olderError != null)
          Text(
            context.l10n.boardLoadOlderFailed,
            style: TextStyle(fontSize: 12, color: context.glass.muted),
          ),
      ],
    ),
  );

  Widget _pinnedBanner(List<BoardPost> pinned) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
    child: InkWell(
      onTap: () => _conversation(pinned.first.id),
      borderRadius: BorderRadius.circular(12),
      child: GlassPanel(
        radius: 12,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Row(
          children: [
            Icon(
              Icons.push_pin_outlined,
              size: 15,
              color: context.glass.accent,
            ),
            const SizedBox(width: Space.s),
            Text(
              context.l10n.boardPinnedCount(pinned.length),
              style: TextStyle(fontSize: 11, color: context.glass.accent),
            ),
            const SizedBox(width: Space.s),
            Expanded(
              child: Text(
                pinned.first.text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _postCard(BoardPost post) => Align(
    key: Key('board-post-${post.id}'),
    alignment: post.mine ? Alignment.centerRight : Alignment.centerLeft,
    child: FractionallySizedBox(
      widthFactor: .96,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: GlassPanel(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          tone: post.mine ? GlassTone.mine : GlassTone.strong,
          faded: post.closed,
          radius: 18,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: post.mine
                        ? context.glass.accent
                        : context.glass.chip,
                    foregroundColor: post.mine
                        ? context.glass.onAccent
                        : context.glass.ink,
                    child: Text(
                      post.author.isEmpty
                          ? context.l10n.boardAuthorInitialFallback
                          : post.author.characters.first,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: Space.s),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          [
                            context.l10n.shellApartment(
                              post.apartment.split(' · כניסה ').first,
                            ),
                            post.kind == PostKind.request
                                ? context.l10n.boardKindRequest
                                : context.l10n.boardKindNotice,
                            _relative(post.createdAt),
                          ].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            color: context.glass.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (post.pinned)
                    Icon(
                      Icons.push_pin_outlined,
                      size: 14,
                      color: context.glass.accent,
                    ),
                  if (post.closed)
                    Padding(
                      padding: EdgeInsets.only(right: 5),
                      child: Icon(
                        Icons.check_circle_outline,
                        size: 15,
                        color: context.glass.accent,
                      ),
                    ),
                  _postOptions(post),
                ],
              ),
              // Read as text by screen readers; the replies button below
              // opens the same conversation with a full-size tap target.
              Semantics(
                label: post.text,
                excludeSemantics: true,
                child: InkWell(
                  onTap: () => _conversation(post.id),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Text(
                      post.text,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14, height: 1.4),
                    ),
                  ),
                ),
              ),
              // Below the text: the photos take the card's full width.
              PostPhotos(paths: post.images, load: vm.repository.postImage),
              if (post.closed)
                Text(
                  post.kind == PostKind.request
                      ? context.l10n.boardClosedSolved
                      : context.l10n.boardClosedNotRelevant,
                  style: TextStyle(fontSize: 10, color: context.glass.muted),
                ),
              Wrap(
                spacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final reaction in post.reactions.entries)
                    ActionChip(
                      padding: EdgeInsets.zero,
                      tooltip: post.myReactions.contains(reaction.key)
                          ? context.l10n.boardReactionRemove(reaction.key)
                          : context.l10n.boardReactionAdd(reaction.key),
                      backgroundColor: post.myReactions.contains(reaction.key)
                          ? context.glass.accent.withValues(alpha: .28)
                          : context.glass.chip,
                      side: BorderSide.none,
                      label: Text(
                        '${reaction.key} ${reaction.value}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      onPressed: vm.busy
                          ? null
                          : () => _perform(
                              () => vm.repository.react(post.id, reaction.key),
                            ),
                    ),
                  PopupMenuButton<String>(
                    tooltip: context.l10n.boardReactionPick,
                    icon: Icon(
                      Icons.add_reaction_outlined,
                      size: 18,
                      color: context.glass.muted,
                    ),
                    constraints: const BoxConstraints(minWidth: 80),
                    padding: EdgeInsets.zero,
                    onSelected: (emoji) =>
                        _perform(() => vm.repository.react(post.id, emoji)),
                    itemBuilder: (_) => [
                      for (final emoji in ['💚', '🙌', '😊'])
                        PopupMenuItem(value: emoji, child: Text(emoji)),
                    ],
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(48, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                    ),
                    onPressed: () => _conversation(post.id),
                    icon: const Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: 14,
                    ),
                    label: Text(
                      _replyCount(post.replies.length),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );

  Widget _postOptions(BoardPost post) => PopupMenuButton<String>(
    tooltip: context.l10n.boardPostOptions,
    iconSize: 18,
    padding: EdgeInsets.zero,
    onSelected: (value) => _postAction(value, post),
    itemBuilder: (_) => [
      if (post.mine) ...[
        PopupMenuItem(value: 'edit', child: Text(context.l10n.boardEditPost)),
        PopupMenuItem(
          value: 'close',
          child: Text(
            post.closed
                ? context.l10n.boardReopen
                : post.kind == PostKind.request
                ? context.l10n.boardMarkSolved
                : context.l10n.boardMarkNotRelevant,
          ),
        ),
      ],
      if (vm.active?.isAdmin ?? false)
        PopupMenuItem(
          value: 'pin',
          child: Text(
            post.pinned ? context.l10n.boardUnpin : context.l10n.boardPin,
          ),
        ),
      if (post.mine || (vm.active?.isAdmin ?? false))
        PopupMenuItem(
          value: 'delete',
          child: Text(context.l10n.boardDeletePost),
        ),
      if (!post.mine)
        PopupMenuItem(
          value: 'report',
          child: Text(context.l10n.boardReportAndHide),
        ),
    ],
  );

  void _compose({BoardPost? post}) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final home = vm.active;
    if (home == null) {
      _chooseBuilding();
      return;
    }
    _sheet(
      (ctx) => _PostForm(
        post: post,
        onSave: (text, kind, images) async {
          await vm.run(
            () => post != null
                ? vm.repository.edit(post.id, text)
                : images.isEmpty
                ? vm.repository.publish(home, text, kind)
                : vm.repository.publishWithImages(home, text, kind, images),
          );
          if (!ctx.mounted || !mounted) return;
          Navigator.pop(ctx);
          if (post == null) timelineKey.currentState?.showLatest();
        },
      ),
    );
  }

  void _conversation(String id) =>
      _sheet((ctx) => _Conversation(vm: vm, postId: id));

  Future<void> _postAction(String action, BoardPost post) async {
    switch (action) {
      case 'edit':
        _compose(post: post);
      case 'close':
        await _perform(() => vm.repository.close(post.id));
      case 'pin':
        await _perform(() => vm.repository.pin(post.id, vm.active!));
      case 'delete':
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(context.l10n.boardDeleteConfirmTitle),
            content: Text(context.l10n.boardDeleteConfirmText),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(context.l10n.boardDeleteKeep),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(context.l10n.boardDeleteConfirm),
              ),
            ],
          ),
        );
        if (confirmed == true) {
          await _perform(() => vm.repository.remove(post.id, vm.active!));
        }
      case 'report':
        await _report(post.id);
    }
  }

  void _search() {
    final home = vm.active;
    if (home == null) return;
    _sheet(
      (ctx) => BoardSearch(repository: vm.repository, buildingId: home.id),
    );
  }

  /// Reports a post or reply to the building managers and hides it here.
  Future<void> _report(String postId, {String? replyId}) async {
    var reason = '';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.boardReportTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.boardReportExplain),
            const SizedBox(height: Space.m),
            TextField(
              key: const Key('report-reason'),
              maxLength: 300,
              maxLines: 2,
              onChanged: (value) => reason = value,
              decoration: InputDecoration(
                labelText: context.l10n.boardReportReasonLabel,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.l10n.commonCancel),
          ),
          FilledButton(
            key: const Key('report-confirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.l10n.boardReportAndHide),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final sent = await _perform(
      () => vm.repository.report(postId, replyId: replyId, reason: reason),
    );
    if (sent && mounted) _message(context.l10n.boardReportSent);
  }
}

class _PostForm extends StatefulWidget {
  const _PostForm({this.post, required this.onSave});
  final BoardPost? post;
  final Future<void> Function(String, PostKind, List<PostImage>) onSave;
  @override
  State<_PostForm> createState() => _PostFormState();
}

class _PostFormState extends State<_PostForm> with _AsyncForm<_PostForm> {
  late final text = TextEditingController(text: widget.post?.text ?? '');
  late PostKind kind = widget.post?.kind ?? PostKind.notice;
  List<PostImage> images = const [];
  final form = GlobalKey<FormState>();
  @override
  void dispose() {
    text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
    child: Form(
      key: form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Eyebrow(context.l10n.boardFormEyebrow),
          const SizedBox(height: Space.s),
          Text(
            widget.post == null
                ? context.l10n.boardFormTitleNew
                : context.l10n.boardFormTitleEdit,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: Space.xxl),
          if (widget.post == null)
            SegmentedButton<PostKind>(
              segments: [
                ButtonSegment(
                  value: PostKind.notice,
                  label: Text(context.l10n.boardKindNotice),
                  icon: const Icon(Icons.campaign_outlined),
                ),
                ButtonSegment(
                  value: PostKind.request,
                  label: Text(context.l10n.boardKindRequest),
                  icon: const Icon(Icons.waving_hand_outlined),
                ),
              ],
              selected: {kind},
              onSelectionChanged: (v) => setState(() => kind = v.first),
            ),
          const SizedBox(height: Space.xl),
          TextFormField(
            key: const Key('board-post-text'),
            controller: text,
            minLines: 4,
            maxLines: 8,
            maxLength: 2000,
            decoration: InputDecoration(
              hintText: kind == PostKind.request
                  ? context.l10n.boardFormHintRequest
                  : context.l10n.boardFormHintNotice,
            ),
            validator: (v) => (v?.trim().isEmpty ?? true)
                ? context.l10n.boardFormEmpty
                : null,
          ),
          if (widget.post == null) ...[
            const SizedBox(height: Space.s),
            PostImagePicker(
              images: images,
              enabled: !submitting,
              onChanged: (next) => setState(() => images = next),
            ),
          ],
          const SizedBox(height: Space.xl),
          if (submitError != null)
            Text(submitError!, style: TextStyle(color: context.glass.error)),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              key: const Key('board-post-submit'),
              onPressed: submitting
                  ? null
                  : () {
                      if (form.currentState!.validate()) {
                        submit(
                          () => widget.onSave(text.text.trim(), kind, images),
                        );
                      }
                    },
              child: Text(
                widget.post == null
                    ? context.l10n.boardPublish
                    : context.l10n.boardSaveChange,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _Conversation extends StatefulWidget {
  const _Conversation({required this.vm, required this.postId});
  final BuildingViewModel vm;
  final String postId;
  @override
  State<_Conversation> createState() => _ConversationState();
}

class _ConversationState extends State<_Conversation>
    with _AsyncForm<_Conversation> {
  final reply = TextEditingController();
  @override
  void dispose() {
    reply.dispose();
    super.dispose();
  }

  Widget _replyMenu(BoardReply r, BoardPost post) {
    final admin = widget.vm.active?.isAdmin ?? false;
    return PopupMenuButton<String>(
      key: ValueKey('reply-menu-${r.id}'),
      tooltip: context.l10n.boardReplyOptions,
      iconSize: 18,
      padding: EdgeInsets.zero,
      enabled: !submitting,
      onSelected: (value) => _replyAction(value, r, post),
      itemBuilder: (_) => [
        if (r.mine)
          PopupMenuItem(
            value: 'edit',
            child: Text(context.l10n.boardEditReply),
          ),
        if (r.mine || admin)
          PopupMenuItem(
            value: 'delete',
            child: Text(context.l10n.boardDeleteReply),
          ),
        if (!r.mine)
          PopupMenuItem(
            value: 'report',
            child: Text(context.l10n.boardReportAndHide),
          ),
      ],
    );
  }

  Future<void> _replyAction(String action, BoardReply r, BoardPost post) async {
    final repository = widget.vm.repository;
    switch (action) {
      case 'edit':
        var text = r.text;
        final saved = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(context.l10n.boardEditReply),
            content: TextFormField(
              key: const Key('reply-edit-text'),
              initialValue: r.text,
              autofocus: true,
              minLines: 1,
              maxLines: 4,
              maxLength: 1000,
              onChanged: (value) => text = value,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(context.l10n.commonCancel),
              ),
              FilledButton(
                key: const Key('reply-edit-save'),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(context.l10n.boardSave),
              ),
            ],
          ),
        );
        if (saved != true || !mounted || text.trim().isEmpty) return;
        await submit(
          () => widget.vm.run(() => repository.editReply(r.id, text)),
        );
      case 'delete':
        await submit(() => widget.vm.run(() => repository.removeReply(r.id)));
      case 'report':
        await submit(
          () => widget.vm.run(() => repository.report(post.id, replyId: r.id)),
        );
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.vm,
    builder: (context, _) {
      final post = widget.vm.posts
          .where((p) => p.id == widget.postId)
          .firstOrNull;
      if (post == null) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Text(context.l10n.boardPostUnavailable),
        );
      }
      return LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxHeight < 260;
          return SizedBox(
            height: MediaQuery.sizeOf(context).height * .72,
            child: Padding(
              padding: EdgeInsets.fromLTRB(24, 0, 24, compact ? 8 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!compact) ...[
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            context.l10n.boardConversationTitle,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        IconButton(
                          tooltip: context.l10n.boardCloseConversation,
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.s),
                  ],
                  Expanded(
                    child: ListView(
                      children: [
                        GlassPanel(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post.author,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: Space.s),
                              Text(post.text),
                              PostPhotos(
                                paths: post.images,
                                load: widget.vm.repository.postImage,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: Space.xl),
                        if (post.replies.isEmpty)
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text(
                              context.l10n.boardNoReplies,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        for (final r in post.replies)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: GlassPanel(
                              padding: const EdgeInsets.all(16),
                              tone: r.mine ? GlassTone.mine : GlassTone.strong,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          r.mine
                                              ? context.l10n.commonMe
                                              : r.author,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: context.glass.accent,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      if (r.edited)
                                        Text(
                                          context.l10n.boardEdited,
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: context.glass.muted,
                                          ),
                                        ),
                                      if (r.id.isNotEmpty) _replyMenu(r, post),
                                    ],
                                  ),
                                  const SizedBox(height: Space.xs),
                                  Text(r.text),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: compact ? 8 : 12),
                  if (submitError != null)
                    Text(
                      submitError!,
                      maxLines: compact ? 1 : null,
                      overflow: compact ? TextOverflow.ellipsis : null,
                      style: TextStyle(color: context.glass.error),
                    ),
                  if (post.closed)
                    Text(
                      context.l10n.boardClosedForReplies,
                      style: TextStyle(color: context.glass.muted),
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: reply,
                            minLines: 1,
                            maxLines: compact ? 1 : 3,
                            maxLength: 1000,
                            decoration: InputDecoration(
                              hintText: context.l10n.boardReplyHint,
                              counterText: '',
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                        const SizedBox(width: Space.s),
                        IconButton.filled(
                          tooltip: context.l10n.boardSendReply,
                          onPressed: submitting || reply.text.trim().isEmpty
                              ? null
                              : () => submit(() async {
                                  await widget.vm.run(
                                    () => widget.vm.repository.reply(
                                      post.id,
                                      reply.text,
                                    ),
                                  );
                                  if (!mounted) return;
                                  reply.clear();
                                  setState(() {});
                                }),
                          icon: const Icon(Icons.arrow_upward_rounded),
                        ),
                        if (compact)
                          IconButton(
                            tooltip: context.l10n.boardCloseConversation,
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded),
                          ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
