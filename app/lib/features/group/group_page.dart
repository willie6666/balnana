import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/errors.dart';
import '../../core/l10n.dart';
import '../../core/server.dart';
import '../../core/session.dart';
import '../../core/settings.dart';
import '../../data/api.dart';
import '../../data/home_group.dart';
import '../../data/known_groups.dart';
import '../../data/live.dart';
import '../../data/models.dart';
import '../../data/providers.dart';
import '../../ui/layout.dart';
import '../../ui/theme.dart';
import '../../ui/tokens.dart';
import '../../ui/widgets/empty_state.dart';
import '../../ui/widgets/member_avatar.dart';
import '../account/sign_in_page.dart';
import '../groups/group_switcher.dart';
import '../shell/shell.dart';
import 'balances.dart';
import 'expenses_tab.dart';
import 'group_password.dart';
import 'identity_sheet.dart';
import 'share_sheet.dart';
import 'spending_tab.dart';

/// Who this app acts as in [token]'s group: the signed-in account's member,
/// or else the member this device picked. Null when neither is known.
String? myMemberId(WidgetRef ref, String token) {
  final fromAccount = ref.watchCurrent(groupProvider(token)).value?.myMemberId;
  if (fromAccount != null || ref.watch(signedInProvider)) return fromAccount;
  return ref.watch(
    knownGroupsProvider.select((list) {
      for (final g in list) {
        if (g.token == token) return g.memberId;
      }
      return null;
    }),
  );
}

/// [myMemberId] for one-off reads outside build.
String? myMemberIdRead(WidgetRef ref, String token) {
  final fromAccount =
      ref.read(groupProvider(token)).current(ref.read(identityProvider)).value?.myMemberId;
  if (fromAccount != null || ref.read(signedInProvider)) return fromAccount;
  return ref.read(knownGroupsProvider.notifier).byToken(token)?.memberId;
}

/// The link that opens [token]'s group, for sharing.
String groupLink(WidgetRef ref, String token) {
  final base = ref.read(serverPublicUrlProvider) ?? ref.read(serverUrlProvider) ?? '';
  return '$base/g/$token';
}

Future<void> copyGroupLink(BuildContext context, WidgetRef ref, String token) async {
  final message = context.l10n.groupLinkCopied;
  await Clipboard.setData(ClipboardData(text: groupLink(ref, token)));
  if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

/// The message that invites people into [group]: a line saying what it is,
/// then its link on a line of its own, so chat apps still preview the link.
String groupShareText(AppLocalizations l10n, Group group, String link) =>
    [l10n.groupShareMessage(group.name), '', link].join('\n');

/// Hands [group]'s invitation to the system share sheet. The web has no sheet
/// that works everywhere, so there the link alone is copied instead.
Future<void> shareGroupLink(BuildContext context, WidgetRef ref, Group group) async {
  if (kIsWeb) return copyGroupLink(context, ref, group.token);
  final text = groupShareText(context.l10n, group, groupLink(ref, group.token));
  await SharePlus.instance.share(ShareParams(text: text, subject: group.name));
}

/// Wraps [child] in a theme seeded from the group's color.
class GroupTheme extends ConsumerWidget {
  const GroupTheme({super.key, required this.group, required this.child});

  final Group group;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The wallpaper's colors, when chosen, color every page alike.
    if (WallpaperColors.of(context)) return child;
    final brightness = Theme.of(context).brightness;
    final pureBlack = ref.watch(settingsProvider.select((s) => s.pureBlack));
    final scheme = seedScheme(paletteColor(group.color, group.token), brightness);
    return Theme(
      data: buildTheme(scheme, pureBlack: pureBlack),
      child: child,
    );
  }
}

class GroupPage extends ConsumerStatefulWidget {
  const GroupPage({super.key, required this.token});

  final String token;

  @override
  ConsumerState<GroupPage> createState() => _GroupPageState();
}

class _GroupPageState extends ConsumerState<GroupPage> with WidgetsBindingObserver {
  bool _askedIdentity = false;
  bool _removing = false;

  /// Whether Add expense floats over the list. It steps aside while the list
  /// scrolls down, so it covers no amount for long, and comes back when the
  /// list scrolls up or reaches its end, where there is room for it.
  bool _fabShown = true;

  /// Whether the keyboard is up, when Add expense steps aside too: lifted
  /// above the keyboard, it would cover the search field and the filters.
  /// Read from the view, as the shell's Scaffold takes the keyboard out of
  /// this page's MediaQuery and makes the page shorter instead.
  bool _keyboardUp = false;

  /// Whether the keyboard leaves too little height for the bar on top and
  /// the pinned tabs, as on a phone on its side: both step aside then, so
  /// the search field the keyboard is for can still be seen.
  bool _cramped = false;

  /// The height above the keyboard, past which the bar and the tabs stay.
  static const _crampedBelow = 240.0;
  late final AppLifecycleListener _lifecycle;

  /// The server the group is on. Once another is chosen this page is left
  /// over from before, and the group's token is for this server alone.
  late final String? _server;

  bool get _here => mounted && ref.read(serverUrlProvider) == _server;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _server = openGroup(ref, widget.token);
    ref.listenManual(groupProvider(widget.token), (_, next) {
      if (next.error case ApiException(code: 'not_found') when _here && !next.isLoading) {
        if (!_removing && _server != null) {
          _removing = true;
          _stopLive();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!_here) return;
            final container = ProviderScope.containerOf(context, listen: false);
            removeDeletedGroup(container, _server, widget.token);
            final path = GoRouter.of(context).routeInformationProvider.value.uri.path;
            if (path == '/g/${widget.token}' || path.startsWith('/g/${widget.token}/')) context.go('/groups');
          });
        }
        return;
      }
      final group = next.current(ref.read(identityProvider)).value;
      if (group != null && _here && !ref.read(removedGroupsProvider(_server!)).contains(widget.token)) {
        _opened(group);
        _goLive();
        // Home opens this group next time.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_here && !ref.read(removedGroupsProvider(_server)).contains(widget.token)) {
            ref.read(currentGroupProvider.notifier).set(widget.token);
          }
        });
      }
    }, fireImmediately: true);
    _warnRefresh(groupProvider(widget.token));
    _warnRefresh(balancesProvider(widget.token));
    // A list for another filter says so in its place.
    _warnRefresh(
      expensesProvider(widget.token),
      only: (list) => list.filter == ref.read(expenseFilterProvider(widget.token)),
    );
    // A new session reloads everything already; follow the group as that account.
    ref.listenManual(apiProvider, (_, _) {
      _stopLive();
      _goLive();
    });
    // Phones and browsers keep hidden apps' connections only so long; catch up
    // when the app is shown again instead.
    _lifecycle = AppLifecycleListener(onHide: _stopLive, onShow: _goLive);
  }

  /// Hides Add expense while the person scrolls down, and shows it again
  /// when they scroll up, the list stops at its end, or they switch tabs.
  /// Switching tabs also closes the keyboard: the field it was for, such as
  /// the expenses' search, is no longer on screen.
  bool _scrolled(ScrollNotification n) {
    if (n is ScrollStartNotification && n.metrics is PageMetrics) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    final bool shown;
    if (n.metrics.axis != Axis.vertical) {
      shown = true;
    } else if (n is UserScrollNotification && n.direction != ScrollDirection.idle) {
      shown = n.direction == ScrollDirection.forward;
    } else if (n is ScrollEndNotification && n.depth > 0 && n.metrics.extentAfter == 0) {
      // The end of a tab's own list: the header above ends long before.
      shown = true;
    } else {
      return false;
    }
    if (shown != _fabShown) setState(() => _fabShown = shown);
    return false;
  }

  @override
  void didChangeMetrics() {
    if (!mounted) return;
    final view = View.of(context);
    final up = view.viewInsets.bottom > 0;
    final room = (view.physicalSize.height - view.padding.top - view.viewInsets.bottom) / view.devicePixelRatio;
    final cramped = up && room < _crampedBelow;
    if (up != _keyboardUp || cramped != _cramped) {
      setState(() {
        _keyboardUp = up;
        _cramped = cramped;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _lifecycle.dispose();
    _stopLive();
    _reload?.cancel();
    super.dispose();
  }

  /// Tells when a reload of [provider] failed and what it had stays shown. The
  /// offline bar tells of a lost connection.
  void _warnRefresh<T>(ProviderListenable<AsyncValue<T>> provider, {bool Function(T value)? only}) {
    ref.listenManual(provider, (_, next) {
      final shown = next.current(ref.read(identityProvider));
      final error = shown.error;
      if (!_here || next.isLoading || !shown.hasValue || error == null) return;
      if (error is ApiException && error.code == ApiException.network) return;
      if (only?.call(shown.requireValue) == false) return;
      final l10n = context.l10n;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.refreshFailed),
            action: SnackBarAction(label: l10n.commonRetry, onPressed: () => refreshGroup(ref, widget.token)),
          ),
        );
    });
  }

  StreamSubscription<LiveEvent>? _live;
  Timer? _reload;
  var _changed = false;

  /// Follows changes others make to the group while it is open and shown.
  void _goLive() {
    final dio = ref.read(apiProvider);
    if (_live != null || dio == null || !_here || ref.read(groupProvider(widget.token)).value == null) return;
    _live = ref.read(groupEventsProvider)(dio, widget.token).listen(_onLive, onDone: () => _live = null);
  }

  void _stopLive() {
    _live?.cancel();
    _live = null;
  }

  void _onLive(LiveEvent event) {
    // Every connection catches up, since what is shown may be cached from an
    // earlier visit or have changed between loading it and connecting. Gone
    // reloads too, to show why the group is no longer there. Changes often
    // come in a burst, such as an expense and its undo. Connecting says only
    // that something may have changed, so what was saved shows meanwhile; a
    // change says it is out of date, so the server is asked first.
    if (event != LiveEvent.connected) _changed = true;
    _reload?.cancel();
    _reload = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      if (_changed) {
        refreshGroup(ref, widget.token);
      } else {
        recheckGroup(ref, widget.token);
      }
      _changed = false;
    });
  }

  /// Remembers a group opened from a link and asks who this device is. A
  /// signed-in account has its groups on the server instead.
  Future<void> _opened(Group group) async {
    // The server names the member only for a signed-in account; otherwise wait
    // for the account to load before deciding.
    if (group.myMemberId != null) return;
    final account = await ref.read(accountProvider.future).catchError((_) => null);
    if (!_here || account != null || ref.read(removedGroupsProvider(_server!)).contains(group.token)) return;
    final known = ref.read(knownGroupsProvider.notifier);
    if (known.byToken(group.token) == null) {
      known.add(group.token);
      ref.invalidate(summariesProvider);
    }
    final me = group.member(known.byToken(group.token)?.memberId);
    if ((me == null || me.left) && !_askedIdentity) {
      _askedIdentity = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) showIdentitySheet(context, group);
      });
    }
  }

  bool _sentToJoin = false;

  /// A page for the group while it cannot be shown, from which to switch to another.
  Widget _blank(Widget body) => Scaffold(
    appBar: AppBar(automaticallyImplyLeading: false, title: const GroupSwitcher()),
    body: Center(
      child: Padding(padding: const EdgeInsets.all(BSpace.s16), child: body),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final async = ref.watchCurrent(groupProvider(widget.token));
    final group = async.value;

    if (group != null) _sentToJoin = false;
    if (group == null) {
      final Widget body;
      if (async.hasError && !async.isLoading) {
        final error = async.error;
        if (error is ApiException && error.code == 'not_a_member') {
          // The join page is a child route, so this page stays below it and
          // must send people there only once.
          if (!_sentToJoin) {
            _sentToJoin = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              // Not home any more, or closing the join page would come back here.
              if (ref.read(currentGroupProvider) == widget.token) {
                ref.read(currentGroupProvider.notifier).set(null);
              }
              context.go('/g/${widget.token}/join');
            });
          }
          return _blank(const CircularProgressIndicator());
        }
        if (error is ApiException && error.code == 'password_required') {
          return _blank(SingleChildScrollView(child: GroupUnlock(token: widget.token)));
        }
        if (error is ApiException && error.code == 'sign_in_required') {
          return _blank(
            EmptyState(
              icon: Icons.lock_outline,
              title: l10n.groupSignInTitle,
              body: l10n.groupSignInBody,
              action: FilledButton(
                onPressed: () => context.go(signInPath('/g/${widget.token}')),
                child: Text(l10n.signIn),
              ),
            ),
          );
        }
        // The server's own answer: a 404 from a proxy says nothing of the group.
        final missing = error is ApiException && error.code == 'not_found';
        body = EmptyState(
          icon: missing ? Icons.link_off : Icons.cloud_off_outlined,
          title: missing ? l10n.groupMissingTitle : l10n.groupsUnreachableTitle,
          body: missing ? l10n.groupMissingBody : errorMessage(l10n, error!),
          action: missing
              ? FilledButton.tonal(
                  onPressed: () {
                    ref.read(knownGroupsProvider.notifier).remove(widget.token);
                    if (ref.read(currentGroupProvider) == widget.token) {
                      ref.read(currentGroupProvider.notifier).set(null);
                    }
                    context.go('/groups');
                  },
                  child: Text(l10n.groupForget),
                )
              : FilledButton.tonal(
                  onPressed: () => ref.invalidate(groupProvider(widget.token)),
                  child: Text(l10n.commonRetry),
                ),
        );
      } else {
        body = const CircularProgressIndicator();
      }
      return _blank(body);
    }

    return GroupTheme(
      group: group,
      child: DefaultTabController(
        // Picking Groups in the navigation shows the group from its start:
        // the first tab, at the top.
        key: ValueKey(ref.watch(tabResetsProvider.select((resets) => resets[0]))),
        length: 2,
        child: Builder(
          builder: (context) => Scaffold(
            appBar: _cramped
                ? null
                : AppBar(
                  automaticallyImplyLeading: false,
                  titleSpacing: BSpace.s8,
                  title: GroupSwitcher(group: group),
                  actions: [
                    // A closed link lets no one in, so there is nothing to share.
                    if (!group.linkClosed)
                      IconButton(
                        tooltip: l10n.groupShare,
                        icon: const Icon(Icons.share_outlined),
                        onPressed: () => showShareSheet(context, group),
                      ),
                    IconButton(
                      tooltip: l10n.groupSettings,
                      icon: const Icon(Icons.settings_outlined),
                      onPressed: () => context.push('/g/${group.token}/settings'),
                    ),
                  ],
                ),
            floatingActionButton: IgnorePointer(
              ignoring: !_fabShown || _keyboardUp,
              child: AnimatedScale(
                scale: _fabShown && !_keyboardUp ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                child: FloatingActionButton.extended(
                  onPressed: () => context.push('/g/${group.token}/expenses/new'),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.expenseAdd),
                ),
              ),
            ),
            body: NotificationListener<ScrollNotification>(
              onNotification: _scrolled,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = math.max(BSpace.s16, (constraints.maxWidth - contentMaxWidth) / 2);
                  // Without the bar on top, the page keeps clear of the status bar.
                  return SafeArea(
                    left: false,
                    right: false,
                    bottom: false,
                    child: NestedScrollView(
                      headerSliverBuilder: (context, _) => [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(side, BSpace.s8, side, BSpace.s8),
                          sliver: SliverToBoxAdapter(child: BalanceCard(group: group)),
                        ),
                        SliverOverlapAbsorber(
                          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                          sliver: SliverPersistentHeader(
                            pinned: !_cramped,
                            delegate: TabsHeader(
                              color: Theme.of(context).colorScheme.surface,
                              padding: side,
                              tabs: TabBar(
                                tabs: [
                                  Tab(text: l10n.tabExpenses),
                                  Tab(text: l10n.statsTitle),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                      body: TabBarView(
                        children: [
                          ExpensesTab(group: group, sidePadding: side),
                          SpendingTab(group: group, sidePadding: side),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tabs pinned under the top of a scrolling page, on [color].
class TabsHeader extends SliverPersistentHeaderDelegate {
  TabsHeader({required this.tabs, required this.color, required this.padding});

  final TabBar tabs;
  final Color color;
  final double padding;

  @override
  double get minExtent => tabs.preferredSize.height;

  @override
  double get maxExtent => tabs.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => ColoredBox(
    color: color,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: tabs,
    ),
  );

  @override
  bool shouldRebuild(TabsHeader old) => old.tabs != tabs || old.color != color || old.padding != padding;
}
