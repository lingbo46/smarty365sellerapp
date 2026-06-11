import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_page.dart';

class WorkbenchScreen extends StatelessWidget {
  const WorkbenchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '工作台',
      subtitle: '今天的订单、运单和系统状态',
      action: IconButton(
        tooltip: '扫码',
        onPressed: () => context.push('/scanner'),
        icon: const Icon(Icons.qr_code_scanner_rounded),
      ),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: const [
              Expanded(
                child: _MetricCard(label: '今日新建', value: '12', unit: '单'),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _MetricCard(label: '系统状态', value: '一切正常', unit: ''),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: '工作按钮'),
          const SizedBox(height: 12),
          _ActionTile(
            icon: Icons.add_box_outlined,
            title: '新建寄件',
            subtitle: '36 待发',
            onTap: () => context.go('/shipments'),
          ),
          const SizedBox(height: 10),
          _ActionTile(
            icon: Icons.storefront_rounded,
            title: '店铺订单',
            subtitle: '3 新单',
            onTap: () {},
          ),
          const SizedBox(height: 10),
          _ActionTile(
            icon: Icons.print_rounded,
            title: '打印机配置',
            subtitle: '默认 Brother QL-820NWB',
            onTap: () => context.push('/settings/printers'),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.unit,
  });

  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.ink500)),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                  ),
                ),
              ),
              if (unit.isNotEmpty) ...[
                const SizedBox(width: 3),
                Text(unit, style: const TextStyle(color: AppColors.ink500)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: AppColors.ink500)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.ink400),
        ],
      ),
    );
  }
}
