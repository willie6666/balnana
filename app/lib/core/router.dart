import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/home_group.dart';
import '../data/providers.dart';
import '../features/account/account_section.dart';
import '../features/account/email_pages.dart';
import '../features/account/oauth.dart';
import '../features/account/sign_in_page.dart';
import '../features/activity/activity_page.dart';
import '../features/admin/admin_page.dart';
import '../features/expense/expense_detail_page.dart';
import '../features/expense/expense_editor_page.dart';
import '../features/group/categories_page.dart';
import '../features/group/group_page.dart';
import '../features/group/group_settings_page.dart';
import '../features/group/join_page.dart';
import '../features/group/recurring_page.dart';
import '../features/group/view_link_page.dart';
import '../features/groups/create_group_page.dart';
import '../features/groups/groups_page.dart';
import '../features/groups/import_group_page.dart';
import '../features/groups/link_page.dart';
import '../features/not_found_page.dart';
import '../features/settings/plan_page.dart';
import '../features/settings/privacy_page.dart';
import '../features/settings/server_page.dart';
import '../features/settings/settings_page.dart';
import '../features/settings/share_plan_page.dart';
import '../features/shell/shell.dart';
import '../features/view/view_page.dart';
import 'home_screen.dart';
import 'money.dart';
import 'push.dart';
import 'server.dart';

final _root = GlobalKey<NavigatorState>();

/// The page of both /groups and /g/:token. Home waits on /groups until it
/// knows which group to open, such as while the app starts; the same page
/// then shows the group in place, instead of sliding it in over the wait.
const _homePage = ValueKey('home');

/// A new server sends everyone to /admin until its administrator password
/// is set. In accounts mode, signed-out people only see signing in, settings
/// and groups opened by link (which ask them to sign in unless open to
/// anyone). Home is a group: the one opened last, when there is one.
String? _redirect(Ref ref, GoRouterState state) {
  // iOS hands over a Universal Link whole (Android's App Links come as /link
  // from MainActivity): first check which server it is for, so a group's
  // secret never goes to another one.
  if (state.uri.isScheme('https') || state.uri.isScheme('http')) {
    return Uri(path: '/link', queryParameters: {'url': state.uri.toString()}).toString();
  }
  final path = state.matchedLocation;
  if (ref.read(setupRequiredProvider)) {
    // The way out for someone who typed the wrong server.
    if (canChooseServer && path == '/settings/server') return null;
    return path == '/admin' ? null : '/admin';
  }
  if (ref.read(accountsModeProvider)) {
    final account = ref.read(currentAccountProvider);
    if (account.isLoading || account.hasError) return null;
    final signedIn = account.value != null;
    if (path == '/sign-in') return signedIn ? safeNext(state.uri.queryParameters['next']) ?? '/groups' : null;
    final public =
        path.startsWith('/settings') ||
        (path.startsWith('/g/') && !path.endsWith('/join')) ||
        _publicLinks.any(path.startsWith);
    if (!signedIn && !public) return signInPath(state.uri.toString());
    // The server keeps an account that hasn't confirmed its address to its
    // settings until it does.
    final user = account.value;
    final restricted =
        user != null &&
        user.email != null &&
        !user.emailVerified &&
        (ref.read(serverInfoProvider).value?.verifiedRequired ?? false);
    if (path == '/confirm-email') {
      return restricted ? null : safeNext(state.uri.queryParameters['next']) ?? '/groups';
    }
    if (restricted && !path.startsWith('/settings') && !_publicLinks.any(path.startsWith)) {
      return Uri(path: '/confirm-email', queryParameters: {'next': state.uri.toString()}).toString();
    }
  }
  if (path == '/groups') {
    final info = ref.read(serverInfoProvider);
    if (!info.isLoading && info.value?.authMode == AuthMode.link) {
      final home = homeGroup(ref);
      if (home != null) return '/g/$home';
    }
  }
  return null;
}

/// Pages opened from emails or coming back from a sign-in provider, which
/// work signed out.
const _publicLinks = [
  '/verify-email',
  '/reset-password',
  '/invite/',
  '/v/',
  '/oauth-done',
  '/admin',
  '/link',
  '/open',
  '/privacy',
];

/// The payment a new expense records, from the balances' "Record" button.
Transfer? _transfer(Map<String, String> query) {
  final from = query['from'], to = query['to'];
  final amount = BigInt.tryParse(query['amount'] ?? '');
  if (from == null || to == null || from == to || amount == null || amount <= BigInt.zero) return null;
  return Transfer(from, to, amount);
}

final routerProvider = Provider<GoRouter>((ref) {
  // Signing in or out moves people on without rebuilding the router.
  final refresh = ValueNotifier(0);
  void bump(Object? _, Object? _) => refresh.value++;
  ref.listen(currentAccountProvider, bump);
  ref.listen(accountsModeProvider, bump);
  ref.listen(setupRequiredProvider, bump);
  ref.onDispose(refresh.dispose);

  // Opened by a notification of this server: start at its group, not at home.
  final launched = ref.read(launchTargetProvider);
  final router = GoRouter(
    navigatorKey: _root,
    initialLocation: launched != null && launched.server == ref.read(serverUrlProvider)
        ? '/g/${launched.token}'
        : '/groups',
    refreshListenable: refresh,
    redirect: (context, state) => _redirect(ref, state),
    errorBuilder: (context, state) => const NotFoundPage(),
    routes: [
      GoRoute(path: '/', redirect: (context, state) => '/groups'),
      // Server administration. Nothing links here; the operator knows it.
      GoRoute(path: '/admin', builder: (context, state) => const AdminPage()),
      GoRoute(
        path: '/verify-email',
        builder: (context, state) => VerifyEmailPage(token: state.uri.queryParameters['token'] ?? ''),
      ),
      GoRoute(
        path: '/confirm-email',
        builder: (context, state) => ConfirmEmailPage(next: state.uri.queryParameters['next']),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) => ResetPasswordPage(token: state.uri.queryParameters['token'] ?? ''),
      ),
      GoRoute(
        path: '/oauth-done',
        builder: (context, state) => OAuthDonePage(
          code: state.uri.queryParameters['code'],
          pending: state.uri.queryParameters['pending'],
          linked: state.uri.queryParameters['linked'],
          error: state.uri.queryParameters['error'],
          next: state.uri.queryParameters['next'],
        ),
      ),
      // A link to the server, opened in the Android app.
      GoRoute(path: '/link', builder: (context, state) => LinkPage(url: state.uri.queryParameters['url'])),
      // A home screen shortcut or widget, on Android.
      GoRoute(
        path: '/open',
        redirect: (context, state) => openPath(state.uri.queryParameters, ref.read(serverUrlProvider)),
      ),
      GoRoute(
        path: '/invite/:token',
        builder: (context, state) => InvitePage(token: state.pathParameters['token']!),
      ),
      // A group's view-only link, for anyone: the token is the link's own.
      GoRoute(path: '/v/:token', builder: (context, state) => ViewPage(token: state.pathParameters['token']!)),
      GoRoute(path: '/privacy', builder: (context, state) => const PrivacyPage()),
      // For app stores, which ask for a web page where accounts can be deleted.
      GoRoute(path: '/delete-account', builder: (context, state) => const DeleteAccountPage()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/groups',
                pageBuilder: (context, state) =>
                    const MaterialPage(key: _homePage, child: TabRoot(tab: 0, child: GroupsPage())),
                routes: [
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: _root,
                    pageBuilder: (context, state) =>
                        const MaterialPage(fullscreenDialog: true, child: CreateGroupPage()),
                  ),
                  GoRoute(
                    path: 'import',
                    parentNavigatorKey: _root,
                    pageBuilder: (context, state) =>
                        const MaterialPage(fullscreenDialog: true, child: ImportGroupPage()),
                  ),
                ],
              ),
              // A private group link; the token never leaves this device except to the server.
              GoRoute(
                path: '/g/:token',
                // Keyed, since switching groups keeps the page and only changes the token.
                pageBuilder: (context, state) {
                  final token = state.pathParameters['token']!;
                  return MaterialPage(key: _homePage, child: GroupPage(key: ValueKey(token), token: token));
                },
                routes: [
                  GoRoute(
                    path: 'expenses/new',
                    parentNavigatorKey: _root,
                    pageBuilder: (context, state) => MaterialPage(
                      fullscreenDialog: true,
                      child: ExpenseEditorPage(
                        key: ValueKey(state.uri),
                        token: state.pathParameters['token']!,
                        repeat: state.uri.queryParameters['repeat'] == '1',
                        transfer: _transfer(state.uri.queryParameters),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'expenses/:id',
                    parentNavigatorKey: _root,
                    builder: (context, state) => ExpenseDetailPage(
                      token: state.pathParameters['token']!,
                      expenseId: state.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        parentNavigatorKey: _root,
                        pageBuilder: (context, state) => MaterialPage(
                          fullscreenDialog: true,
                          child: ExpenseEditorPage(
                            key: ValueKey(state.uri.path),
                            token: state.pathParameters['token']!,
                            expenseId: state.pathParameters['id'],
                          ),
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'recurring/:id',
                    parentNavigatorKey: _root,
                    pageBuilder: (context, state) => MaterialPage(
                      fullscreenDialog: true,
                      child: ExpenseEditorPage(
                        key: ValueKey(state.uri.path),
                        token: state.pathParameters['token']!,
                        recurringId: state.pathParameters['id'],
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => GroupSettingsPage(token: state.pathParameters['token']!),
                    routes: [
                      GoRoute(
                        path: 'categories',
                        builder: (context, state) => CategoriesPage(token: state.pathParameters['token']!),
                      ),
                      GoRoute(
                        path: 'recurring',
                        builder: (context, state) => RecurringPage(token: state.pathParameters['token']!),
                      ),
                      GoRoute(
                        path: 'view-link',
                        builder: (context, state) => ViewLinkPage(token: state.pathParameters['token']!),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'join',
                    builder: (context, state) => JoinPage(token: state.pathParameters['token']!),
                  ),
                ],
              ),
              // Under the navigation, which stays put while signing in.
              GoRoute(
                path: '/sign-in',
                builder: (context, state) => SignInPage(
                  next: state.uri.queryParameters['next'],
                  prefill: state.extra is SignInPrefill ? state.extra as SignInPrefill : null,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/activity',
                builder: (context, state) => const TabRoot(tab: 1, child: ActivityPage()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const TabRoot(tab: 2, child: SettingsPage()),
                routes: [
                  GoRoute(
                    path: 'server',
                    redirect: (context, state) => canChooseServer ? null : '/settings',
                    builder: (context, state) => const ServerPage(),
                  ),
                  GoRoute(
                    path: 'plan',
                    builder: (context, state) => PlanPage(paypal: state.uri.queryParameters['paypal']),
                  ),
                  GoRoute(path: 'sharing', builder: (context, state) => const SharePlanPage()),
                  GoRoute(
                    path: 'account',
                    redirect: (context, state) => ref.read(accountsModeProvider) ? null : '/settings',
                    builder: (context, state) => const AccountPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
