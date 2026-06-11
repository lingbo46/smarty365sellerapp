import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_page.dart';
import '../../core/widgets/brand_logo.dart';
import '../../core/widgets/status_pill.dart';
import '../../data/models/carrier.dart';
import '../../data/models/shipment.dart';
import 'shipment_controller.dart';

class ShipmentScreen extends ConsumerWidget {
  const ShipmentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shipmentControllerProvider);
    final controller = ref.read(shipmentControllerProvider.notifier);
    final filters = state.filters;

    return AppPage(
      title: '寄件',
      subtitle: '所有运单和物流追踪',
      action: IconButton(
        tooltip: '扫码查件',
        onPressed: () => context.push('/scanner'),
        icon: const Icon(Icons.qr_code_scanner_rounded),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: controller.setKeyword,
                    decoration: const InputDecoration(
                      hintText: '搜索运单号 / 收件人 / 城市',
                      prefixIcon: Icon(Icons.search_rounded),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _AdvancedFilterButton(
                  count: filters.activeAdvancedCount,
                  onTap: () => _openFilterSheet(context, ref),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _FilterChip(
                  label: '全部',
                  active: filters.status == null,
                  onTap: () => controller.setStatus(null),
                ),
                for (final status in ShipmentStatus.values) ...[
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: status.label,
                    active: filters.status == status,
                    onTap: () => controller.setStatus(status),
                  ),
                ],
              ],
            ),
          ),
          if (filters.activeAdvancedCount > 0) ...[
            const SizedBox(height: 8),
            _ActiveFilters(filters: filters, onClear: controller.clearAdvanced),
          ],
          const SizedBox(height: 10),
          Expanded(
            child: state.loading
                ? const Center(child: CircularProgressIndicator())
                : state.shipments.isEmpty
                ? const _EmptyShipments()
                : RefreshIndicator(
                    onRefresh: controller.load,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      itemCount: state.shipments.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return _ShipmentCard(shipment: state.shipments[index]);
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _openFilterSheet(BuildContext context, WidgetRef ref) async {
    final state = ref.read(shipmentControllerProvider);
    final result = await showModalBottomSheet<ShipmentFilters>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _ShipmentFilterSheet(
        filters: state.filters,
        catalog: state.serviceCatalog,
      ),
    );
    if (result == null) return;
    await ref.read(shipmentControllerProvider.notifier).updateFilters(result);
  }
}

class _AdvancedFilterButton extends StatelessWidget {
  const _AdvancedFilterButton({required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = count > 0;
    return Material(
      color: active ? AppColors.primary.withValues(alpha: 0.1) : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Icon(
                Icons.tune_rounded,
                color: active ? AppColors.primary : AppColors.ink600,
              ),
              if (active)
                Positioned(
                  right: 7,
                  top: 7,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      '$count',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: active,
      label: Text(label),
      onSelected: (_) => onTap(),
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        color: active ? Colors.white : AppColors.ink700,
        fontWeight: FontWeight.w700,
      ),
      side: BorderSide(color: active ? AppColors.primary : AppColors.border),
      showCheckmark: false,
    );
  }
}

class _ActiveFilters extends StatelessWidget {
  const _ActiveFilters({required this.filters, required this.onClear});

  final ShipmentFilters filters;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final labels = [
      ?filters.carrier?.label,
      ?filters.service,
      ?(filters.senderCountry == null ? null : '寄件 ${filters.senderCountry}'),
      ?(filters.recipientCountry == null
          ? null
          : '收件 ${filters.recipientCountry}'),
    ];

    return SizedBox(
      height: 32,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          for (final label in labels) ...[
            StatusPill(label: label, color: AppColors.primary),
            const SizedBox(width: 6),
          ],
          TextButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.close_rounded, size: 14),
            label: const Text('清除'),
          ),
        ],
      ),
    );
  }
}

class _ShipmentCard extends StatelessWidget {
  const _ShipmentCard({required this.shipment});

  final Shipment shipment;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 24,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.ink200),
                ),
                child: BrandLogo(asset: shipment.carrier.asset, height: 16),
              ),
              const SizedBox(width: 8),
              Text(
                shipment.ref,
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              StatusPill(
                label: shipment.status.label,
                color: switch (shipment.status) {
                  ShipmentStatus.ready => AppColors.accent,
                  ShipmentStatus.inTransit => AppColors.warning,
                  ShipmentStatus.delivered => AppColors.success,
                  ShipmentStatus.returned => AppColors.ink500,
                  ShipmentStatus.problem => AppColors.danger,
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.person_pin_circle_outlined,
                size: 15,
                color: AppColors.ink500,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  shipment.recipientName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink800,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                '${shipment.recipientCity} · ${shipment.countryPathLabel}',
                style: const TextStyle(color: AppColors.ink500, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            shipment.service,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.ink700,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${shipment.trackingNumber} · ${shipment.weight.toStringAsFixed(2)} kg',
            style: const TextStyle(color: AppColors.ink500, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ShipmentFilterSheet extends StatefulWidget {
  const _ShipmentFilterSheet({required this.filters, required this.catalog});

  final ShipmentFilters filters;
  final Map<Carrier, List<String>> catalog;

  @override
  State<_ShipmentFilterSheet> createState() => _ShipmentFilterSheetState();
}

class _ShipmentFilterSheetState extends State<_ShipmentFilterSheet> {
  late Carrier? _carrier = widget.filters.carrier;
  late String? _service = widget.filters.service;
  late String? _senderCountry = widget.filters.senderCountry;
  late String? _recipientCountry = widget.filters.recipientCountry;

  List<String> get _services {
    if (_carrier == null) {
      return widget.catalog.values
          .expand((services) => services)
          .toSet()
          .toList();
    }
    return widget.catalog[_carrier] ?? const [];
  }

  void _setCarrier(Carrier? carrier) {
    setState(() {
      _carrier = carrier;
      if (_service != null &&
          !(widget.catalog[carrier] ?? []).contains(_service)) {
        _service = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    '更多过滤',
                    style: TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() {
                    _carrier = null;
                    _service = null;
                    _senderCountry = null;
                    _recipientCountry = null;
                  }),
                  child: const Text('重置'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text('服务商', style: TextStyle(fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _FilterChip(
                  label: '全部',
                  active: _carrier == null,
                  onTap: () => _setCarrier(null),
                ),
                for (final carrier in Carrier.values)
                  _FilterChip(
                    label: carrier.label,
                    active: _carrier == carrier,
                    onTap: () => _setCarrier(carrier),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _service ?? '',
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: '路线服务',
                prefixIcon: Icon(Icons.route_rounded),
              ),
              items: [
                DropdownMenuItem(
                  value: '',
                  child: Text(
                    _carrier == null ? '全部服务' : '全部 ${_carrier!.label} 服务',
                  ),
                ),
                for (final service in _services)
                  DropdownMenuItem(value: service, child: Text(service)),
              ],
              onChanged: (value) => setState(
                () => _service = value == null || value.isEmpty ? null : value,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _CountryDropdown(
                    label: '寄件国家',
                    value: _senderCountry,
                    onChanged: (value) =>
                        setState(() => _senderCountry = value),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CountryDropdown(
                    label: '收件国家',
                    value: _recipientCountry,
                    onChanged: (value) =>
                        setState(() => _recipientCountry = value),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  widget.filters.copyWith(
                    carrier: _carrier,
                    service: _service,
                    senderCountry: _senderCountry,
                    recipientCountry: _recipientCountry,
                  ),
                );
              },
              child: const Text('应用筛选'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CountryDropdown extends StatelessWidget {
  const _CountryDropdown({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value ?? '',
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: const [
        DropdownMenuItem(value: '', child: Text('全部')),
        DropdownMenuItem(value: 'FR', child: Text('FR')),
        DropdownMenuItem(value: 'DE', child: Text('DE')),
      ],
      onChanged: (value) =>
          onChanged(value == null || value.isEmpty ? null : value),
    );
  }
}

class _EmptyShipments extends StatelessWidget {
  const _EmptyShipments();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('没有找到匹配运单', style: TextStyle(color: AppColors.ink500)),
    );
  }
}
