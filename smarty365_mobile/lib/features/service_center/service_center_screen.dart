import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_page.dart';

class ServiceCenterScreen extends StatelessWidget {
  const ServiceCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '服务',
      subtitle: '发票、退件和取件',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ServiceTile(
            icon: Icons.receipt_long_rounded,
            title: '发票',
            subtitle: '查询、预览、转发和打印 PDF 发票',
            tone: Color(0xFF06B6D4),
          ),
          SizedBox(height: 10),
          _ServiceTile(
            icon: Icons.inventory_2_rounded,
            title: '退件包裹',
            subtitle: 'Locker 取件码与到件提醒',
            tone: AppColors.success,
          ),
          SizedBox(height: 10),
          _ServiceTile(
            icon: Icons.event_available_rounded,
            title: '取件服务',
            subtitle: '预约取件与车辆位置',
            tone: Color(0xFFEC4899),
          ),
        ],
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  const _ServiceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tone,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Icon(icon, color: tone),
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
