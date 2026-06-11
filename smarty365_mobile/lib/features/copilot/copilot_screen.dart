import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_page.dart';

class CopilotScreen extends StatelessWidget {
  const CopilotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Copilot',
      subtitle: '移动优化版打印和发货校验',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CopilotCard(
            icon: Icons.print_rounded,
            title: 'Print Pilot',
            subtitle: '扫描订单号，根据规则匹配服务并打印面单',
            buttonLabel: '开始扫描订单',
            tone: AppColors.primary,
            onTap: () => context.push('/scanner'),
          ),
          const SizedBox(height: 12),
          _CopilotCard(
            icon: Icons.fact_check_rounded,
            title: 'Ship Pilot',
            subtitle: '逐件扫描商品条码，全部完成后生成或打印运单',
            buttonLabel: '开始发货校验',
            tone: AppColors.accent,
            onTap: () => context.push('/scanner'),
          ),
        ],
      ),
    );
  }
}

class _CopilotCard extends StatelessWidget {
  const _CopilotCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.tone,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final Color tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: tone, size: 28),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.ink900,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(subtitle, style: const TextStyle(color: AppColors.ink500)),
          const SizedBox(height: 14),
          FilledButton(onPressed: onTap, child: Text(buttonLabel)),
        ],
      ),
    );
  }
}
