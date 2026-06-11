import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/status_pill.dart';
import '../../data/models/printer.dart';
import 'printer_controller.dart';

class PrinterSettingsScreen extends ConsumerWidget {
  const PrinterSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(printerControllerProvider);
    final controller = ref.read(printerControllerProvider.notifier);
    final defaultPrinter = state.defaultPrinter;

    return Scaffold(
      appBar: AppBar(title: const Text('打印机配置')),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                if (defaultPrinter != null)
                  _DefaultPrinterHero(
                    printer: defaultPrinter,
                    onTest: () =>
                        _printTest(context, controller, defaultPrinter),
                  ),
                const SizedBox(height: 18),
                const _GroupLabel('添加打印机'),
                const SizedBox(height: 8),
                _AddPrinterTile(
                  icon: Icons.bluetooth_rounded,
                  title: '蓝牙打印机',
                  subtitle: '搜索附近标签机或便携打印机',
                  onTap: () => _showDiscoverySheet(context, '蓝牙打印机'),
                ),
                const SizedBox(height: 10),
                _AddPrinterTile(
                  icon: Icons.wifi_rounded,
                  title: '网络打印机 (Wi-Fi)',
                  subtitle: '通过 IP 或局域网发现打印机',
                  onTap: () => _showDiscoverySheet(context, '网络打印机'),
                ),
                const SizedBox(height: 10),
                _AddPrinterTile(
                  icon: Icons.print_rounded,
                  title: 'AirPrint / Android 系统打印',
                  subtitle: '调用系统打印能力',
                  onTap: () => _toast(context, '将通过系统打印对话框完成'),
                ),
                const SizedBox(height: 18),
                const _GroupLabel('已配置打印机'),
                const SizedBox(height: 8),
                for (final printer in state.printers) ...[
                  _PrinterCard(
                    printer: printer,
                    onSetDefault: printer.online
                        ? () => controller.setDefault(printer.id)
                        : () => _toast(context, '打印机离线，无法设为默认'),
                    onTap: () => _showPrinterActions(context, ref, printer),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 8),
                const _GroupLabel('打印偏好'),
                const SizedBox(height: 8),
                _PreferenceTile(
                  title: '默认纸张',
                  subtitle: state.defaultPaper,
                  onTap: () =>
                      _pickPaper(context, controller, state.defaultPaper),
                ),
                const SizedBox(height: 10),
                _PreferenceTile(
                  title: '默认打印份数',
                  subtitle: '${state.defaultCopies} 张',
                  onTap: () =>
                      _pickCopies(context, controller, state.defaultCopies),
                ),
                const SizedBox(height: 10),
                SwitchListTile(
                  value: state.autoPrintAfterScan,
                  onChanged: controller.setAutoPrintAfterScan,
                  title: const Text('扫码后自动打印'),
                  subtitle: const Text('识别订单后自动发送到默认打印机'),
                  tileColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                const SizedBox(height: 10),
                SwitchListTile(
                  value: state.smartRouting,
                  onChanged: controller.setSmartRouting,
                  title: const Text('按规则匹配打印机'),
                  subtitle: Text(
                    state.smartRouting ? '面单→标签机，发票→办公机' : '所有任务用默认打印机',
                  ),
                  tileColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> _printTest(
    BuildContext context,
    PrinterController controller,
    PrinterDevice printer,
  ) async {
    await controller.printTestPage(printer.id);
    if (context.mounted) _toast(context, '已发送测试页到 ${printer.name}');
  }

  void _toast(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _showDiscoverySheet(BuildContext context, String title) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              const LinearProgressIndicator(),
              const SizedBox(height: 14),
              const Text('正在搜索附近可用设备…'),
            ],
          ),
        );
      },
    );
  }

  void _showPrinterActions(
    BuildContext context,
    WidgetRef ref,
    PrinterDevice printer,
  ) {
    final controller = ref.read(printerControllerProvider.notifier);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('打印测试页'),
                onTap: () {
                  Navigator.pop(context);
                  _printTest(context, controller, printer);
                },
              ),
              ListTile(
                leading: const Icon(Icons.star_rounded),
                title: const Text('设为默认'),
                onTap: () {
                  Navigator.pop(context);
                  if (printer.online) {
                    controller.setDefault(printer.id);
                  } else {
                    _toast(context, '打印机离线，无法设为默认');
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.tune_rounded),
                title: const Text('调整偏好'),
                onTap: () {
                  Navigator.pop(context);
                  _toast(context, '${printer.name} 偏好将在设备详情页配置');
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded),
                title: const Text('移除'),
                onTap: () {
                  Navigator.pop(context);
                  _toast(context, '移除设备需要二次确认');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _pickPaper(
    BuildContext context,
    PrinterController controller,
    String selected,
  ) {
    _showPickSheet<String>(
      context: context,
      title: '默认纸张',
      values: const ['4×6 in', '100×150 mm', 'A4', 'A6', 'Letter'],
      selected: selected,
      onSelected: controller.setDefaultPaper,
    );
  }

  void _pickCopies(
    BuildContext context,
    PrinterController controller,
    int selected,
  ) {
    _showPickSheet<int>(
      context: context,
      title: '默认打印份数',
      values: const [1, 2, 3, 4],
      selected: selected,
      labelFor: (value) => '$value 张',
      onSelected: controller.setDefaultCopies,
    );
  }

  void _showPickSheet<T>({
    required BuildContext context,
    required String title,
    required List<T> values,
    required T selected,
    required ValueChanged<T> onSelected,
    String Function(T value)? labelFor,
  }) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                for (final value in values)
                  ListTile(
                    title: Text(labelFor?.call(value) ?? '$value'),
                    trailing: value == selected
                        ? const Icon(
                            Icons.check_rounded,
                            color: AppColors.primary,
                          )
                        : null,
                    onTap: () {
                      onSelected(value);
                      Navigator.pop(context);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DefaultPrinterHero extends StatelessWidget {
  const _DefaultPrinterHero({required this.printer, required this.onTest});

  final PrinterDevice printer;
  final VoidCallback onTest;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE0F7FA), Color(0xFFFFFFFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const StatusPill(
                label: '默认打印机',
                color: Color(0xFF06B6D4),
                icon: Icons.star_rounded,
              ),
              const Spacer(),
              StatusPill(
                label: printer.online ? '在线' : '离线',
                color: printer.online ? AppColors.success : AppColors.ink500,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.print_rounded,
                color: Color(0xFF06B6D4),
                size: 34,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      printer.name,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${printer.model} · ${printer.paperSize} · ${printer.connection.label}',
                      style: const TextStyle(color: AppColors.ink500),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onTest,
                  icon: const Icon(Icons.description_outlined, size: 17),
                  label: const Text('打印测试页'),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.refresh_rounded, size: 17),
                label: const Text('重连'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.ink900,
        fontSize: 15,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _AddPrinterTile extends StatelessWidget {
  const _AddPrinterTile({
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
                  style: const TextStyle(fontWeight: FontWeight.w800),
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

class _PrinterCard extends StatelessWidget {
  const _PrinterCard({
    required this.printer,
    required this.onSetDefault,
    required this.onTap,
  });

  final PrinterDevice printer;
  final VoidCallback onSetDefault;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            printer.connection == PrinterConnection.bluetooth
                ? Icons.bluetooth_rounded
                : Icons.print_rounded,
            color: printer.isDefault
                ? const Color(0xFF06B6D4)
                : AppColors.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        printer.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                    if (printer.isDefault) ...[
                      const SizedBox(width: 6),
                      const StatusPill(label: '默认', color: Color(0xFF06B6D4)),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${printer.model} · ${printer.connection.label} · ${printer.paperSize}',
                  style: const TextStyle(color: AppColors.ink500, fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  printer.online ? '在线' : '离线',
                  style: TextStyle(
                    color: printer.online
                        ? AppColors.success
                        : AppColors.ink400,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          if (!printer.isDefault)
            IconButton(
              onPressed: onSetDefault,
              icon: const Icon(Icons.star_border_rounded),
            ),
        ],
      ),
    );
  }
}

class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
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
