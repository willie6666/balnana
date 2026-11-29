import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/errors.dart';
import '../../core/l10n.dart';
import '../../data/api.dart';
import '../../data/models.dart';
import '../../ui/layout.dart';
import '../../ui/tokens.dart';
import '../../ui/widgets/empty_state.dart';
import '../../ui/widgets/form_page.dart';
import 'admin_page.dart';

/// The plans the server has, what they allow and which payments give them.
/// Every change is saved at once, as the server takes the whole list.
class AdminPlansPage extends ConsumerStatefulWidget {
  const AdminPlansPage({super.key, required this.token});

  final String token;

  @override
  ConsumerState<AdminPlansPage> createState() => _AdminPlansPageState();
}

class _AdminPlansPageState extends ConsumerState<AdminPlansPage> {
  PlanCatalog? _catalog;
  Object? _error;
  bool _busy = false;
  int _saveVersion = 0;

  AdminApi get _api => ref.read(adminApiProvider)!;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final catalog = await _api.plans(widget.token);
      if (mounted) {
        setState(() {
          _catalog = catalog;
          _error = null;
        });
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _save(PlanCatalog next) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final saved = await _api.savePlans(widget.token, next);
      if (mounted) setState(() => _catalog = saved);
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(errorMessage(l10n, e))));
    }
    if (mounted) {
      setState(() {
        _busy = false;
        _saveVersion++;
      });
    }
  }

  Future<void> _editPlan(Plan? plan) async {
    final catalog = _catalog!;
    final edited = await showDialog<Plan>(
      context: context,
      builder: (_) => _PlanDialog(plan: plan, taken: {for (final p in catalog.plans) p.id}),
    );
    if (edited == null || !mounted) return;
    Plan demoted(Plan p) =>
        edited.isDefault && p.isDefault ? Plan(id: p.id, name: p.name, rank: p.rank, limits: p.limits) : p;
    await _save(
      catalog.copyWith(
        plans: [
          for (final p in catalog.plans)
            if (p.id == edited.id) edited else demoted(p),
          if (plan == null) edited,
        ],
        products: catalog.products,
      ),
    );
  }

  Future<bool> _confirmRemove(String title, String? body) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: body == null ? null : Text(body),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.commonRemove)),
        ],
      ),
    );
    return ok == true && mounted;
  }

  Future<void> _removePlan(Plan plan) async {
    final l10n = context.l10n;
    final catalog = _catalog!;
    final products = [
      for (final p in catalog.products)
        if (p.planId == plan.id) _productName(l10n, p),
    ];
    final body = products.isEmpty ? null : l10n.adminPlanRemoveBody(products.join(', '));
    if (!await _confirmRemove(l10n.adminPlanRemoveTitle(plan.name), body)) return;
    await _save(
      catalog.copyWith(
        plans: [...catalog.plans.where((p) => p.id != plan.id)],
        products: [...catalog.products.where((p) => p.planId != plan.id)],
      ),
    );
  }

  Future<void> _editProduct(PlanProduct? product) async {
    final catalog = _catalog!;
    final edited = await showDialog<PlanProduct>(
      context: context,
      builder: (_) => _ProductDialog(product: product, plans: catalog.plans),
    );
    if (edited == null || !mounted) return;
    await _save(
      catalog.copyWith(
        plans: catalog.plans,
        products: [
          for (final p in catalog.products) identical(p, product) ? edited : p,
          if (product == null) edited,
        ],
      ),
    );
  }

  Future<void> _removeProduct(PlanProduct product) async {
    final l10n = context.l10n;
    final catalog = _catalog!;
    if (!await _confirmRemove(
      l10n.adminPlanRemoveTitle(_productName(l10n, product)),
      l10n.adminProductRemoveBody,
    )) {
      return;
    }
    await _save(catalog.copyWith(products: [...catalog.products.where((p) => !identical(p, product))]));
  }

  String _limits(AppLocalizations l10n, PlanLimits limits) {
    String value(int? n) => n?.toString() ?? l10n.planUnlimited;
    return [
      l10n.adminPlanLimit(l10n.planLimitReceipts, value(limits.receiptsPerGroup)),
      l10n.adminPlanLimit(l10n.planLimitRecurring, value(limits.recurringPerGroup)),
      l10n.adminPlanLimit(l10n.planLimitJoinedGroups, value(limits.joinedGroups)),
      l10n.adminPlanLimit(l10n.planLimitMembers, value(limits.membersPerGroup)),
      l10n.adminPlanLimit(l10n.planLimitSponsored, value(limits.sponsoredGroups)),
      l10n.adminPlanLimit(
        l10n.planLimitReminders,
        limits.reminders ? l10n.planIncluded : l10n.planNotIncluded,
      ),
      l10n.adminPlanLimit(l10n.planLimitViewLink, limits.viewLink ? l10n.planIncluded : l10n.planNotIncluded),
    ].join(' · ');
  }

  String _productName(AppLocalizations l10n, PlanProduct p) =>
      p.product.isNotEmpty ? p.product : l10n.adminProductAnyPayment('${p.minAmount} ${p.currency}');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final catalog = _catalog;

    Widget body;
    if (catalog == null && _error != null) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(BSpace.s16),
          child: EmptyState(
            icon: Icons.cloud_off_outlined,
            title: l10n.adminPlans,
            body: errorMessage(l10n, _error!),
            action: FilledButton(onPressed: _load, child: Text(l10n.commonRetry)),
          ),
        ),
      );
    } else if (catalog == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      const tilePadding = EdgeInsetsDirectional.only(start: BSpace.s4, end: 0);
      Widget note(String message) => Padding(
        padding: const EdgeInsets.only(bottom: BSpace.s8),
        child: Text(message, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
      );
      String planName(String id) =>
          catalog.plans.where((p) => p.id == id).map((p) => p.name).firstOrNull ?? id;
      final defaultId = catalog.plans.where((p) => p.isDefault).first.id;
      Widget automaticPlan(String label, String? id, {required bool verified}) => Padding(
        padding: const EdgeInsets.only(bottom: BSpace.s16),
        child: DropdownButtonFormField<String>(
          key: ValueKey('$verified-$id-$_saveVersion'),
          initialValue: id ?? defaultId,
          isExpanded: true,
          decoration: InputDecoration(labelText: label),
          items: [for (final p in catalog.plans) DropdownMenuItem(value: p.id, child: Text(p.name))],
          onChanged: _busy
              ? null
              : (value) {
                  if (value == null) return;
                  _save(
                    verified
                        ? catalog.copyWith(verifiedPlanId: value)
                        : catalog.copyWith(unverifiedPlanId: value),
                  );
                },
        ),
      );
      body = LayoutBuilder(
        builder: (context, constraints) {
          final side = math.max(BSpace.s16, (constraints.maxWidth - contentMaxWidth) / 2);
          return ListView(
            padding: EdgeInsets.fromLTRB(side, BSpace.s8, side, BSpace.s32),
            children: [
              FormSection(l10n.adminAutomaticPlans),
              note(l10n.adminAutomaticPlansHelp),
              automaticPlan(l10n.adminUnverifiedPlan, catalog.unverifiedPlanId, verified: false),
              automaticPlan(l10n.adminVerifiedPlan, catalog.verifiedPlanId, verified: true),
              FormSection(l10n.adminPlans),
              note(l10n.adminPlansHelp),
              for (final p in catalog.plans)
                ListTile(
                  contentPadding: tilePadding,
                  title: Text(p.isDefault ? l10n.adminPlanDefaultName(p.name) : p.name),
                  subtitle: Text(_limits(l10n, p.limits)),
                  onTap: _busy ? null : () => _editPlan(p),
                  trailing: p.isDefault || p.id == catalog.unverifiedPlanId || p.id == catalog.verifiedPlanId
                      ? null
                      : IconButton(
                          tooltip: l10n.commonRemove,
                          icon: const Icon(Icons.delete_outline),
                          onPressed: _busy ? null : () => _removePlan(p),
                        ),
                ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : () => _editPlan(null),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.adminPlanAdd),
                ),
              ),
              FormSection(l10n.adminProductsSection),
              note(l10n.adminProductsHelp),
              for (final p in catalog.products)
                ListTile(
                  contentPadding: tilePadding,
                  title: Text(_productName(l10n, p)),
                  subtitle: Text(
                    [
                      providerName(p.provider),
                      planName(p.planId),
                      if (!_stores.contains(p.provider)) l10n.adminPlanDays(p.days),
                      if (p.product.isNotEmpty && p.minAmount != null)
                        '${p.minAmount} ${p.currency ?? ''}'.trim(),
                      if (p.displayPrice case final price?) l10n.adminProductShownPrice(price),
                    ].join(' · '),
                  ),
                  onTap: _busy ? null : () => _editProduct(p),
                  trailing: IconButton(
                    tooltip: l10n.commonRemove,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: _busy ? null : () => _removeProduct(p),
                  ),
                ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : () => _editProduct(null),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.adminProductAdd),
                ),
              ),
            ],
          );
        },
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminPlans)),
      body: body,
    );
  }
}

/// The name of a payment provider.
String providerName(String provider) => switch (provider) {
  'kofi' => 'Ko-fi',
  'paypal' => 'PayPal',
  'play' => 'Google Play',
  'appstore' => 'App Store',
  _ => provider,
};

/// Providers that say for themselves when each payment ends, and in what money.
const _stores = {'play', 'appstore'};

/// The most a limit may be; the server refuses more.
const _maxLimit = 100000000;

/// The most days a plan may run for; the server refuses more.
const _maxDays = 36500;

/// The longest a price may be worded; the server refuses more.
const _maxPriceLength = 40;

/// What the server takes for a control character in a price.
final _control = RegExp(r'[\x00-\x1f\x7f-\x9f]');

/// A whole number from 0 (or [min]) to [max], or empty when [optional].
String? _checkNumber(
  AppLocalizations l10n,
  String? value, {
  int min = 0,
  required int max,
  bool optional = false,
}) {
  final v = (value ?? '').trim();
  if (v.isEmpty) return optional ? null : l10n.errorRequired;
  final n = int.tryParse(v);
  return n == null || n < min || n > max ? l10n.adminInvalidValue : null;
}

final _digits = [FilteringTextInputFormatter.digitsOnly];

class _PlanDialog extends StatefulWidget {
  const _PlanDialog({required this.plan, required this.taken});

  final Plan? plan;
  final Set<String> taken;

  @override
  State<_PlanDialog> createState() => _PlanDialogState();
}

class _PlanDialogState extends State<_PlanDialog> {
  static final _id = RegExp(r'^[a-z0-9][a-z0-9-]{0,31}$');

  final _form = GlobalKey<FormState>();
  late final _idField = TextEditingController(text: widget.plan?.id);
  late final _name = TextEditingController(text: widget.plan?.name);
  late final _rank = TextEditingController(text: '${widget.plan?.rank ?? 1}');
  late final _receipts = TextEditingController(text: widget.plan?.limits.receiptsPerGroup?.toString());
  late final _recurring = TextEditingController(text: widget.plan?.limits.recurringPerGroup?.toString());
  late final _groups = TextEditingController(text: widget.plan?.limits.joinedGroups?.toString());
  late final _members = TextEditingController(text: widget.plan?.limits.membersPerGroup?.toString());
  late final _sponsored = TextEditingController(text: widget.plan?.limits.sponsoredGroups?.toString());
  late bool _default = widget.plan?.isDefault ?? false;
  late bool _reminders = widget.plan?.limits.reminders ?? false;
  late bool _viewLink = widget.plan?.limits.viewLink ?? false;

  @override
  void dispose() {
    for (final c in [_idField, _name, _rank, _receipts, _recurring, _groups, _members, _sponsored]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    int? number(TextEditingController c) => int.tryParse(c.text.trim());
    Navigator.pop(
      context,
      Plan(
        id: _idField.text.trim(),
        name: _name.text.trim(),
        rank: number(_rank) ?? 0,
        isDefault: _default,
        limits: PlanLimits(
          receiptsPerGroup: number(_receipts),
          recurringPerGroup: number(_recurring),
          joinedGroups: number(_groups),
          membersPerGroup: number(_members),
          sponsoredGroups: number(_sponsored),
          reminders: _reminders,
          viewLink: _viewLink,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const gap = SizedBox(height: BSpace.s16);
    Widget limit(TextEditingController c, String label) => TextFormField(
      controller: c,
      keyboardType: TextInputType.number,
      inputFormatters: _digits,
      decoration: InputDecoration(labelText: label, hintText: l10n.planUnlimited),
      validator: (v) => _checkNumber(l10n, v, max: _maxLimit, optional: true),
    );
    return AlertDialog(
      title: Text(widget.plan == null ? l10n.adminPlanAdd : widget.plan!.name),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.plan == null) ...[
                TextFormField(
                  controller: _idField,
                  autocorrect: false,
                  decoration: InputDecoration(labelText: l10n.adminPlanId, helperText: l10n.adminPlanIdHelp),
                  validator: (v) {
                    final id = (v ?? '').trim();
                    return !_id.hasMatch(id) || widget.taken.contains(id) ? l10n.adminInvalidValue : null;
                  },
                ),
                gap,
              ],
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: l10n.adminPlanName),
                validator: (v) => (v ?? '').trim().isEmpty ? l10n.errorRequired : null,
              ),
              gap,
              TextFormField(
                controller: _rank,
                keyboardType: TextInputType.number,
                inputFormatters: _digits,
                decoration: InputDecoration(
                  labelText: l10n.adminPlanRank,
                  helperText: l10n.adminPlanRankHelp,
                ),
                validator: (v) => _checkNumber(l10n, v, max: _maxLimit),
              ),
              gap,
              limit(_receipts, l10n.planLimitReceipts),
              gap,
              limit(_recurring, l10n.planLimitRecurring),
              gap,
              limit(_groups, l10n.planLimitJoinedGroups),
              gap,
              limit(_members, l10n.planLimitMembers),
              gap,
              limit(_sponsored, l10n.planLimitSponsored),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.planLimitReminders),
                subtitle: Text(l10n.adminPlanRemindersHelp),
                value: _reminders,
                onChanged: (v) => setState(() => _reminders = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.planLimitViewLink),
                subtitle: Text(l10n.adminPlanViewLinkHelp),
                value: _viewLink,
                onChanged: (v) => setState(() => _viewLink = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.adminPlanDefault),
                subtitle: Text(l10n.adminPlanDefaultHelp),
                value: _default,
                // There is always one: another plan takes over, not none.
                onChanged: widget.plan?.isDefault ?? false ? null : (v) => setState(() => _default = v),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
        TextButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}

class _ProductDialog extends StatefulWidget {
  const _ProductDialog({required this.product, required this.plans});

  final PlanProduct? product;
  final List<Plan> plans;

  @override
  State<_ProductDialog> createState() => _ProductDialogState();
}

class _ProductDialogState extends State<_ProductDialog> {
  static final _amount = RegExp(r'^\d{1,10}(\.\d{1,2})?$');
  static final _currencyCode = RegExp(r'^[A-Z]{3}$');
  static final _paypalPlan = RegExp(r'^P-[0-9A-Z]{24}$');

  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.product?.product);
  late final _days = TextEditingController(text: '${widget.product?.days ?? 35}');
  late final _minAmount = TextEditingController(text: widget.product?.minAmount);
  late final _currency = TextEditingController(text: widget.product?.currency);
  late final _withoutTrial = TextEditingController(text: widget.product?.withoutTrial);
  late final _displayPrice = TextEditingController(text: widget.product?.displayPrice);
  late String? _plan = widget.product?.planId;
  late String _provider = widget.product?.provider ?? 'kofi';

  bool get _play => _stores.contains(_provider);
  bool get _paypal => _provider == 'paypal';

  List<Plan> get _plans => [...widget.plans.where((p) => !p.isDefault)];

  @override
  void dispose() {
    for (final c in [_name, _days, _minAmount, _currency, _withoutTrial, _displayPrice]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    final amount = _minAmount.text.trim();
    final currency = _currency.text.trim().toUpperCase();
    final withoutTrial = _withoutTrial.text.trim();
    final displayPrice = _displayPrice.text.trim();
    Navigator.pop(
      context,
      PlanProduct(
        provider: _provider,
        product: _name.text.trim(),
        planId: _plan!,
        days: int.parse(_days.text.trim()),
        minAmount: _play || amount.isEmpty ? null : amount,
        currency: _play || currency.isEmpty ? null : currency,
        withoutTrial: _paypal && _paypalPlan.hasMatch(_name.text.trim()) && withoutTrial.isNotEmpty ? withoutTrial : null,
        displayPrice: _play || displayPrice.isEmpty ? null : displayPrice,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const gap = SizedBox(height: BSpace.s16);
    // Without a shop item, the amount is all there is to go by. A PayPal
    // product that isn't a plan is a payment of that amount.
    bool needsAmount() => _paypal ? !_paypalPlan.hasMatch(_name.text.trim()) : _name.text.trim().isEmpty;
    return AlertDialog(
      title: Text(widget.product == null ? l10n.adminProductAdd : l10n.adminProductEdit),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _provider,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.adminProductProvider),
                items: [
                  for (final p in const ['kofi', 'paypal', 'play', 'appstore'])
                    DropdownMenuItem(value: p, child: Text(providerName(p))),
                ],
                // A product's provider is part of what it is.
                onChanged: widget.product != null ? null : (v) => setState(() => _provider = v!),
              ),
              gap,
              TextFormField(
                controller: _name,
                decoration: InputDecoration(
                  labelText: switch (_provider) {
                    'play' || 'appstore' => l10n.adminProductPlayId,
                    'paypal' => l10n.adminProductPayPalId,
                    _ => l10n.adminProductName,
                  },
                  helperText: switch (_provider) {
                    'play' => l10n.adminProductPlayIdHelp,
                    'appstore' => l10n.adminProductAppStoreIdHelp,
                    'paypal' => l10n.adminProductPayPalIdHelp,
                    _ => l10n.adminProductNameHelp,
                  },
                  helperMaxLines: 4,
                ),
                validator: (v) => (_play || _paypal) && (v ?? '').trim().isEmpty ? l10n.errorRequired : null,
                onChanged: _paypal ? (_) => setState(() {}) : null,
              ),
              // PayPal gives a plan's trial to every subscription on it.
              if (_paypal && _paypalPlan.hasMatch(_name.text.trim())) ...[
                gap,
                TextFormField(
                  controller: _withoutTrial,
                  autocorrect: false,
                  decoration: InputDecoration(
                    labelText: l10n.adminProductWithoutTrial,
                    helperText: l10n.adminProductWithoutTrialHelp,
                    helperMaxLines: 4,
                  ),
                  validator: (v) {
                    final plan = (v ?? '').trim();
                    if (plan.isEmpty) return null;
                    return _paypalPlan.hasMatch(plan) && plan != _name.text.trim() ? null : l10n.adminInvalidValue;
                  },
                ),
              ],
              gap,
              DropdownButtonFormField<String>(
                initialValue: _plans.any((p) => p.id == _plan) ? _plan : null,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.adminProductPlan),
                items: [for (final p in _plans) DropdownMenuItem(value: p.id, child: Text(p.name))],
                onChanged: (v) => setState(() => _plan = v),
                validator: (v) => v == null ? l10n.errorRequired : null,
              ),
              // The stores say when each payment ends, and in what money.
              if (!_play) ...[
                gap,
                TextFormField(
                  controller: _days,
                  keyboardType: TextInputType.number,
                  inputFormatters: _digits,
                  decoration: InputDecoration(
                    labelText: l10n.adminProductDays,
                    helperText: l10n.adminProductDaysHelp,
                    helperMaxLines: 4,
                  ),
                  validator: (v) => _checkNumber(l10n, v, min: 1, max: _maxDays),
                ),
                gap,
                TextFormField(
                  controller: _minAmount,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: l10n.adminProductMinAmount),
                  validator: (v) {
                    final amount = (v ?? '').trim();
                    if (amount.isEmpty) return needsAmount() ? l10n.errorRequired : null;
                    return _amount.hasMatch(amount) ? null : l10n.adminInvalidValue;
                  },
                ),
                gap,
                TextFormField(
                  controller: _currency,
                  textCapitalization: TextCapitalization.characters,
                  autocorrect: false,
                  decoration: InputDecoration(labelText: l10n.adminProductCurrency),
                  validator: (v) {
                    final currency = (v ?? '').trim().toUpperCase();
                    if (currency.isEmpty) {
                      return needsAmount() || _minAmount.text.trim().isNotEmpty ? l10n.errorRequired : null;
                    }
                    return _currencyCode.hasMatch(currency) ? null : l10n.adminInvalidValue;
                  },
                ),
                gap,
                TextFormField(
                  controller: _displayPrice,
                  autocorrect: false,
                  maxLength: _maxPriceLength,
                  // The counter counts what shows as one character, the server
                  // each code point: a flag is one and two.
                  validator: (v) {
                    final price = (v ?? '').trim();
                    return price.runes.length > _maxPriceLength || price.contains(_control) ? l10n.adminInvalidValue : null;
                  },
                  decoration: InputDecoration(
                    labelText: l10n.adminProductDisplayPrice,
                    helperText: l10n.adminProductDisplayPriceHelp,
                    helperMaxLines: 4,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancel)),
        TextButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}
