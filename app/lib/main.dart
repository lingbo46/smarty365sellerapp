import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const Smarty365App());
}

// ---------- Design Tokens ----------

class AppColors {
  static const primary = Color(0xFF2563EB);
  static const primaryDark = Color(0xFF1D4ED8);
  static const primaryLight = Color(0xFF3B82F6);
  static const accent = Color(0xFF8B5CF6);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);

  static const background = Color(0xFFF6F8FB);
  static const surface = Colors.white;
  static const surfaceTint = Color(0xFFF1F5F9);

  static const ink900 = Color(0xFF0F172A);
  static const ink800 = Color(0xFF1E293B);
  static const ink700 = Color(0xFF334155);
  static const ink600 = Color(0xFF475569);
  static const ink500 = Color(0xFF64748B);
  static const ink400 = Color(0xFF94A3B8);
  static const ink300 = Color(0xFFCBD5E1);
  static const ink200 = Color(0xFFE2E8F0);
  static const ink100 = Color(0xFFF1F5F9);

  static const border = Color(0xFFE6EAF2);
}

class AppShadows {
  static const soft = [
    BoxShadow(color: Color(0x0F0F172A), blurRadius: 14, offset: Offset(0, 4)),
  ];
  static const card = [
    BoxShadow(color: Color(0x0A0F172A), blurRadius: 18, offset: Offset(0, 6)),
  ];
  static const hero = [
    BoxShadow(color: Color(0x332563EB), blurRadius: 32, offset: Offset(0, 14)),
  ];
}

class Smarty365App extends StatelessWidget {
  const Smarty365App({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smarty365',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.accent,
          tertiary: AppColors.success,
          surface: AppColors.surface,
          surfaceContainerHighest: AppColors.surfaceTint,
        ),
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Roboto',
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            color: AppColors.ink900,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
          titleLarge: TextStyle(
            color: AppColors.ink900,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
          titleMedium: TextStyle(
            color: AppColors.ink900,
            fontWeight: FontWeight.w700,
          ),
          bodyLarge: TextStyle(color: AppColors.ink800),
          bodyMedium: TextStyle(color: AppColors.ink700),
        ),
        cardTheme: const CardThemeData(
          color: AppColors.surface,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: AppColors.ink800),
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarIconBrightness: Brightness.dark,
            statusBarColor: Colors.transparent,
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: AppColors.primary.withValues(alpha: 0.12),
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          height: 68,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 11.5,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.primary : AppColors.ink500,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              size: 22,
              color: selected ? AppColors.primary : AppColors.ink500,
            );
          }),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          hintStyle: const TextStyle(color: AppColors.ink400),
          labelStyle: const TextStyle(color: AppColors.ink600),
          prefixIconColor: AppColors.ink500,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.ink800,
            side: const BorderSide(color: AppColors.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        dividerTheme: const DividerThemeData(
          color: AppColors.ink200,
          thickness: 1,
          space: 24,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.ink900,
          contentTextStyle: const TextStyle(color: Colors.white),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _signedIn = false;

  @override
  Widget build(BuildContext context) {
    if (_signedIn) {
      return const AppShell();
    }
    return LoginScreen(onSignedIn: () => setState(() => _signedIn = true));
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.onSignedIn});

  final VoidCallback onSignedIn;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEEF4FF), Color(0xFFF6F8FB), Color(0xFFFDF4FF)],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),
                    Image.asset(
                      'assets/images/logo.png',
                      height: 52,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      '客户移动工作台',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.ink800,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      '扫码、下单、打印、查件，一切从这里开始',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.ink500, fontSize: 13),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: AppShadows.card,
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _LoginTabBar(
                            tab: _tab,
                            onChanged: (i) => setState(() => _tab = i),
                          ),
                          const SizedBox(height: 18),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 220),
                            switchInCurve: Curves.easeOut,
                            switchOutCurve: Curves.easeIn,
                            transitionBuilder: (child, animation) =>
                                FadeTransition(
                                  opacity: animation,
                                  child: SizeTransition(
                                    sizeFactor: animation,
                                    child: child,
                                  ),
                                ),
                            child: _tab == 0
                                ? _PasswordForm(
                                    key: const ValueKey('pwd'),
                                    onForgot: () =>
                                        _showForgotPassword(context),
                                  )
                                : const _SmsForm(key: ValueKey('sms')),
                          ),
                          const SizedBox(height: 18),
                          FilledButton(
                            onPressed: _tab == 0 ? widget.onSignedIn : null,
                            style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(52),
                              backgroundColor: AppColors.primary,
                              disabledBackgroundColor: AppColors.primary
                                  .withValues(alpha: 0.4),
                              disabledForegroundColor: Colors.white,
                            ),
                            child: Text(
                              _tab == 0 ? '登 录' : '验证码登录（敬请期待）',
                              style: const TextStyle(
                                fontSize: 15,
                                letterSpacing: 1,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        const Expanded(child: Divider(color: AppColors.ink200)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '其他登录方式',
                            style: TextStyle(
                              color: AppColors.ink400,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const Expanded(child: Divider(color: AppColors.ink200)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _AltLoginButton(
                          icon: Icons.fingerprint_rounded,
                          label: 'Face ID',
                          onTap: widget.onSignedIn,
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      '继续使用即表示同意《服务条款》和《隐私政策》',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.ink400, fontSize: 11.5),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showForgotPassword(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          8,
          24,
          MediaQuery.of(context).viewInsets.bottom + 28,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 56,
              height: 56,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.lock_reset_rounded,
                size: 28,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              '找回密码',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.ink900,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              '输入注册邮箱，我们会发送重置链接到您的邮箱',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.ink500),
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: '邮箱',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                showToast(context, '重置链接已发送（mock）');
              },
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('发送重置链接'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginTabBar extends StatelessWidget {
  const _LoginTabBar({required this.tab, required this.onChanged});
  final int tab;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          for (var i = 0; i < 2; i++)
            Expanded(
              child: _LoginTabItem(
                label: i == 0 ? '账号密码' : '短信验证码',
                active: tab == i,
                onTap: () => onChanged(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _LoginTabItem extends StatelessWidget {
  const _LoginTabItem({
    required this.label,
    required this.active,
    required this.onTap,
  });
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: active ? AppShadows.soft : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? AppColors.ink900 : AppColors.ink500,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            fontSize: 13.5,
          ),
        ),
      ),
    );
  }
}

class _PasswordForm extends StatelessWidget {
  const _PasswordForm({super.key, required this.onForgot});
  final VoidCallback onForgot;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const TextField(
          decoration: InputDecoration(
            labelText: '邮箱 / 用户名 / 手机号',
            prefixIcon: Icon(Icons.person_outline_rounded),
          ),
        ),
        const SizedBox(height: 12),
        const TextField(
          obscureText: true,
          decoration: InputDecoration(
            labelText: '密码',
            prefixIcon: Icon(Icons.lock_outline_rounded),
            suffixIcon: Icon(Icons.visibility_off_outlined),
          ),
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: onForgot,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              '忘记密码？',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}

class _SmsForm extends StatelessWidget {
  const _SmsForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          enabled: false,
          decoration: InputDecoration(
            labelText: '手机号',
            prefixIcon: Container(
              width: 56,
              alignment: Alignment.center,
              child: const Text(
                '+86',
                style: TextStyle(
                  color: AppColors.ink600,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(minWidth: 56),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Expanded(
              child: TextField(
                enabled: false,
                decoration: InputDecoration(
                  labelText: '6 位验证码',
                  prefixIcon: Icon(Icons.sms_outlined),
                ),
              ),
            ),
            const SizedBox(width: 10),
            OutlinedButton(
              onPressed: null,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(108, 56),
                padding: EdgeInsets.zero,
              ),
              child: const Text('获取验证码'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.schedule_rounded,
                  color: AppColors.warning,
                  size: 13,
                ),
                SizedBox(width: 5),
                Text(
                  '短信验证码登录敬请期待',
                  style: TextStyle(
                    color: AppColors.warning,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AltLoginButton extends StatelessWidget {
  const _AltLoginButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: AppColors.primary, size: 22),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.ink800,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  late final List<Widget> _pages = [
    const WorkbenchScreen(),
    const ShipmentScreen(),
    const CopilotScreen(),
    const ServiceScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.ink200, width: 1)),
        ),
        child: SafeArea(
          top: false,
          child: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (index) => setState(() => _index = index),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard_rounded),
                label: '工作台',
              ),
              NavigationDestination(
                icon: Icon(Icons.local_shipping_outlined),
                selectedIcon: Icon(Icons.local_shipping_rounded),
                label: '寄件',
              ),
              NavigationDestination(
                icon: Icon(Icons.auto_awesome_outlined),
                selectedIcon: Icon(Icons.auto_awesome_rounded),
                label: 'Copilot',
              ),
              NavigationDestination(
                icon: Icon(Icons.business_center_outlined),
                selectedIcon: Icon(Icons.business_center_rounded),
                label: '服务',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: '我的',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WorkbenchScreen extends StatelessWidget {
  const WorkbenchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final features = <Feature>[
      Feature(
        '新建寄件',
        '创建草稿并查询报价',
        Icons.add_box_outlined,
        FeaturePage.createShipment,
        const Color(0xFF2563EB),
      ),
      Feature(
        '店铺订单',
        'Shopify 等渠道订单',
        Icons.storefront_rounded,
        FeaturePage.storeOrders,
        const Color(0xFF8B5CF6),
      ),
      Feature(
        '售后',
        '查询、创建和回复 Ticket',
        Icons.support_agent_rounded,
        FeaturePage.tickets,
        const Color(0xFFEC4899),
      ),
      Feature(
        '查询报价',
        '国家、邮编、重量和尺寸',
        Icons.request_quote_rounded,
        FeaturePage.quotes,
        const Color(0xFFF59E0B),
      ),
      Feature(
        '地址管理',
        '常用收发地址簿',
        Icons.contacts_rounded,
        FeaturePage.addressBook,
        const Color(0xFF10B981),
      ),
    ];

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF0F1B3D),
        body: Column(
          children: [
            const _WorkbenchHeader(),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 24,
                      offset: const Offset(0, -8),
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                  children: [
                    const Text(
                      '工作台',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink900,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _DashboardCard(),
                    const SizedBox(height: 22),
                    const _WorkbenchSectionHeader(title: '工作按钮'),
                    const SizedBox(height: 12),
                    _WorkButtonGrid(features: features),
                    const SizedBox(height: 22),
                    const _WorkbenchSectionHeader(title: '最近动态'),
                    const SizedBox(height: 12),
                    const ActivityFeed(
                      items: [
                        ActivityItem(
                          icon: Icons.local_shipping_rounded,
                          title: 'S365000128 已生成面单',
                          subtitle: 'Carrier A Express',
                          timeAgo: '2 分钟前',
                          tone: StatusTone.blue,
                        ),
                        ActivityItem(
                          icon: Icons.inventory_2_rounded,
                          title: 'RET202605280001 可取件',
                          subtitle: '取件码 123456',
                          timeAgo: '今天',
                          tone: StatusTone.green,
                        ),
                        ActivityItem(
                          icon: Icons.receipt_long_rounded,
                          title: 'INV-202605-001 已开票',
                          subtitle: 'EUR 128.50',
                          timeAgo: '昨天',
                          tone: StatusTone.orange,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkbenchHeader extends StatelessWidget {
  const _WorkbenchHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E2B5C), Color(0xFF152149), Color(0xFF0E1A3D)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0, 0.55, 1],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 16, 14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.18),
                  ),
                ),
                child: const Icon(
                  Icons.bolt_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Smarty365',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      '你好，Ling 👋',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              _HeaderCircleButton(
                icon: Icons.qr_code_scanner_rounded,
                onTap: () => showScanSheet(context),
              ),
              const SizedBox(width: 8),
              _HeaderCircleButton(
                icon: Icons.notifications_none_rounded,
                hasBadge: true,
                onTap: () => showToast(context, '3 条未读消息'),
              ),
              const SizedBox(width: 8),
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryLight, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                ),
                child: const Text(
                  'LB',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.3,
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

class _HeaderCircleButton extends StatelessWidget {
  const _HeaderCircleButton({
    required this.icon,
    required this.onTap,
    this.hasBadge = false,
  });
  final IconData icon;
  final VoidCallback onTap;
  final bool hasBadge;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: Colors.white.withValues(alpha: 0.12),
          shape: const CircleBorder(side: BorderSide(color: Color(0x33FFFFFF))),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 40,
              height: 40,
              child: Icon(icon, color: Colors.white, size: 19),
            ),
          ),
        ),
        if (hasBadge)
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: AppColors.danger,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF1E1B4B), width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.soft,
      ),
      child: const Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _DashboardStat(
                  label: '今日新建',
                  value: '12',
                  unit: '单',
                  icon: Icons.outbox_rounded,
                  tone: AppColors.primary,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _DashboardStat(
                  label: '系统状态',
                  value: '一切正常',
                  icon: Icons.check_circle_rounded,
                  tone: AppColors.success,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          _ActivityChart(),
        ],
      ),
    );
  }
}

class _DashboardStat extends StatelessWidget {
  const _DashboardStat({
    required this.label,
    required this.value,
    this.unit,
    required this.icon,
    required this.tone,
  });

  final String label;
  final String value;
  final String? unit;
  final IconData icon;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: tone, size: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (unit != null) ...[
                const SizedBox(width: 3),
                Text(
                  unit!,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _ActivityChart extends StatelessWidget {
  const _ActivityChart();

  @override
  Widget build(BuildContext context) {
    const heights = [0.45, 0.7, 0.55, 0.85, 0.6, 0.5, 0.3];
    const days = ['一', '二', '三', '四', '五', '六', '日'];
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  '本周寄件',
                  style: TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '本周',
                      style: TextStyle(
                        color: AppColors.ink700,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      Icons.expand_more_rounded,
                      size: 14,
                      color: AppColors.ink700,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '128',
                        style: TextStyle(
                          color: AppColors.ink900,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                          height: 1,
                        ),
                      ),
                      SizedBox(width: 3),
                      Text(
                        '单',
                        style: TextStyle(
                          color: AppColors.ink500,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.trending_up_rounded,
                        color: AppColors.success,
                        size: 11,
                      ),
                      SizedBox(width: 2),
                      Text(
                        '+12% vs 上周',
                        style: TextStyle(
                          color: AppColors.success,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: SizedBox(
                  height: 68,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      for (var i = 0; i < heights.length; i++)
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 14,
                              height: 52 * heights[i],
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primary.withValues(alpha: 0.7),
                                    AppColors.primary.withValues(alpha: 0.2),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              days[i],
                              style: const TextStyle(
                                fontSize: 9.5,
                                color: AppColors.ink500,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WorkbenchSectionHeader extends StatelessWidget {
  const _WorkbenchSectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.ink900,
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.accent],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.ink900,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _WorkButtonGrid extends StatelessWidget {
  const _WorkButtonGrid({required this.features});
  final List<Feature> features;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 10.0;
        final tileWidth = (constraints.maxWidth - spacing) / 2;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final f in features)
              SizedBox(
                width: tileWidth,
                child: _WorkButtonTile(feature: f),
              ),
          ],
        );
      },
    );
  }
}

class _WorkButtonTile extends StatelessWidget {
  const _WorkButtonTile({required this.feature});
  final Feature feature;

  @override
  Widget build(BuildContext context) {
    final badge = switch (feature.page) {
      FeaturePage.createShipment => '36 待发',
      FeaturePage.shipmentSearch => '扫码查',
      FeaturePage.storeOrders => '3 新单',
      FeaturePage.quotes => '查询',
      FeaturePage.tickets => '2 OPEN',
      FeaturePage.addressBook => '12 条',
      _ => '',
    };

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => openFeature(context, feature.page),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      feature.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: feature.accent.withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(feature.icon, color: feature.accent, size: 16),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (badge.isNotEmpty)
                Text(
                  badge,
                  style: TextStyle(
                    color: feature.accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                )
              else
                Text(
                  feature.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

enum ShipmentStatus { ready, inTransit, delivered, returned, problem }

extension ShipmentStatusX on ShipmentStatus {
  String get label => switch (this) {
    ShipmentStatus.ready => '待发货',
    ShipmentStatus.inTransit => '运输中',
    ShipmentStatus.delivered => '已签收',
    ShipmentStatus.returned => '已退回',
    ShipmentStatus.problem => '异常',
  };
  Color get color => switch (this) {
    ShipmentStatus.ready => const Color(0xFF8B5CF6),
    ShipmentStatus.inTransit => const Color(0xFFFBC02D),
    ShipmentStatus.delivered => AppColors.success,
    ShipmentStatus.returned => AppColors.ink500,
    ShipmentStatus.problem => AppColors.danger,
  };
  IconData get icon => switch (this) {
    ShipmentStatus.ready => Icons.inventory_2_rounded,
    ShipmentStatus.inTransit => Icons.local_shipping_rounded,
    ShipmentStatus.delivered => Icons.check_circle_rounded,
    ShipmentStatus.returned => Icons.undo_rounded,
    ShipmentStatus.problem => Icons.error_outline_rounded,
  };
}

class Shipment {
  const Shipment({
    required this.ref,
    required this.trackingNumber,
    required this.date,
    required this.recipientName,
    required this.recipientCity,
    required this.recipientCountry,
    required this.carrier,
    required this.service,
    required this.weight,
    required this.status,
    required this.channel,
    required this.freight,
    required this.fuelTax,
    required this.ht,
    required this.tva,
    required this.ttc,
    required this.senderAddress,
    required this.recipientAddress,
    required this.tracking,
  });

  final String ref;
  final String trackingNumber;
  final String date;
  final String recipientName;
  final String recipientCity;
  final String recipientCountry;
  final Carrier carrier;
  final String service;
  final double weight;
  final ShipmentStatus status;
  final ShopChannel? channel;

  final double freight;
  final double fuelTax;
  final double ht;
  final double tva;
  final double ttc;

  final String senderAddress;
  final String recipientAddress;
  final List<TicketTrackingEvent> tracking;

  String get senderCountry => 'FR';
  String get countryPathLabel => '$senderCountry → $recipientCountry';
}

const Map<Carrier, List<String>> _kShipmentServiceCatalog = {
  Carrier.chronopost: [
    'Chronopost SML Classic',
    'Chronopost Express International SML',
    'Chrono Relais 13H SML',
    'Chrono 2Shop Retour SML',
    'Chronopost SML 13',
    'Chronopost 2Shop Europe SML',
    'Chrono 2Shop Direct SML',
  ],
  Carrier.mondialRelay: [
    'Mondial Relay SML L',
    'Mondial Relay Point Relais SML',
    'Mondial Relay Domicile Europe SML',
  ],
  Carrier.colissimo: [
    'Colissimo sans signature SML',
    'Colissimo avec signature SML',
    'Colissimo Expert International SML',
  ],
  Carrier.gls: [
    'GLS FDS TRACK SML',
    'GLS Business Parcel SML',
    'GLS EuroBusiness SML',
  ],
  Carrier.dpd: ['DPD Classic SML', 'DPD Predict SML'],
  Carrier.fedex: [
    'FedEx International Priority SML',
    'FedEx International Economy SML',
  ],
  Carrier.ups: ['UPS Standard SML', 'UPS Express Saver SML'],
};

const List<Shipment> _kShipments = [
  Shipment(
    ref: '#51460',
    trackingNumber: 'ZWLMBK7D',
    date: '2026-06-10',
    recipientName: 'Iodoe ROESTEL',
    recipientCity: 'jembke',
    recipientCountry: 'DE',
    carrier: Carrier.gls,
    service: 'GLS FDS TRACK SML',
    weight: 1.59,
    status: ShipmentStatus.inTransit,
    channel: ShopChannel.shopify,
    freight: 12.30,
    fuelTax: 0.86,
    ht: 13.16,
    tva: 2.63,
    ttc: 15.79,
    senderAddress:
        'ORAIJE\nORAIJE\n8 rue de la haie coq, LOT 96\n93300 Aubervilliers FR\n0148340955\nbonjour@oraije.com',
    recipientAddress:
        'Iodoe ROESTEL\nHauptstraße 61\n61\n38477 jembke DE\n+491721851501\nlodoe146@gmail.com',
    tracking: [
      TicketTrackingEvent(
        time: '10/06/2026 18:44:21',
        message: 'FR AULNAY SOUS BOIS · 包裹已交付 GLS',
        isLatest: true,
      ),
      TicketTrackingEvent(
        time: '10/06/2026 18:42:38',
        message: 'FR AULNAY SOUS BOIS · 包裹已离开分拨中心',
      ),
      TicketTrackingEvent(
        time: '10/06/2026 17:24:18',
        message: '包裹到达 Smarty365 仓库',
      ),
      TicketTrackingEvent(
        time: '10/06/2026 14:09:35',
        message: 'FR AULNAY SOUS BOIS · 数据已录入 GLS 系统',
      ),
    ],
  ),
  Shipment(
    ref: '#51126',
    trackingNumber: '72845596',
    date: '2026-06-11',
    recipientName: 'Demare Valerie',
    recipientCity: 'Reims',
    recipientCountry: 'FR',
    carrier: Carrier.mondialRelay,
    service: 'Mondial Relay SML L',
    weight: 1.94,
    status: ShipmentStatus.ready,
    channel: ShopChannel.shopify,
    freight: 3.40,
    fuelTax: 0.20,
    ht: 3.60,
    tva: 0.72,
    ttc: 4.32,
    senderAddress: 'ORAIJE',
    recipientAddress: 'Demare Valerie\nReims FR',
    tracking: [],
  ),
  Shipment(
    ref: '#51122',
    trackingNumber: '72845587',
    date: '2026-06-11',
    recipientName: 'MARTIN Fabienne',
    recipientCity: 'Loriol-du-Comtat',
    recipientCountry: 'FR',
    carrier: Carrier.mondialRelay,
    service: 'Mondial Relay SML L',
    weight: 0.85,
    status: ShipmentStatus.ready,
    channel: ShopChannel.shopify,
    freight: 3.40,
    fuelTax: 0.20,
    ht: 3.60,
    tva: 0.72,
    ttc: 4.32,
    senderAddress: 'ORAIJE',
    recipientAddress: 'MARTIN Fabienne\nLoriol-du-Comtat FR',
    tracking: [],
  ),
  Shipment(
    ref: '#51473',
    trackingNumber: 'XR641988713TS',
    date: '2026-06-11',
    recipientName: 'MAITRE LUCILE',
    recipientCity: 'Rennes',
    recipientCountry: 'FR',
    carrier: Carrier.chronopost,
    service: 'Chrono 2Shop Direct SML',
    weight: 1.22,
    status: ShipmentStatus.ready,
    channel: ShopChannel.shopify,
    freight: 4.09,
    fuelTax: 0.25,
    ht: 4.34,
    tva: 0.87,
    ttc: 5.21,
    senderAddress: 'ORAIJE',
    recipientAddress: 'MAITRE LUCILE\nRennes FR',
    tracking: [],
  ),
  Shipment(
    ref: '#51472',
    trackingNumber: '6C20971492000',
    date: '2026-06-11',
    recipientName: 'LY Esther',
    recipientCity: 'Paris',
    recipientCountry: 'FR',
    carrier: Carrier.colissimo,
    service: 'Colissimo avec signature SML',
    weight: 1.13,
    status: ShipmentStatus.ready,
    channel: ShopChannel.shopify,
    freight: 7.43,
    fuelTax: 0.45,
    ht: 7.88,
    tva: 1.58,
    ttc: 9.46,
    senderAddress: 'ORAIJE',
    recipientAddress: 'LY Esther\nParis FR',
    tracking: [],
  ),
  Shipment(
    ref: '#51418',
    trackingNumber: '72809873',
    date: '2026-06-10',
    recipientName: 'REZKI ghania',
    recipientCity: 'ST OUEN L AUMONE',
    recipientCountry: 'FR',
    carrier: Carrier.mondialRelay,
    service: 'Mondial Relay SML L',
    weight: 0.72,
    status: ShipmentStatus.inTransit,
    channel: ShopChannel.shopify,
    freight: 3.40,
    fuelTax: 0.20,
    ht: 3.60,
    tva: 0.72,
    ttc: 4.32,
    senderAddress: 'ORAIJE',
    recipientAddress: 'REZKI ghania\nST OUEN L AUMONE FR',
    tracking: [
      TicketTrackingEvent(
        time: '10/06/2026 09:12',
        message: '包裹已揽收',
        isLatest: true,
      ),
    ],
  ),
  Shipment(
    ref: '#51409',
    trackingNumber: 'XR641134003TS',
    date: '2026-06-09',
    recipientName: 'Angelini Claire',
    recipientCity: 'Aix-les-Bains',
    recipientCountry: 'FR',
    carrier: Carrier.chronopost,
    service: 'Chrono 2Shop Direct SML',
    weight: 0.93,
    status: ShipmentStatus.delivered,
    channel: ShopChannel.shopify,
    freight: 4.09,
    fuelTax: 0.25,
    ht: 4.34,
    tva: 0.87,
    ttc: 5.21,
    senderAddress: 'ORAIJE',
    recipientAddress: 'Angelini Claire\nAix-les-Bains FR',
    tracking: [],
  ),
  Shipment(
    ref: '#51257',
    trackingNumber: '—',
    date: '2026-06-08',
    recipientName: 'Pascale BERNARD',
    recipientCity: 'Marseille',
    recipientCountry: 'FR',
    carrier: Carrier.chronopost,
    service: 'Chrono 2Shop Direct SML',
    weight: 1.40,
    status: ShipmentStatus.problem,
    channel: ShopChannel.shopify,
    freight: 4.09,
    fuelTax: 0.25,
    ht: 4.34,
    tva: 0.87,
    ttc: 5.21,
    senderAddress: 'ORAIJE',
    recipientAddress: 'Pascale BERNARD\nMarseille FR',
    tracking: [
      TicketTrackingEvent(
        time: '08/06/2026 12:33',
        message: '取件点已关闭，包裹返回中转',
        isLatest: true,
      ),
    ],
  ),
];

class ShipmentScreen extends StatefulWidget {
  const ShipmentScreen({super.key});

  @override
  State<ShipmentScreen> createState() => _ShipmentScreenState();
}

class _ShipmentScreenState extends State<ShipmentScreen> {
  ShipmentStatus? _filter;
  String _query = '';

  // 更多筛选
  Carrier? _carrierFilter;
  String? _serviceFilter;
  String? _fromCountryFilter;
  String? _toCountryFilter;

  int get _activeAdvancedCount {
    var n = 0;
    if (_carrierFilter != null) n++;
    if (_serviceFilter != null) n++;
    if (_fromCountryFilter != null) n++;
    if (_toCountryFilter != null) n++;
    return n;
  }

  List<String> get _activeAdvancedLabels {
    return [
      ?_carrierFilter?.label,
      ?_serviceFilter,
      ?(_fromCountryFilter == null ? null : '寄件 $_fromCountryFilter'),
      ?(_toCountryFilter == null ? null : '收件 $_toCountryFilter'),
    ];
  }

  void _clearAdvanced() {
    setState(() {
      _carrierFilter = null;
      _serviceFilter = null;
      _fromCountryFilter = null;
      _toCountryFilter = null;
    });
  }

  List<Shipment> get _filtered {
    return _kShipments.where((s) {
      if (_filter != null && s.status != _filter) return false;
      if (_carrierFilter != null && s.carrier != _carrierFilter) {
        return false;
      }
      if (_serviceFilter != null && s.service != _serviceFilter) {
        return false;
      }
      if (_toCountryFilter != null && s.recipientCountry != _toCountryFilter) {
        return false;
      }
      if (_fromCountryFilter != null && s.senderCountry != _fromCountryFilter) {
        return false;
      }
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return s.ref.toLowerCase().contains(q) ||
          s.trackingNumber.toLowerCase().contains(q) ||
          s.recipientName.toLowerCase().contains(q) ||
          s.recipientCity.toLowerCase().contains(q) ||
          s.service.toLowerCase().contains(q) ||
          s.carrier.label.toLowerCase().contains(q);
    }).toList();
  }

  int _count(ShipmentStatus? s) => s == null
      ? _kShipments.length
      : _kShipments.where((x) => x.status == s).length;

  Future<void> _openAdvancedFilter() async {
    final result = await showModalBottomSheet<_ShipmentFilters>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: _ShipmentFilterSheet(
          initial: _ShipmentFilters(
            carrier: _carrierFilter,
            service: _serviceFilter,
            fromCountry: _fromCountryFilter,
            toCountry: _toCountryFilter,
          ),
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() {
      _carrierFilter = result.carrier;
      _serviceFilter = result.service;
      _fromCountryFilter = result.fromCountry;
      _toCountryFilter = result.toCountry;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tabs = <(ShipmentStatus?, String)>[
      (null, '全部'),
      (ShipmentStatus.ready, '待发货'),
      (ShipmentStatus.inTransit, '运输中'),
      (ShipmentStatus.delivered, '已签收'),
      (ShipmentStatus.problem, '异常'),
    ];

    return AppPage(
      title: '寄件',
      subtitle: '所有运单和物流追踪',
      action: IconButton(
        tooltip: '新建寄件',
        icon: const Icon(Icons.add_box_outlined),
        onPressed: () => openFeature(context, FeaturePage.createShipment),
      ),
      child: Column(
        children: [
          // Stat cards
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: _ShipmentStatCard(
                    label: '本周',
                    value: '271',
                    unit: '单',
                    active: true,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 4,
                  child: _ShipmentStatCard(
                    label: '本月',
                    value: '621',
                    unit: '单',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 5,
                  child: _ShipmentStatCard(
                    label: '本年',
                    value: '11.6k',
                    unit: '单',
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: const InputDecoration(
                      hintText: '搜索运单号 / 收件人 / 城市',
                      prefixIcon: Icon(Icons.search_rounded),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _ShipmentAdvancedFilterButton(
                  activeCount: _activeAdvancedCount,
                  onTap: _openAdvancedFilter,
                ),
                const SizedBox(width: 8),
                Material(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => showToast(context, '已扫描到 ZWLMBK7D'),
                    child: const SizedBox(
                      width: 48,
                      height: 48,
                      child: Icon(
                        Icons.qr_code_scanner_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: tabs.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final (s, l) = tabs[i];
                return _TicketFilterChip(
                  label: '$l · ${_count(s)}',
                  active: _filter == s,
                  onTap: () => setState(() => _filter = s),
                );
              },
            ),
          ),
          if (_activeAdvancedCount > 0) ...[
            const SizedBox(height: 8),
            _ShipmentActiveFiltersBar(
              labels: _activeAdvancedLabels,
              onClear: _clearAdvanced,
            ),
          ],
          const SizedBox(height: 10),
          Expanded(
            child: _filtered.isEmpty
                ? const _TicketEmpty()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: _filtered.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, i) => _ShipmentRow(
                      shipment: _filtered[i],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              ShipmentDetailScreen(shipment: _filtered[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ShipmentFilters {
  const _ShipmentFilters({
    this.carrier,
    this.service,
    this.fromCountry,
    this.toCountry,
  });

  final Carrier? carrier;
  final String? service;
  final String? fromCountry;
  final String? toCountry;
}

class _ShipmentAdvancedFilterButton extends StatelessWidget {
  const _ShipmentAdvancedFilterButton({
    required this.activeCount,
    required this.onTap,
  });

  final int activeCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = activeCount > 0;
    return Material(
      color: active ? AppColors.primary.withValues(alpha: 0.1) : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: active
                  ? AppColors.primary.withValues(alpha: 0.38)
                  : AppColors.border,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                Icons.tune_rounded,
                color: active ? AppColors.primary : AppColors.ink600,
                size: 20,
              ),
              if (active)
                Positioned(
                  right: -9,
                  top: -9,
                  child: Container(
                    constraints: const BoxConstraints(
                      minWidth: 17,
                      minHeight: 17,
                    ),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Text(
                      '$activeCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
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

class _ShipmentActiveFiltersBar extends StatelessWidget {
  const _ShipmentActiveFiltersBar({
    required this.labels,
    required this.onClear,
  });

  final List<String> labels;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          for (final label in labels) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.16),
                ),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 6),
          ],
          TextButton.icon(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onClear,
            icon: const Icon(Icons.close_rounded, size: 14),
            label: const Text('清除', style: TextStyle(fontSize: 11.5)),
          ),
        ],
      ),
    );
  }
}

class _ShipmentFilterSheet extends StatefulWidget {
  const _ShipmentFilterSheet({required this.initial});

  final _ShipmentFilters initial;

  @override
  State<_ShipmentFilterSheet> createState() => _ShipmentFilterSheetState();
}

class _ShipmentFilterSheetState extends State<_ShipmentFilterSheet> {
  late Carrier? _carrier = widget.initial.carrier;
  late String? _service = widget.initial.service;
  late String? _fromCountry = widget.initial.fromCountry;
  late String? _toCountry = widget.initial.toCountry;

  List<Carrier> get _carrierOptions {
    final items = <Carrier>{};
    for (final shipment in _kShipments) {
      items.add(shipment.carrier);
    }
    return items.toList()..sort((a, b) => a.label.compareTo(b.label));
  }

  List<String> _serviceOptionsFor(Carrier? carrier) {
    final items = <String>[];
    void addService(String service) {
      if (!items.contains(service)) items.add(service);
    }

    if (carrier != null) {
      for (final service in _kShipmentServiceCatalog[carrier] ?? const []) {
        addService(service);
      }
      for (final shipment in _kShipments) {
        if (shipment.carrier == carrier) addService(shipment.service);
      }
      return items;
    }

    for (final services in _kShipmentServiceCatalog.values) {
      for (final service in services) {
        addService(service);
      }
    }
    for (final shipment in _kShipments) {
      addService(shipment.service);
    }
    return items;
  }

  List<String> get _serviceOptions => _serviceOptionsFor(_carrier);

  void _setCarrier(Carrier? carrier) {
    setState(() {
      _carrier = carrier;
      if (_service != null && !_serviceOptionsFor(carrier).contains(_service)) {
        _service = null;
      }
    });
  }

  List<String> get _fromCountryOptions {
    final items = <String>{};
    for (final shipment in _kShipments) {
      items.add(shipment.senderCountry);
    }
    return items.toList()..sort();
  }

  List<String> get _toCountryOptions {
    final items = <String>{};
    for (final shipment in _kShipments) {
      items.add(shipment.recipientCountry);
    }
    return items.toList()..sort();
  }

  int get _previewCount {
    return _kShipments.where((shipment) {
      if (_carrier != null && shipment.carrier != _carrier) return false;
      if (_service != null && shipment.service != _service) return false;
      if (_fromCountry != null && shipment.senderCountry != _fromCountry) {
        return false;
      }
      if (_toCountry != null && shipment.recipientCountry != _toCountry) {
        return false;
      }
      return true;
    }).length;
  }

  bool get _hasFilter =>
      _carrier != null ||
      _service != null ||
      _fromCountry != null ||
      _toCountry != null;

  void _reset() {
    setState(() {
      _carrier = null;
      _service = null;
      _fromCountry = null;
      _toCountry = null;
    });
  }

  void _apply() {
    Navigator.pop(
      context,
      _ShipmentFilters(
        carrier: _carrier,
        service: _service,
        fromCountry: _fromCountry,
        toCountry: _toCountry,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.82,
        ),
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
                    onPressed: _hasFilter ? _reset : null,
                    child: const Text('重置'),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 12),
                  children: [
                    _ShipmentFilterSection(
                      title: '服务商',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _ShipmentOptionChip(
                            label: '全部',
                            selected: _carrier == null,
                            onTap: () => _setCarrier(null),
                          ),
                          for (final carrier in _carrierOptions)
                            _ShipmentCarrierOptionChip(
                              carrier: carrier,
                              selected: _carrier == carrier,
                              onTap: () => _setCarrier(carrier),
                            ),
                        ],
                      ),
                    ),
                    _ShipmentFilterSection(
                      title: '路线服务',
                      child: _ShipmentServiceDropdown(
                        value: _service,
                        options: _serviceOptions,
                        carrier: _carrier,
                        onChanged: (value) => setState(() => _service = value),
                      ),
                    ),
                    _ShipmentFilterSection(
                      title: '收寄件国家',
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _ShipmentCountryChips(
                            label: '寄件',
                            value: _fromCountry,
                            options: _fromCountryOptions,
                            onChanged: (value) =>
                                setState(() => _fromCountry = value),
                          ),
                          const SizedBox(height: 10),
                          _ShipmentCountryChips(
                            label: '收件',
                            value: _toCountry,
                            options: _toCountryOptions,
                            onChanged: (value) =>
                                setState(() => _toCountry = value),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      child: const Text('清空'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _apply,
                      child: Text('应用筛选 · $_previewCount 单'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShipmentFilterSection extends StatelessWidget {
  const _ShipmentFilterSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.ink900,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _ShipmentServiceDropdown extends StatelessWidget {
  const _ShipmentServiceDropdown({
    required this.value,
    required this.options,
    required this.carrier,
    required this.onChanged,
  });

  final String? value;
  final List<String> options;
  final Carrier? carrier;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final safeValue = value != null && options.contains(value) ? value! : '';
    return DropdownButtonFormField<String>(
      initialValue: safeValue,
      isExpanded: true,
      icon: const Icon(Icons.expand_more_rounded),
      decoration: InputDecoration(
        labelText: '服务',
        prefixIcon: carrier == null
            ? const Icon(Icons.route_rounded)
            : Padding(
                padding: const EdgeInsets.all(12),
                child: BrandLogo(asset: carrier!.asset, height: 18),
              ),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
      items: [
        DropdownMenuItem<String>(
          value: '',
          child: Text(
            carrier == null ? '全部服务' : '全部 ${carrier!.label} 服务',
            overflow: TextOverflow.ellipsis,
          ),
        ),
        for (final option in options)
          DropdownMenuItem<String>(
            value: option,
            child: Text(option, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (selected) {
        onChanged(selected == null || selected.isEmpty ? null : selected);
      },
    );
  }
}

class _ShipmentCountryChips extends StatelessWidget {
  const _ShipmentCountryChips({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<String> options;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                _ShipmentOptionChip(
                  label: '全部',
                  selected: value == null,
                  compact: true,
                  onTap: () => onChanged(null),
                ),
                for (final option in options)
                  _ShipmentOptionChip(
                    label: option,
                    selected: value == option,
                    compact: true,
                    onTap: () => onChanged(option),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShipmentOptionChip extends StatelessWidget {
  const _ShipmentOptionChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 10 : 12,
            vertical: compact ? 7 : 9,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.ink700,
                  fontSize: compact ? 11.5 : 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShipmentCarrierOptionChip extends StatelessWidget {
  const _ShipmentCarrierOptionChip({
    required this.carrier,
    required this.selected,
    required this.onTap,
  });

  final Carrier carrier;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 19,
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: BrandLogo(asset: carrier.asset, height: 14),
              ),
              const SizedBox(width: 6),
              Text(
                carrier.label,
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.ink700,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShipmentStatCard extends StatelessWidget {
  const _ShipmentStatCard({
    required this.label,
    required this.value,
    required this.unit,
    this.active = false,
  });
  final String label;
  final String value;
  final String unit;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        gradient: active
            ? const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: active ? null : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: active ? null : Border.all(color: AppColors.border),
        boxShadow: active
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.32),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ]
            : AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.white70 : AppColors.ink500,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: active ? Colors.white : AppColors.ink900,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.6,
                  height: 1,
                ),
              ),
              const SizedBox(width: 2),
              Text(
                unit,
                style: TextStyle(
                  color: active ? Colors.white70 : AppColors.ink500,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShipmentRow extends StatelessWidget {
  const _ShipmentRow({required this.shipment, required this.onTap});
  final Shipment shipment;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = shipment;
    final color = s.status.color;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 22,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.ink200),
                    ),
                    child: BrandLogo(asset: s.carrier.asset, height: 14),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    s.ref,
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      letterSpacing: -0.2,
                    ),
                  ),
                  if (s.channel != null) ...[
                    const SizedBox(width: 6),
                    _ChannelBadge(channel: s.channel!, height: 18),
                  ],
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(s.status.icon, color: color, size: 11),
                        const SizedBox(width: 4),
                        Text(
                          s.status.label,
                          style: TextStyle(
                            color: color,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.person_pin_circle_outlined,
                    size: 14,
                    color: AppColors.ink500,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      s.recipientName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink800,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Text(
                    '${s.recipientCity} · ${s.countryPathLabel}',
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.confirmation_number_outlined,
                    size: 13,
                    color: AppColors.ink400,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      s.trackingNumber,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink600,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '${s.weight.toStringAsFixed(2)} kg',
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(height: 1, color: AppColors.ink100),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      s.service,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink700,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    s.date.substring(5),
                    style: const TextStyle(
                      color: AppColors.ink400,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CopilotScreen extends StatelessWidget {
  const CopilotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Copilot',
      subtitle: '移动优化版打印和发货校验',
      titleImageAsset: 'assets/images/smarty_copilot.png',
      titleImageHeight: 28,
      brandTint: const Color(0xFFF1EAFE),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LargeActionCard(
            icon: Icons.print_rounded,
            title: 'Print Pilot',
            subtitle: '扫描订单号，根据规则匹配服务并打印面单',
            buttonLabel: '开始扫描订单',
            tone: const Color(0xFF2563EB),
            onPressed: () => openFeature(context, FeaturePage.printPilot),
          ),
          const SizedBox(height: 12),
          LargeActionCard(
            icon: Icons.fact_check_rounded,
            title: 'Ship Pilot',
            subtitle: '扫描订单后逐件校验商品，全部完成后打印运单',
            buttonLabel: '开始发货校验',
            tone: const Color(0xFF8B5CF6),
            onPressed: () => openFeature(context, FeaturePage.shipPilot),
          ),
          const SizedBox(height: 22),
          const _SectionHeader(title: '今日 Copilot'),
          const SizedBox(height: 12),
          const ActivityFeed(
            items: [
              ActivityItem(
                icon: Icons.check_circle_rounded,
                title: '18 个订单已通过 Ship Pilot 校验',
                subtitle: '错扫 2 次，均已拦截',
                timeAgo: '5 分钟前',
                tone: StatusTone.green,
              ),
              ActivityItem(
                icon: Icons.print_rounded,
                title: '42 张面单通过 Print Pilot 打印',
                subtitle: '默认打印机 Warehouse Label Printer',
                timeAgo: '今天',
                tone: StatusTone.blue,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '服务',
      subtitle: '发票、退件和取件',
      brandTint: const Color(0xFFE3F7F4),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LargeActionCard(
            icon: Icons.receipt_long_rounded,
            title: '发票',
            subtitle: '查询、预览、转发和打印 PDF 发票',
            buttonLabel: '查看发票',
            tone: const Color(0xFF06B6D4),
            onPressed: () => openFeature(context, FeaturePage.invoices),
          ),
          const SizedBox(height: 12),
          LargeActionCard(
            icon: Icons.inventory_2_rounded,
            title: '退件包裹',
            subtitle: 'Locker 取件码与到件提醒',
            buttonLabel: '查看退件',
            tone: const Color(0xFF10B981),
            onPressed: () => openFeature(context, FeaturePage.returnPackages),
          ),
          const SizedBox(height: 12),
          LargeActionCard(
            icon: Icons.event_available_rounded,
            title: '取件服务',
            subtitle: '预约取件与车辆位置（功能预留）',
            buttonLabel: '预约取件',
            tone: const Color(0xFFEC4899),
            onPressed: () => openFeature(context, FeaturePage.pickupService),
          ),
          const SizedBox(height: 22),
          const _SectionHeader(title: '最近发票'),
          const SizedBox(height: 12),
          InvoiceTile(
            invoiceNo: 'INV-202605-001',
            amount: 'EUR 128.50',
            status: '已开票',
            statusTone: StatusTone.blue,
            onTap: () => openFeature(context, FeaturePage.invoiceDetail),
          ),
          const SizedBox(height: 10),
          InvoiceTile(
            invoiceNo: 'INV-202604-018',
            amount: 'EUR 96.20',
            status: '已支付',
            statusTone: StatusTone.green,
            onTap: () => openFeature(context, FeaturePage.invoiceDetail),
          ),
          const SizedBox(height: 22),
          const _SectionHeader(title: '退件待取'),
          const SizedBox(height: 12),
          const ActivityFeed(
            items: [
              ActivityItem(
                icon: Icons.inventory_2_rounded,
                title: 'RET202605280001 可在 Locker A 取件',
                subtitle: '取件码 123456',
                timeAgo: '18:00 前',
                tone: StatusTone.green,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  AppLanguage _language = AppLanguage.zhCN;
  UserProfile _profile = UserProfile(
    firstName: 'Customer',
    lastName: 'User',
    email: 'customer@example.com',
    phone: '',
    companyLogoAsset: null,
  );

  Future<void> _openProfile() async {
    final result = await Navigator.of(context).push<UserProfile>(
      MaterialPageRoute(builder: (_) => ProfileEditScreen(initial: _profile)),
    );
    if (!mounted || result == null) return;
    setState(() => _profile = result);
    showToast(context, '个人资料已更新');
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '我的',
      subtitle: '账号、安全、打印机和设备',
      brandTint: const Color(0xFFFEE9F1),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: _openProfile,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: AppShadows.hero,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        _profile.initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _profile.displayName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _profile.email,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const _SettingsGroupLabel(title: '安全与登录'),
          const SizedBox(height: 8),
          const _SettingsGroup(children: [_FaceIdSettingsTile()]),
          const SizedBox(height: 18),
          const _SettingsGroupLabel(title: '团队'),
          const SizedBox(height: 8),
          _SettingsGroup(
            children: [
              SettingsTile(
                icon: Icons.group_rounded,
                tone: const Color(0xFF6366F1),
                title: '用户管理',
                subtitle: '3 个成员 · 1 个待激活',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const UserManagementScreen(),
                  ),
                ),
              ),
              SettingsTile(
                icon: Icons.person_add_alt_1_rounded,
                tone: const Color(0xFF10B981),
                title: '邀请会计',
                subtitle: '只读访问发票和财务数据',
                onTap: () => showInviteAccountantSheet(context),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const _SettingsGroupLabel(title: '设备与偏好'),
          const SizedBox(height: 8),
          _SettingsGroup(
            children: [
              SettingsTile(
                icon: Icons.print_rounded,
                tone: const Color(0xFF06B6D4),
                title: '打印机配置',
                subtitle: 'Warehouse Label Printer · 默认',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PrinterSettingsScreen(),
                  ),
                ),
              ),
              SettingsTile(
                icon: Icons.inventory_2_rounded,
                tone: const Color(0xFFF97316),
                title: '包裹尺寸',
                subtitle: '4 种常用 · 默认 中号箱',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PackageSizesScreen(),
                  ),
                ),
              ),
              SettingsTile(
                icon: Icons.contacts_rounded,
                tone: const Color(0xFFEC4899),
                title: '默认地址',
                subtitle: DefaultAddresses.summary,
                onTap: () async {
                  await Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => const DefaultAddressesScreen(),
                    ),
                  );
                  if (mounted) setState(() {});
                },
              ),
              SettingsTile(
                icon: Icons.language_rounded,
                tone: const Color(0xFF10B981),
                title: '语言',
                subtitle: _language.label,
                onTap: () async {
                  final navigator = Navigator.of(context);
                  final messenger = ScaffoldMessenger.of(context);
                  final result = await navigator.push<AppLanguage>(
                    MaterialPageRoute(
                      builder: (_) =>
                          LanguageSettingsScreen(current: _language),
                    ),
                  );
                  if (!mounted) return;
                  if (result != null && result != _language) {
                    setState(() => _language = result);
                    messenger
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                color: AppColors.success,
                                size: 18,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '语言已切换为 ${result.label}',
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          duration: const Duration(seconds: 2),
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        ),
                      );
                  }
                },
              ),
              SettingsTile(
                icon: Icons.info_outline_rounded,
                tone: const Color(0xFFF59E0B),
                title: 'App 版本',
                subtitle: 'Smarty365 Mobile 0.1.0',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const AppVersionScreen(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum AppLanguage {
  frFR('Français', 'French', '🇫🇷'),
  zhCN('简体中文', 'Chinese (Simplified)', '🇨🇳'),
  enGB('English', 'English', '🇬🇧'),
  itIT('Italiano', 'Italian', '🇮🇹'),
  esES('Español', 'Spanish', '🇪🇸'),
  deDE('Deutsch', 'German', '🇩🇪');

  const AppLanguage(this.label, this.englishName, this.flag);
  final String label;
  final String englishName;
  final String flag;
}

class LanguageSettingsScreen extends StatefulWidget {
  const LanguageSettingsScreen({super.key, required this.current});
  final AppLanguage current;

  @override
  State<LanguageSettingsScreen> createState() => _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState extends State<LanguageSettingsScreen> {
  late AppLanguage _selected = widget.current;
  late final AppLanguage _initial = widget.current;
  bool _followSystem = false;

  @override
  Widget build(BuildContext context) {
    final dirty = _selected != _initial;
    return AppPage(
      title: '语言',
      subtitle: 'App 显示语言',
      leadingBack: true,
      brandTint: const Color(0xFFE5F8F0),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.18),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: AppColors.primary,
                        size: 18,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '切换语言后会保存并立即生效',
                          style: TextStyle(
                            color: AppColors.ink700,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const _WorkbenchSectionHeader(title: '系统'),
                const SizedBox(height: 8),
                _SettingsGroup(
                  children: [
                    SettingsTile(
                      icon: Icons.smartphone_rounded,
                      tone: AppColors.primary,
                      title: '跟随系统设置',
                      subtitle: _followSystem ? '已开启，将使用设备语言' : '关闭，自定义选择下方语言',
                      trailing: Switch.adaptive(
                        value: _followSystem,
                        activeThumbColor: AppColors.primary,
                        onChanged: (v) => setState(() => _followSystem = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const _WorkbenchSectionHeader(title: '选择语言'),
                const SizedBox(height: 8),
                _SettingsGroup(
                  children: [
                    for (final lang in AppLanguage.values)
                      _LanguageRow(
                        language: lang,
                        selected: _selected == lang,
                        disabled: _followSystem,
                        onTap: () => setState(() => _selected = lang),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                Center(
                  child: Text(
                    '更多语言陆续支持中',
                    style: TextStyle(color: AppColors.ink400, fontSize: 11.5),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                      ),
                      child: const Text('取消'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: dirty
                          ? () => Navigator.pop(context, _selected)
                          : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: AppColors.primary.withValues(
                          alpha: 0.35,
                        ),
                        disabledForegroundColor: Colors.white,
                      ),
                      child: Text(dirty ? '保存' : '保存（未修改）'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.language,
    required this.selected,
    required this.disabled,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final bool disabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: disabled ? 0.45 : 1,
      child: InkWell(
        onTap: disabled ? null : onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  language.flag,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      language.label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink900,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      language.englishName,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? AppColors.primary : Colors.transparent,
                  border: selected
                      ? null
                      : Border.all(color: AppColors.ink300, width: 1.5),
                ),
                child: selected
                    ? const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 14,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Printer Settings ----------------

enum _PrinterConnection { bluetooth, wifi, airprint, usb }

enum _PrinterType { label, thermal, office, pocket }

class _PrinterDevice {
  const _PrinterDevice({
    required this.id,
    required this.name,
    required this.model,
    required this.type,
    required this.connection,
    required this.paper,
    required this.online,
  });
  final String id;
  final String name;
  final String model;
  final _PrinterType type;
  final _PrinterConnection connection;
  final String paper;
  final bool online;
}

class PrinterSettingsScreen extends StatefulWidget {
  const PrinterSettingsScreen({super.key});

  @override
  State<PrinterSettingsScreen> createState() => _PrinterSettingsScreenState();
}

class _PrinterSettingsScreenState extends State<PrinterSettingsScreen> {
  static const _tone = Color(0xFF06B6D4);
  static const _printers = <_PrinterDevice>[
    _PrinterDevice(
      id: 'warehouse_ql820',
      name: 'Warehouse Label Printer',
      model: 'Brother QL-820NWB',
      type: _PrinterType.label,
      connection: _PrinterConnection.wifi,
      paper: '4×6 in',
      online: true,
    ),
    _PrinterDevice(
      id: 'office_hp',
      name: 'Office HP LaserJet',
      model: 'HP LaserJet Pro M404',
      type: _PrinterType.office,
      connection: _PrinterConnection.airprint,
      paper: 'A4',
      online: false,
    ),
    _PrinterDevice(
      id: 'mobile_pocket',
      name: 'Mobile Pocket Printer',
      model: 'Phomemo M08F',
      type: _PrinterType.pocket,
      connection: _PrinterConnection.bluetooth,
      paper: 'A6',
      online: true,
    ),
  ];

  String _defaultId = 'warehouse_ql820';
  bool _autoPrint = true;
  bool _useThermalRule = true;
  String _paperSize = '4×6 in';
  String _copies = '1 张';

  _PrinterDevice get _defaultPrinter =>
      _printers.firstWhere((p) => p.id == _defaultId);

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '打印机',
      subtitle: '打印机连接和默认偏好',
      leadingBack: true,
      brandTint: const Color(0xFFE4F5F8),
      action: IconButton(
        tooltip: '刷新',
        icon: const Icon(Icons.refresh_rounded),
        onPressed: () => showToast(context, '已重新扫描打印机'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _PrinterHeroCard(
            printer: _defaultPrinter,
            tone: _tone,
            onTest: () => showToast(context, '已发送测试页到 ${_defaultPrinter.name}'),
          ),
          const SizedBox(height: 22),
          const _WorkbenchSectionHeader(title: '添加打印机'),
          const SizedBox(height: 10),
          _SettingsGroup(
            children: [
              _AddPrinterTile(
                icon: Icons.bluetooth_rounded,
                tone: const Color(0xFF2563EB),
                title: '蓝牙打印机',
                subtitle: '搜索附近可配对设备',
                onTap: () => _showBluetoothScan(context),
              ),
              _AddPrinterTile(
                icon: Icons.wifi_rounded,
                tone: const Color(0xFF10B981),
                title: '网络打印机 (Wi-Fi)',
                subtitle: '输入 IP 或自动发现',
                onTap: () => showToast(context, '正在自动发现…'),
              ),
              _AddPrinterTile(
                icon: Icons.print_rounded,
                tone: const Color(0xFF8B5CF6),
                title: 'AirPrint / Android 系统打印',
                subtitle: '使用系统打印对话框',
                onTap: () => showToast(context, '将通过系统打印对话框完成'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(child: _WorkbenchSectionHeader(title: '已配置打印机')),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_printers.length} 台',
                  style: const TextStyle(
                    color: AppColors.ink700,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final p in _printers) ...[
            _PrinterCard(
              printer: p,
              isDefault: p.id == _defaultId,
              onTap: () => _showPrinterActions(context, p),
              onSetDefault: () {
                if (!p.online) {
                  showToast(context, '打印机离线，无法设为默认');
                  return;
                }
                setState(() => _defaultId = p.id);
                showToast(context, '${p.name} 已设为默认');
              },
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 12),
          const _WorkbenchSectionHeader(title: '打印偏好'),
          const SizedBox(height: 10),
          _SettingsGroup(
            children: [
              SettingsTile(
                icon: Icons.aspect_ratio_rounded,
                tone: _tone,
                title: '默认纸张',
                subtitle: _paperSize,
                onTap: () => _pickPaper(context),
              ),
              SettingsTile(
                icon: Icons.format_list_numbered_rounded,
                tone: const Color(0xFFF59E0B),
                title: '默认打印份数',
                subtitle: _copies,
                onTap: () => _pickCopies(context),
              ),
              SettingsTile(
                icon: Icons.bolt_rounded,
                tone: const Color(0xFF10B981),
                title: '扫码后自动打印',
                subtitle: _autoPrint ? '已开启，扫码即触发打印' : '关闭，需手动确认',
                trailing: Switch.adaptive(
                  value: _autoPrint,
                  activeThumbColor: AppColors.primary,
                  onChanged: (v) => setState(() => _autoPrint = v),
                ),
              ),
              SettingsTile(
                icon: Icons.rule_rounded,
                tone: const Color(0xFF8B5CF6),
                title: '按规则匹配打印机',
                subtitle: _useThermalRule ? '面单→标签机，发票→办公机' : '所有任务用默认打印机',
                trailing: Switch.adaptive(
                  value: _useThermalRule,
                  activeThumbColor: AppColors.primary,
                  onChanged: (v) => setState(() => _useThermalRule = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              '打印过程发生问题？查看帮助文档',
              style: TextStyle(color: AppColors.ink400, fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }

  void _showPrinterActions(BuildContext context, _PrinterDevice printer) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _tone.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _printerTypeIcon(printer.type),
                        color: _tone,
                        size: 20,
                      ),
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
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            printer.model,
                            style: const TextStyle(
                              color: AppColors.ink500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Divider(height: 1, color: AppColors.ink200),
              _ActionRow(
                icon: Icons.print_rounded,
                label: '打印测试页',
                onTap: () {
                  Navigator.pop(sheetCtx);
                  showToast(context, '已发送测试页到 ${printer.name}');
                },
              ),
              if (printer.id != _defaultId)
                _ActionRow(
                  icon: Icons.star_rounded,
                  label: '设为默认',
                  enabled: printer.online,
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    if (!printer.online) {
                      showToast(context, '打印机离线，无法设为默认');
                      return;
                    }
                    setState(() => _defaultId = printer.id);
                    showToast(context, '${printer.name} 已设为默认');
                  },
                ),
              _ActionRow(
                icon: Icons.tune_rounded,
                label: '调整偏好',
                onTap: () {
                  Navigator.pop(sheetCtx);
                  showToast(context, '${printer.name} 偏好（mock）');
                },
              ),
              _ActionRow(
                icon: Icons.delete_outline_rounded,
                label: '移除',
                destructive: true,
                onTap: () {
                  Navigator.pop(sheetCtx);
                  showToast(context, '已移除 ${printer.name}（mock）');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showBluetoothScan(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.bluetooth_searching_rounded,
                      color: Color(0xFF2563EB),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '搜索附近的蓝牙打印机',
                          style: TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          '请将打印机切换到配对模式',
                          style: TextStyle(
                            color: AppColors.ink500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        '正在扫描中…',
                        style: TextStyle(
                          color: AppColors.ink700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '0 个设备',
                      style: TextStyle(color: AppColors.ink500, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(sheetCtx),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.close_rounded, size: 18),
                label: const Text('取消扫描'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _pickPaper(BuildContext context) {
    const options = ['4×6 in', '100×150 mm', 'A4', 'A6', 'Letter'];
    _showOptionSheet(
      context,
      title: '默认纸张',
      options: options,
      current: _paperSize,
      onPick: (v) => setState(() => _paperSize = v),
    );
  }

  void _pickCopies(BuildContext context) {
    const options = ['1 张', '2 张', '3 张', '5 张'];
    _showOptionSheet(
      context,
      title: '默认打印份数',
      options: options,
      current: _copies,
      onPick: (v) => setState(() => _copies = v),
    );
  }

  void _showOptionSheet(
    BuildContext context, {
    required String title,
    required List<String> options,
    required String current,
    required ValueChanged<String> onPick,
  }) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
              const Divider(height: 1, color: AppColors.ink200),
              for (final opt in options)
                InkWell(
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    onPick(opt);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            opt,
                            style: TextStyle(
                              color: AppColors.ink900,
                              fontSize: 14,
                              fontWeight: current == opt
                                  ? FontWeight.w800
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                        if (current == opt)
                          const Icon(
                            Icons.check_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                      ],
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

class _PrinterHeroCard extends StatelessWidget {
  const _PrinterHeroCard({
    required this.printer,
    required this.tone,
    required this.onTest,
  });
  final _PrinterDevice printer;
  final Color tone;
  final VoidCallback onTest;

  @override
  Widget build(BuildContext context) {
    final statusColor = printer.online ? AppColors.success : AppColors.ink400;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tone.withValues(alpha: 0.3), width: 1.5),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  _printerTypeIcon(printer.type),
                  color: tone,
                  size: 24,
                ),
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
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 15.5,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: tone.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star_rounded, color: tone, size: 10),
                              const SizedBox(width: 2),
                              Text(
                                '默认',
                                style: TextStyle(
                                  color: tone,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${printer.model} · ${printer.paper}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink600,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          _connectionIcon(printer.connection),
                          size: 12,
                          color: AppColors.ink500,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          _connectionLabel(printer.connection),
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: statusColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          printer.online ? '在线' : '离线',
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onTest,
                  style: FilledButton.styleFrom(
                    backgroundColor: tone,
                    minimumSize: const Size.fromHeight(42),
                  ),
                  icon: const Icon(Icons.print_rounded, size: 16),
                  label: const Text('打印测试页'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => showToast(context, '已重新连接'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(42),
                    backgroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.cached_rounded, size: 16),
                  label: const Text('重连'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddPrinterTile extends StatelessWidget {
  const _AddPrinterTile({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final Color tone;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SettingsTile(
      icon: icon,
      tone: tone,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
    );
  }
}

class _PrinterCard extends StatelessWidget {
  const _PrinterCard({
    required this.printer,
    required this.isDefault,
    required this.onTap,
    required this.onSetDefault,
  });
  final _PrinterDevice printer;
  final bool isDefault;
  final VoidCallback onTap;
  final VoidCallback onSetDefault;

  @override
  Widget build(BuildContext context) {
    final statusColor = printer.online ? AppColors.success : AppColors.ink400;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDefault
                  ? const Color(0xFF06B6D4).withValues(alpha: 0.45)
                  : AppColors.border,
              width: isDefault ? 1.5 : 1,
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF06B6D4).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _printerTypeIcon(printer.type),
                  color: const Color(0xFF06B6D4),
                  size: 22,
                ),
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
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        if (isDefault) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFF06B6D4,
                              ).withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '默认',
                              style: TextStyle(
                                color: Color(0xFF06B6D4),
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${printer.model} · ${printer.paper}',
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          _connectionIcon(printer.connection),
                          size: 13,
                          color: AppColors.ink500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _connectionLabel(printer.connection),
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: statusColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          printer.online ? '在线' : '离线',
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (!isDefault)
                IconButton(
                  tooltip: '设为默认',
                  onPressed: onSetDefault,
                  icon: const Icon(
                    Icons.star_outline_rounded,
                    color: AppColors.ink400,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
    this.enabled = true,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final color = !enabled
        ? AppColors.ink400
        : destructive
        ? AppColors.danger
        : AppColors.ink800;
    return InkWell(
      onTap: enabled ? onTap : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 14),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

IconData _printerTypeIcon(_PrinterType t) => switch (t) {
  _PrinterType.label => Icons.label_rounded,
  _PrinterType.thermal => Icons.receipt_long_rounded,
  _PrinterType.office => Icons.print_rounded,
  _PrinterType.pocket => Icons.print_outlined,
};

IconData _connectionIcon(_PrinterConnection c) => switch (c) {
  _PrinterConnection.bluetooth => Icons.bluetooth_rounded,
  _PrinterConnection.wifi => Icons.wifi_rounded,
  _PrinterConnection.airprint => Icons.print_rounded,
  _PrinterConnection.usb => Icons.usb_rounded,
};

String _connectionLabel(_PrinterConnection c) => switch (c) {
  _PrinterConnection.bluetooth => '蓝牙',
  _PrinterConnection.wifi => 'Wi-Fi',
  _PrinterConnection.airprint => 'AirPrint',
  _PrinterConnection.usb => 'USB',
};

// ---------------- App Version ----------------

class AppVersionScreen extends StatelessWidget {
  const AppVersionScreen({super.key});

  static const _version = '0.1.0';
  static const _build = '1';

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'App 版本',
      subtitle: '关于、更新和法律信息',
      leadingBack: true,
      brandTint: const Color(0xFFFFF4DD),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          _VersionHero(version: _version, buildNumber: _build),
          const SizedBox(height: 22),
          const _WorkbenchSectionHeader(title: '更新动态'),
          const SizedBox(height: 10),
          const _ChangelogCard(
            version: 'v0.1.0',
            date: '2026-06-10',
            tag: '当前版本',
            items: [
              '全新设计 Dashboard 工作台',
              '新增地址管理（收发地址簿）',
              '多语言支持（6 种语言）',
              'Copilot 模块（Print Pilot / Ship Pilot）',
            ],
          ),
          const SizedBox(height: 22),
          const _WorkbenchSectionHeader(title: '法律'),
          const SizedBox(height: 10),
          _SettingsGroup(
            children: [
              SettingsTile(
                icon: Icons.description_outlined,
                tone: const Color(0xFF2563EB),
                title: '服务条款',
                subtitle: '使用本应用相关协议',
                onTap: () => showToast(context, '打开服务条款（mock）'),
              ),
              SettingsTile(
                icon: Icons.privacy_tip_outlined,
                tone: const Color(0xFF8B5CF6),
                title: '隐私政策',
                subtitle: '我们如何处理您的数据',
                onTap: () => showToast(context, '打开隐私政策（mock）'),
              ),
              SettingsTile(
                icon: Icons.code_rounded,
                tone: const Color(0xFF10B981),
                title: '开源协议',
                subtitle: 'Flutter 及其依赖的许可证',
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'Smarty365',
                  applicationVersion: _version,
                  applicationLegalese: '© 2026 Smarty365',
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const _WorkbenchSectionHeader(title: '关于 Smarty'),
          const SizedBox(height: 10),
          _SettingsGroup(
            children: [
              SettingsTile(
                icon: Icons.public_rounded,
                tone: const Color(0xFF06B6D4),
                title: '官方网站',
                subtitle: 'smarty365.com',
                onTap: () => showToast(context, '打开 smarty365.com'),
              ),
              SettingsTile(
                icon: Icons.alternate_email_rounded,
                tone: const Color(0xFFF59E0B),
                title: '联系我们',
                subtitle: 'support@smarty365.com',
                onTap: () => showToast(context, '复制邮箱：support@smarty365.com'),
              ),
              SettingsTile(
                icon: Icons.feedback_outlined,
                tone: const Color(0xFFEC4899),
                title: '反馈与建议',
                subtitle: '帮助我们做得更好',
                onTap: () => showToast(context, '打开反馈表单（mock）'),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Center(
            child: Column(
              children: [
                Text(
                  '© 2026 Smarty365. All rights reserved.',
                  style: TextStyle(color: AppColors.ink400, fontSize: 11.5),
                ),
                const SizedBox(height: 4),
                Text(
                  'Made in Paris 🇫🇷 with ❤️',
                  style: TextStyle(color: AppColors.ink400, fontSize: 11.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VersionHero extends StatelessWidget {
  const _VersionHero({required this.version, required this.buildNumber});
  final String version;
  final String buildNumber;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        children: [
          Container(
            width: 84,
            height: 84,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primaryLight, AppColors.primary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.bolt_rounded,
              color: Colors.white,
              size: 44,
            ),
          ),
          const SizedBox(height: 16),
          Image.asset(
            'assets/images/logo.png',
            height: 26,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 6),
          const Text(
            '客户移动工作台',
            style: TextStyle(color: AppColors.ink500, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.ink100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'v$version (Build $buildNumber)',
              style: const TextStyle(
                color: AppColors.ink700,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.success.withValues(alpha: 0.28),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 17,
                ),
                const SizedBox(width: 8),
                const Text(
                  '当前已是最新版本',
                  style: TextStyle(
                    color: AppColors.success,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () => showToast(context, '正在检查更新…'),
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: const Text('检查更新'),
          ),
        ],
      ),
    );
  }
}

class _ChangelogCard extends StatelessWidget {
  const _ChangelogCard({
    required this.version,
    required this.date,
    required this.tag,
    required this.items,
  });
  final String version;
  final String date;
  final String tag;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      version,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      date,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: AppColors.ink100),
          const SizedBox(height: 10),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 5, right: 8),
                    child: Icon(
                      Icons.check_rounded,
                      size: 13,
                      color: AppColors.success,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: AppColors.ink700,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _SettingsGroupLabel extends StatelessWidget {
  const _SettingsGroupLabel({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.ink500,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i != children.length - 1)
              const Divider(height: 1, indent: 60, endIndent: 16),
          ],
        ],
      ),
    );
  }
}

class FeatureScreen extends StatelessWidget {
  const FeatureScreen({super.key, required this.page});

  final FeaturePage page;

  @override
  Widget build(BuildContext context) {
    switch (page) {
      case FeaturePage.createShipment:
        return const CreateShipmentScreen();
      case FeaturePage.shipmentSearch:
        return const ShipmentScreen();
      case FeaturePage.shipmentDetail:
        return ShipmentDetailScreen(shipment: _kShipments.first);
      case FeaturePage.labelReprint:
        return MockFlowScreen(
          title: '补打面单',
          subtitle: '扫描旧面单条码，打印同一张面单',
          steps: const ['扫描面单条码', '识别运单和 label', '确认面单信息', '选择打印机', '记录补打原因'],
          actions: [
            QuickAction(
              '扫描面单',
              Icons.qr_code_scanner_rounded,
              () => showScanSheet(context, contextName: 'LABEL_REPRINT'),
            ),
            QuickAction(
              '模拟补打',
              Icons.print_rounded,
              () => showToast(context, 'S365000128 面单已发送到默认打印机'),
            ),
          ],
        );
      case FeaturePage.storeOrders:
        return const StoreOrdersScreen();
      case FeaturePage.printPilot:
        return const PrintPilotScreen();
      case FeaturePage.shipPilot:
        return const ShipPilotScreen();
      case FeaturePage.tickets:
        return const TicketListScreen();
      case FeaturePage.invoices:
        return const InvoicesScreen();
      case FeaturePage.invoiceDetail:
        return InvoiceDetailScreen(invoice: _kInvoices.first);
      case FeaturePage.returnPackages:
        return const ReturnPackageScreen();
      case FeaturePage.pickupService:
        return const PickupRequestScreen();
      case FeaturePage.cameraRecognition:
        return MockFlowScreen(
          title: '相机识别',
          subtitle: 'OCR 辅助填写字段',
          steps: const ['拍摄或扫描', '识别文字/条码', '结构化字段', '用户确认', '填入表单'],
          actions: [
            QuickAction(
              '识别 Reference',
              Icons.tag_rounded,
              () => showRecognitionResult(context, 'REFERENCE'),
            ),
            QuickAction(
              '识别地址',
              Icons.home_rounded,
              () => showRecognitionResult(context, 'ADDRESS'),
            ),
            QuickAction(
              '识别发票号',
              Icons.receipt_long_rounded,
              () => showRecognitionResult(context, 'INVOICE_NO'),
            ),
          ],
        );
      case FeaturePage.quotes:
        return const QuoteScreen();
      case FeaturePage.addressBook:
        return const AddressBookScreen();
    }
  }
}

class AddressBookScreen extends StatelessWidget {
  const AddressBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const tabs = ['全部', '收件人', '寄件人', '收藏'];
    final addresses = kAddressBook;

    return AppPage(
      title: '地址管理',
      subtitle: '常用收发地址簿',
      leadingBack: true,
      brandTint: const Color(0xFFE5F8F0),
      action: IconButton(
        tooltip: '搜索',
        icon: const Icon(Icons.search_rounded),
        onPressed: () => showToast(context, '搜索地址（mock）'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          SearchPanel(
            hint: '搜索姓名、地址、电话',
            onCamera: () => showRecognitionResult(context, 'ADDRESS'),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (var i = 0; i < tabs.length; i++) ...[
                  _FilterChipPill(label: tabs[i], active: i == 0),
                  if (i != tabs.length - 1) const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => showToast(context, '新增地址（mock）'),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.4),
                    style: BorderStyle.solid,
                  ),
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF10B981).withValues(alpha: 0.06),
                      const Color(0xFF10B981).withValues(alpha: 0.01),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(
                        Icons.add_location_alt_rounded,
                        color: Color(0xFF10B981),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '新增地址',
                            style: TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '手动填写或拍照 OCR 识别',
                            style: TextStyle(
                              color: AppColors.ink500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.ink400,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const _WorkbenchSectionHeader(title: '我的地址'),
          const SizedBox(height: 10),
          for (final a in addresses) ...[
            _AddressCard(entry: a),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

enum AddressType { sender, receiver }

class AddressEntry {
  const AddressEntry({
    required this.name,
    required this.phone,
    required this.address,
    required this.tag,
    required this.type,
    required this.favorite,
    this.line1 = '',
    this.city = '',
    this.zip = '',
    this.country = 'FR',
    this.email = '',
    this.company = '',
  });

  final String name;
  final String phone;
  final String address;
  final String tag;
  final AddressType type;
  final bool favorite;
  // 结构化字段（用于回填表单）
  final String line1;
  final String city;
  final String zip;
  final String country;
  final String email;
  final String company;

  OrderAddress toOrderAddress() => OrderAddress(
    name: name,
    company: company,
    phone: phone,
    email: email,
    line1: line1,
    city: city,
    zip: zip,
    country: country,
  );
}

final List<AddressEntry> kAddressBook = <AddressEntry>[
  AddressEntry(
    name: 'John Smith',
    phone: '+33 1 00 00 00 00',
    address: '1 Rue Example, 75001 Paris, FR',
    line1: '1 Rue Example',
    zip: '75001',
    city: 'Paris',
    country: 'FR',
    tag: '常用',
    type: AddressType.receiver,
    favorite: true,
  ),
  AddressEntry(
    name: '巴黎仓库',
    phone: '+33 1 00 00 00 01',
    address: '12 Rue Warehouse, 75019 Paris, FR',
    line1: '12 Rue Warehouse',
    zip: '75019',
    city: 'Paris',
    country: 'FR',
    tag: '寄件人',
    type: AddressType.sender,
    favorite: true,
  ),
  AddressEntry(
    name: 'Marie Dupont',
    phone: '+33 6 12 34 56 78',
    email: 'marie.dupont@email.com',
    address: '5 Avenue Marceau, 75008 Paris, FR',
    line1: '5 Avenue Marceau',
    zip: '75008',
    city: 'Paris',
    country: 'FR',
    tag: '客户',
    type: AddressType.receiver,
    favorite: false,
  ),
  AddressEntry(
    name: 'Smarty Lyon Hub',
    phone: '+33 4 00 00 00 02',
    address: '88 Rue Garibaldi, 69003 Lyon, FR',
    line1: '88 Rue Garibaldi',
    zip: '69003',
    city: 'Lyon',
    country: 'FR',
    tag: '寄件人',
    type: AddressType.sender,
    favorite: false,
  ),
  AddressEntry(
    name: 'Pierre Martin',
    phone: '+33 6 87 65 43 21',
    address: '3 Place Bellecour, 69002 Lyon, FR',
    line1: '3 Place Bellecour',
    zip: '69002',
    city: 'Lyon',
    country: 'FR',
    tag: '客户',
    type: AddressType.receiver,
    favorite: false,
  ),
  AddressEntry(
    name: 'ORAIJE',
    phone: '0148340955',
    email: 'bonjour@oraije.com',
    company: 'ORAIJE',
    address: '8 rue de la haie coq, LOT 96, 93300 Aubervilliers, FR',
    line1: '8 rue de la haie coq, LOT 96',
    zip: '93300',
    city: 'Aubervilliers',
    country: 'FR',
    tag: '寄件人',
    type: AddressType.sender,
    favorite: true,
  ),
];

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({required this.label, required this.active});
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: active ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : AppColors.ink700,
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({required this.entry});
  final AddressEntry entry;

  @override
  Widget build(BuildContext context) {
    final isSender = entry.type == AddressType.sender;
    final tone = isSender ? AppColors.primary : const Color(0xFF10B981);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => showToast(context, '编辑 ${entry.name}'),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: tone.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      isSender
                          ? Icons.outbox_rounded
                          : Icons.person_pin_circle_rounded,
                      color: tone,
                      size: 20,
                    ),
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
                                entry.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.ink900,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (entry.favorite)
                              const Icon(
                                Icons.star_rounded,
                                size: 16,
                                color: Color(0xFFF59E0B),
                              ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          entry.phone,
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: tone.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      entry.tag,
                      style: TextStyle(
                        color: tone,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.place_outlined,
                      size: 15,
                      color: AppColors.ink500,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        entry.address,
                        style: const TextStyle(
                          color: AppColors.ink700,
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ShipmentDetailScreen extends StatelessWidget {
  const ShipmentDetailScreen({super.key, required this.shipment});
  final Shipment shipment;

  @override
  Widget build(BuildContext context) {
    final s = shipment;
    final color = s.status.color;
    return AppPage(
      title: s.ref,
      subtitle: '${s.trackingNumber} · ${s.carrier.label}',
      leadingBack: true,
      brandTint: const Color(0xFFE7EEFF),
      action: IconButton(
        tooltip: '分享',
        icon: const Icon(Icons.ios_share_rounded),
        onPressed: () => showToast(context, '运单链接已准备分享'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          // Status + carrier hero
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withValues(alpha: 0.16),
                  color.withValues(alpha: 0.06),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: 32,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.ink200),
                      ),
                      child: BrandLogo(asset: s.carrier.asset, height: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.service,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            s.trackingNumber,
                            style: const TextStyle(
                              color: AppColors.ink500,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(s.status.icon, color: color, size: 17),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          s.status.label,
                          style: TextStyle(
                            color: color,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      if (s.channel != null)
                        _ChannelBadge(channel: s.channel!, height: 22),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Action buttons row
          Row(
            children: [
              Expanded(
                child: _ShipActionButton(
                  icon: Icons.description_outlined,
                  label: '面单',
                  onTap: () => showToast(context, 'PDF 面单已下载'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ShipActionButton(
                  icon: Icons.print_rounded,
                  label: '打印',
                  onTap: () => showToast(context, '已发送到默认打印机'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ShipActionButton(
                  icon: Icons.undo_rounded,
                  label: '退件',
                  tone: const Color(0xFFF59E0B),
                  onTap: () => showToast(context, '创建退件流程'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ShipActionButton(
                  icon: Icons.support_agent_rounded,
                  label: '售后',
                  tone: const Color(0xFFEC4899),
                  onTap: () => openFeature(context, FeaturePage.tickets),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Colis details + pricing
          _SectionCard(
            title: '包裹详情',
            icon: Icons.inventory_2_outlined,
            trailing: Text(
              '${s.weight.toStringAsFixed(2)} kg',
              style: const TextStyle(
                color: AppColors.ink600,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            children: [
              Row(
                children: [
                  Expanded(child: _kv('创建日期', s.date)),
                  Expanded(child: _kv('运单号', s.trackingNumber)),
                ],
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    _PriceLine(label: '运费 (Fret)', amount: s.freight),
                    _PriceLine(
                      label: '燃油税 (Taxe fuel · 7%)',
                      amount: s.fuelTax,
                    ),
                    const SizedBox(height: 4),
                    Container(height: 1, color: AppColors.ink200),
                    const SizedBox(height: 6),
                    _PriceLine(label: '金额 HT', amount: s.ht, bold: true),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            '金额 TTC',
                            style: TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Text(
                          '${s.ttc.toStringAsFixed(2)} €',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '含 TVA ${s.tva.toStringAsFixed(2)} €',
                        style: const TextStyle(
                          color: AppColors.ink400,
                          fontSize: 10.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Addresses
          _SectionCard(
            title: '收发件地址',
            icon: Icons.contacts_rounded,
            children: [
              _AddressBlock(
                label: '寄件',
                icon: Icons.outbox_rounded,
                tone: AppColors.primary,
                content: s.senderAddress,
              ),
              const SizedBox(height: 10),
              _AddressBlock(
                label: '收件',
                icon: Icons.location_on_outlined,
                tone: const Color(0xFFEC4899),
                content: s.recipientAddress,
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Carrier tracking
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
              boxShadow: AppShadows.soft,
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 36,
                  padding: const EdgeInsets.all(4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: AppColors.ink200),
                  ),
                  child: BrandLogo(asset: s.carrier.asset, height: 22),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '官方物流追踪',
                        style: TextStyle(
                          color: AppColors.ink900,
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '跳转到承运商官网查看',
                        style: TextStyle(
                          color: AppColors.ink500,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => showToast(context, '打开承运商物流官网（mock）'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                  icon: const Icon(Icons.open_in_new_rounded, size: 14),
                  label: const Text('跟踪', style: TextStyle(fontSize: 12.5)),
                ),
              ],
            ),
          ),
          if (s.tracking.isNotEmpty) ...[
            const SizedBox(height: 12),
            _SectionCard(
              title: '物流轨迹',
              icon: Icons.timeline_rounded,
              children: [
                for (var i = 0; i < s.tracking.length; i++)
                  _TrackingEventRow(
                    event: s.tracking[i],
                    isLast: i == s.tracking.length - 1,
                  ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          // SAV help section
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => openFeature(context, FeaturePage.tickets),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFFEC4899).withValues(alpha: 0.08),
                      const Color(0xFFEC4899).withValues(alpha: 0.02),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFEC4899).withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEC4899).withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(
                        Icons.support_agent_rounded,
                        color: Color(0xFFEC4899),
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '需要承运商协助？',
                            style: TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '为此运单创建售后 Ticket',
                            style: TextStyle(
                              color: AppColors.ink500,
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: Color(0xFFEC4899),
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShipActionButton extends StatelessWidget {
  const _ShipActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.tone = AppColors.primary,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: tone, size: 17),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                  color: tone,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum ReturnPackageStatus { pending, pickedUp, expired }

enum ReturnPackageType {
  customerReturn, // 客户退件 - 客户把货退回来给商家
  senderReturn, // 寄件退回 - 寄出去的包裹退回寄件人
}

extension ReturnPackageStatusX on ReturnPackageStatus {
  String get label => switch (this) {
    ReturnPackageStatus.pending => '待取件',
    ReturnPackageStatus.pickedUp => '已取件',
    ReturnPackageStatus.expired => '已过期',
  };
  Color get color => switch (this) {
    ReturnPackageStatus.pending => AppColors.success,
    ReturnPackageStatus.pickedUp => AppColors.ink500,
    ReturnPackageStatus.expired => AppColors.danger,
  };
}

extension ReturnPackageTypeX on ReturnPackageType {
  String get label => switch (this) {
    ReturnPackageType.customerReturn => '客户退件',
    ReturnPackageType.senderReturn => '寄件退回',
  };
  String get contactLabel => switch (this) {
    ReturnPackageType.customerReturn => '原寄件人',
    ReturnPackageType.senderReturn => '原收件人',
  };
  Color get color => switch (this) {
    ReturnPackageType.customerReturn => const Color(0xFF8B5CF6),
    ReturnPackageType.senderReturn => const Color(0xFFEC4899),
  };
  IconData get icon => switch (this) {
    ReturnPackageType.customerReturn => Icons.assignment_return_rounded,
    ReturnPackageType.senderReturn => Icons.undo_rounded,
  };
}

class ReturnPackage {
  const ReturnPackage({
    required this.id,
    required this.trackingNumber,
    required this.pickupCode,
    required this.date,
    required this.expiresAt,
    required this.warehouseName,
    required this.warehouseAddress,
    required this.warehouseHours,
    required this.status,
    required this.type,
    required this.contactName,
    required this.contactAddress,
    required this.contactPhone,
    this.locker,
  });

  final String id;
  final String trackingNumber;
  final String pickupCode;
  final String date;
  final String expiresAt;
  final String warehouseName;
  final String warehouseAddress;
  final String warehouseHours;
  final ReturnPackageStatus status;
  final ReturnPackageType type;
  final String contactName;
  final String contactAddress;
  final String contactPhone;
  final String? locker;
}

const _kReturnPackages = <ReturnPackage>[
  ReturnPackage(
    id: 'RET202605280001',
    trackingNumber: 'RET202605280001',
    pickupCode: '123456',
    date: '2026-06-01',
    expiresAt: '2026-06-04 18:00',
    warehouseName: 'Smarty365 Paris Warehouse',
    warehouseAddress: '12 Rue Warehouse, 75019 Paris, FR',
    warehouseHours: '工作日 09:00 - 18:00',
    status: ReturnPackageStatus.pending,
    type: ReturnPackageType.customerReturn,
    contactName: 'Marie Dupont',
    contactAddress: '5 Avenue Marceau, 75008 Paris, FR',
    contactPhone: '+33 6 12 34 56 78',
    locker: 'Locker A · A-12',
  ),
  ReturnPackage(
    id: 'RET202605270015',
    trackingNumber: 'RET202605270015',
    pickupCode: '789012',
    date: '2026-05-30',
    expiresAt: '2026-06-03 18:00',
    warehouseName: 'Smarty365 Paris Warehouse',
    warehouseAddress: '12 Rue Warehouse, 75019 Paris, FR',
    warehouseHours: '工作日 09:00 - 18:00',
    status: ReturnPackageStatus.pending,
    type: ReturnPackageType.senderReturn,
    contactName: 'Floriane COURTIER',
    contactAddress: '12 Bd Michelet, 13008 Marseille, FR',
    contactPhone: '+33 6 11 22 33 44',
    locker: 'Locker B · B-08',
  ),
  ReturnPackage(
    id: 'RET202605250042',
    trackingNumber: 'RET202605250042',
    pickupCode: '345678',
    date: '2026-05-25',
    expiresAt: '2026-05-29 18:00',
    warehouseName: 'Smarty365 Lyon Hub',
    warehouseAddress: '88 Rue Garibaldi, 69003 Lyon, FR',
    warehouseHours: '工作日 08:30 - 19:00',
    status: ReturnPackageStatus.pickedUp,
    type: ReturnPackageType.customerReturn,
    contactName: 'Pierre Martin',
    contactAddress: '3 Place Bellecour, 69002 Lyon, FR',
    contactPhone: '+33 6 87 65 43 21',
  ),
  ReturnPackage(
    id: 'RET202605200007',
    trackingNumber: 'RET202605200007',
    pickupCode: '901234',
    date: '2026-05-20',
    expiresAt: '2026-05-24 18:00',
    warehouseName: 'Smarty365 Paris Warehouse',
    warehouseAddress: '12 Rue Warehouse, 75019 Paris, FR',
    warehouseHours: '工作日 09:00 - 18:00',
    status: ReturnPackageStatus.expired,
    type: ReturnPackageType.senderReturn,
    contactName: 'NADINE LEROY JAFFRAIN',
    contactAddress: '8 Avenue du Parc Cordier, 14360 Trouville Sur Mer, FR',
    contactPhone: '+33 6 07 25 49 04',
  ),
];

class ReturnPackageScreen extends StatefulWidget {
  const ReturnPackageScreen({super.key});

  @override
  State<ReturnPackageScreen> createState() => _ReturnPackageScreenState();
}

class _ReturnPackageScreenState extends State<ReturnPackageScreen> {
  ReturnPackageStatus? _filter;
  final Set<String> _expanded = {};
  String _query = '';

  @override
  void initState() {
    super.initState();
    // 默认展开第一个待取件的
    final first = _kReturnPackages
        .where((p) => p.status == ReturnPackageStatus.pending)
        .firstOrNull;
    if (first != null) _expanded.add(first.id);
  }

  int _count(ReturnPackageStatus? s) => s == null
      ? _kReturnPackages.length
      : _kReturnPackages.where((p) => p.status == s).length;

  List<ReturnPackage> get _filtered {
    return _kReturnPackages.where((p) {
      if (_filter != null && p.status != _filter) return false;
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return p.trackingNumber.toLowerCase().contains(q) ||
          p.pickupCode.contains(q) ||
          p.contactName.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = <(ReturnPackageStatus?, String)>[
      (null, '全部'),
      (ReturnPackageStatus.pending, '待取件'),
      (ReturnPackageStatus.pickedUp, '已取件'),
      (ReturnPackageStatus.expired, '已过期'),
    ];

    return AppPage(
      title: '退件包裹',
      subtitle: 'Locker 自助取件 + 仓库自提',
      leadingBack: true,
      brandTint: const Color(0xFFE3F7F4),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: '搜索单号 / 取件码 / 联系人',
                prefixIcon: Icon(Icons.search_rounded),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: tabs.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final (s, l) = tabs[i];
                return _TicketFilterChip(
                  label: '$l · ${_count(s)}',
                  active: _filter == s,
                  onTap: () => setState(() => _filter = s),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: _filtered.isEmpty
                ? const _TicketEmpty()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: _filtered.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final p = _filtered[i];
                      return _ReturnPackageCard(
                        package: p,
                        expanded: _expanded.contains(p.id),
                        onToggle: () => setState(() {
                          if (_expanded.contains(p.id)) {
                            _expanded.remove(p.id);
                          } else {
                            _expanded.add(p.id);
                          }
                        }),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ReturnPackageCard extends StatelessWidget {
  const _ReturnPackageCard({
    required this.package,
    required this.expanded,
    required this.onToggle,
  });
  final ReturnPackage package;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final p = package;
    final color = p.status.color;
    final isPending = p.status == ReturnPackageStatus.pending;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onToggle,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: expanded && isPending
                  ? color.withValues(alpha: 0.4)
                  : AppColors.border,
              width: expanded && isPending ? 1.5 : 1,
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          p.status.label,
                          style: TextStyle(
                            color: color,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: p.type.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(p.type.icon, size: 10, color: p.type.color),
                        const SizedBox(width: 3),
                        Text(
                          p.type.label,
                          style: TextStyle(
                            color: p.type.color,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 200),
                    turns: expanded ? 0.5 : 0,
                    child: const Icon(
                      Icons.expand_more_rounded,
                      color: AppColors.ink400,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                p.trackingNumber,
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _MiniInfo(icon: Icons.password_rounded, text: p.pickupCode),
                  const SizedBox(width: 14),
                  _MiniInfo(icon: Icons.event_outlined, text: p.date),
                  const SizedBox(width: 14),
                  if (isPending)
                    _MiniInfo(
                      icon: Icons.schedule_rounded,
                      text: p.expiresAt.substring(5, 16),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.warehouse_rounded,
                    size: 14,
                    color: AppColors.ink500,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      p.warehouseName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink700,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (p.locker != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.ink100,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Text(
                        p.locker!,
                        style: const TextStyle(
                          color: AppColors.ink700,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                ],
              ),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 220),
                crossFadeState: expanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                firstChild: const SizedBox.shrink(),
                secondChild: _ReturnPackageDetails(package: p),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReturnPackageDetails extends StatelessWidget {
  const _ReturnPackageDetails({required this.package});
  final ReturnPackage package;

  @override
  Widget build(BuildContext context) {
    final p = package;
    final isPending = p.status == ReturnPackageStatus.pending;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        Container(height: 1, color: AppColors.ink100),
        const SizedBox(height: 14),
        // QR section (only for pending)
        if (isPending) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.success.withValues(alpha: 0.08),
                  AppColors.success.withValues(alpha: 0.02),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.success.withValues(alpha: 0.22),
              ),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppShadows.soft,
                  ),
                  child: const Icon(
                    Icons.qr_code_2_rounded,
                    size: 120,
                    color: AppColors.ink900,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '取件码 · ${p.pickupCode}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  '现场扫码开柜或人工核验',
                  style: TextStyle(color: AppColors.ink500, fontSize: 11.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        // Warehouse address
        _DetailRow(
          icon: Icons.warehouse_rounded,
          label: '取件仓库',
          children: [
            Text(
              p.warehouseName,
              style: const TextStyle(
                color: AppColors.ink900,
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              p.warehouseAddress,
              style: const TextStyle(
                color: AppColors.ink600,
                fontSize: 12,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  size: 11,
                  color: AppColors.ink500,
                ),
                const SizedBox(width: 3),
                Text(
                  p.warehouseHours,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Contact (sender or receiver)
        _DetailRow(
          icon: p.type.icon,
          iconColor: p.type.color,
          label: p.type.contactLabel,
          children: [
            Text(
              p.contactName,
              style: const TextStyle(
                color: AppColors.ink900,
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              p.contactAddress,
              style: const TextStyle(
                color: AppColors.ink600,
                fontSize: 12,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                const Icon(
                  Icons.phone_outlined,
                  size: 11,
                  color: AppColors.ink500,
                ),
                const SizedBox(width: 3),
                Text(
                  p.contactPhone,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ],
        ),
        if (isPending && p.expiresAt.isNotEmpty) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.timer_outlined,
                  color: Color(0xFFB45309),
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  '请于 ${p.expiresAt} 前取件',
                  style: const TextStyle(
                    color: Color(0xFFB45309),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.children,
    this.iconColor,
  });
  final IconData icon;
  final String label;
  final List<Widget> children;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? AppColors.primary;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 4),
              ...children,
            ],
          ),
        ),
      ],
    );
  }
}

enum ShipItemState { pending, verifying, verified, outOfStock }

class ShipItem {
  ShipItem({
    required this.name,
    required this.sku,
    required this.requiredQty,
    this.scannedQty = 0,
    this.state = ShipItemState.pending,
  });

  final String name;
  final String sku;
  final int requiredQty;
  int scannedQty;
  ShipItemState state;

  bool get isComplete =>
      state == ShipItemState.outOfStock ||
      (state == ShipItemState.verified && scannedQty >= requiredQty);
}

class ShipPilotMockScreen extends StatefulWidget {
  const ShipPilotMockScreen({super.key, this.order, this.onComplete});
  final StoreOrder? order;
  final ValueChanged<ShipSession>? onComplete;

  @override
  State<ShipPilotMockScreen> createState() => _ShipPilotMockScreenState();
}

class _ShipPilotMockScreenState extends State<ShipPilotMockScreen> {
  late final List<ShipItem> _items = _buildItems();

  List<ShipItem> _buildItems() {
    final o = widget.order;
    if (o != null && o.products.isNotEmpty) {
      return o.products
          .map(
            (p) =>
                ShipItem(name: p.name, sku: p.sku ?? '—', requiredQty: p.qty),
          )
          .toList();
    }
    return [
      ShipItem(name: 'T-shirt 黑色 · 中码', sku: 'SKU001', requiredQty: 2),
      ShipItem(name: 'Phone Case iPhone 15', sku: 'SKU002', requiredQty: 1),
      ShipItem(name: 'Wireless Earbuds Pro', sku: 'SKU003', requiredQty: 1),
    ];
  }

  int get _required => _items
      .where((it) => it.state != ShipItemState.outOfStock)
      .fold(0, (s, it) => s + it.requiredQty);

  int get _scanned => _items.fold(0, (s, it) => s + it.scannedQty);

  int get _outOfStockCount =>
      _items.where((it) => it.state == ShipItemState.outOfStock).length;

  bool get _allDone => _items.every((it) => it.isComplete);

  bool get _hasAnyVerified => _items.any(
    (it) => it.state == ShipItemState.verified && it.scannedQty > 0,
  );

  bool get _isPartial => _outOfStockCount > 0;

  String get _ref => widget.order?.ref ?? 'MOCK-1001';

  void _scanNext() {
    setState(() {
      for (final it in _items) {
        if (it.state == ShipItemState.outOfStock) continue;
        if (it.scannedQty < it.requiredQty) {
          it.scannedQty++;
          it.state = it.scannedQty >= it.requiredQty
              ? ShipItemState.verified
              : ShipItemState.verifying;
          break;
        }
      }
    });
    if (_allDone) {
      showToast(context, '所有商品已处理，可以生成面单');
    }
  }

  void _toggleOutOfStock(ShipItem item) {
    setState(() {
      if (item.state == ShipItemState.outOfStock) {
        item.state = item.scannedQty >= item.requiredQty
            ? ShipItemState.verified
            : item.scannedQty > 0
            ? ShipItemState.verifying
            : ShipItemState.pending;
      } else {
        item.state = ShipItemState.outOfStock;
      }
    });
  }

  void _generateLabel() {
    final session = ShipSession(
      orderRef: _ref,
      operator: _mockOperators.first,
      scannedAt: '刚刚',
      totalItems: _items.fold(0, (s, it) => s + it.requiredQty),
      verifiedItems: _scanned,
      outOfStockItems: _items
          .where((it) => it.state == ShipItemState.outOfStock)
          .map((it) => it.name)
          .toList(),
      partial: _isPartial,
    );
    widget.onComplete?.call(session);
    showToast(
      context,
      _isPartial
          ? '${session.verifiedItems} 件已校验，$_outOfStockCount 项缺货，已生成部分发货面单'
          : '商品已全部校验，运单已发送到打印机',
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final progress = _required == 0
        ? 1.0
        : (_scanned / _required).clamp(0.0, 1.0);
    return AppPage(
      title: 'Ship Pilot · 验货',
      subtitle: '$_ref · 逐件扫码',
      leadingBack: true,
      brandTint: const Color(0xFFF1EAFE),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: [
                _ShipProgressCard(
                  scanned: _scanned,
                  required: _required,
                  outOfStock: _outOfStockCount,
                  progress: progress,
                  done: _allDone,
                ),
                if (_isPartial) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFF59E0B).withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          color: Color(0xFFB45309),
                          size: 17,
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            '部分发货模式',
                            style: TextStyle(
                              color: Color(0xFFB45309),
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          '$_outOfStockCount 项缺货',
                          style: const TextStyle(
                            color: Color(0xFFB45309),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                const _WorkbenchSectionHeader(title: '商品清单'),
                const SizedBox(height: 10),
                for (var i = 0; i < _items.length; i++) ...[
                  _ShipItemCard(
                    index: i + 1,
                    item: _items[i],
                    onToggleOutOfStock: () => _toggleOutOfStock(_items[i]),
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.15),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline_rounded,
                        color: AppColors.primary,
                        size: 16,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '点商品卡上的「缺货」按钮可标记跳过，剩余商品扫完后将生成部分发货面单。',
                          style: TextStyle(
                            color: AppColors.ink700,
                            fontSize: 12,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _allDone ? null : _scanNext,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        backgroundColor: Colors.white,
                        disabledBackgroundColor: AppColors.ink100,
                      ),
                      icon: const Icon(Icons.qr_code_scanner_rounded, size: 17),
                      label: Text(_allDone ? '已全部扫描' : '扫描商品条码'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed:
                          (_allDone && _hasAnyVerified) ||
                              (_isPartial && _hasAnyVerified)
                          ? _generateLabel
                          : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        backgroundColor: _isPartial
                            ? const Color(0xFFD97706)
                            : AppColors.primary,
                        disabledBackgroundColor: AppColors.primary.withValues(
                          alpha: 0.35,
                        ),
                        disabledForegroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.local_printshop_rounded, size: 17),
                      label: Text(_isPartial ? '部分发货 · 生成面单' : '完成 · 生成面单'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShipProgressCard extends StatelessWidget {
  const _ShipProgressCard({
    required this.scanned,
    required this.required,
    required this.outOfStock,
    required this.progress,
    required this.done,
  });
  final int scanned;
  final int required;
  final int outOfStock;
  final double progress;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final color = done ? AppColors.success : AppColors.primary;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.16),
            color.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  done ? Icons.check_circle_rounded : Icons.fact_check_rounded,
                  color: color,
                  size: 19,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      done ? '已全部处理' : '正在验货',
                      style: TextStyle(
                        color: color,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '已扫描 $scanned / $required 件${outOfStock > 0 ? "（$outOfStock 项缺货）" : ""}',
                      style: const TextStyle(
                        color: AppColors.ink600,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: TextStyle(
                  color: color,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.white.withValues(alpha: 0.6),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShipItemCard extends StatelessWidget {
  const _ShipItemCard({
    required this.index,
    required this.item,
    required this.onToggleOutOfStock,
  });
  final int index;
  final ShipItem item;
  final VoidCallback onToggleOutOfStock;

  @override
  Widget build(BuildContext context) {
    final state = item.state;
    final isOut = state == ShipItemState.outOfStock;
    final isDone = state == ShipItemState.verified;
    final isProgress = state == ShipItemState.verifying;
    final color = isOut
        ? const Color(0xFFB45309)
        : isDone
        ? AppColors.success
        : isProgress
        ? AppColors.primary
        : AppColors.ink400;
    final progress = item.requiredQty == 0
        ? 0.0
        : (item.scannedQty / item.requiredQty).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: isOut ? const Color(0xFFFEF3C7) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDone
              ? AppColors.success.withValues(alpha: 0.4)
              : isOut
              ? const Color(0xFFB45309).withValues(alpha: 0.3)
              : AppColors.border,
          width: (isDone || isOut) ? 1.3 : 1,
        ),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$index',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isOut ? const Color(0xFFB45309) : AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    decoration: isOut ? TextDecoration.lineThrough : null,
                    decorationColor: const Color(0xFFB45309),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                isOut
                    ? Icons.block_rounded
                    : isDone
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: color,
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 36),
            child: Row(
              children: [
                Text(
                  item.sku,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (!isOut)
                  Text(
                    '${item.scannedQty} / ${item.requiredQty}',
                    style: TextStyle(
                      color: color,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                  )
                else
                  const Text(
                    '缺货',
                    style: TextStyle(
                      color: Color(0xFFB45309),
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
              ],
            ),
          ),
          if (!isOut) ...[
            const SizedBox(height: 9),
            Padding(
              padding: const EdgeInsets.only(left: 36),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 5,
                  backgroundColor: AppColors.ink100,
                  valueColor: AlwaysStoppedAnimation(color),
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 36),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onToggleOutOfStock,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(34),
                      backgroundColor: Colors.white,
                      foregroundColor: isOut
                          ? AppColors.ink700
                          : const Color(0xFFB45309),
                      side: BorderSide(
                        color: isOut
                            ? AppColors.ink300
                            : const Color(0xFFB45309).withValues(alpha: 0.4),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    icon: Icon(
                      isOut ? Icons.undo_rounded : Icons.block_rounded,
                      size: 14,
                    ),
                    label: Text(
                      isOut ? '恢复' : '标记缺货',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ShipSession {
  ShipSession({
    required this.orderRef,
    required this.operator,
    required this.scannedAt,
    required this.totalItems,
    required this.verifiedItems,
    required this.outOfStockItems,
    required this.partial,
  });

  final String orderRef;
  final String operator;
  final String scannedAt;
  final int totalItems;
  final int verifiedItems;
  final List<String> outOfStockItems;
  final bool partial;
}

List<ShipSession> _seedShipSessions() => [
  ShipSession(
    orderRef: '#51515',
    operator: '李华',
    scannedAt: '10/06 02:09',
    totalItems: 3,
    verifiedItems: 3,
    outOfStockItems: const [],
    partial: false,
  ),
  ShipSession(
    orderRef: '#51420',
    operator: '张伟',
    scannedAt: '10/06 01:40',
    totalItems: 4,
    verifiedItems: 3,
    outOfStockItems: const ['Wireless Earbuds Pro'],
    partial: true,
  ),
  ShipSession(
    orderRef: '#51366',
    operator: '王芳',
    scannedAt: '09/06 14:22',
    totalItems: 2,
    verifiedItems: 2,
    outOfStockItems: const [],
    partial: false,
  ),
  ShipSession(
    orderRef: '#51299',
    operator: '李华',
    scannedAt: '08/06 04:11',
    totalItems: 5,
    verifiedItems: 4,
    outOfStockItems: const ['Phone Case Pro'],
    partial: true,
  ),
];

class ShipPilotScreen extends StatefulWidget {
  const ShipPilotScreen({super.key});

  @override
  State<ShipPilotScreen> createState() => _ShipPilotScreenState();
}

class _ShipPilotScreenState extends State<ShipPilotScreen> {
  late final List<ShipSession> _sessions = _seedShipSessions();
  final _manualCtrl = TextEditingController();
  bool? _filter; // null=all, false=complete, true=partial

  @override
  void dispose() {
    _manualCtrl.dispose();
    super.dispose();
  }

  List<ShipSession> get _filtered => _filter == null
      ? _sessions
      : _sessions.where((s) => s.partial == _filter).toList();

  int get _totalToday => _sessions.length;
  int get _completeToday => _sessions.where((s) => !s.partial).length;
  int get _partialToday => _sessions.where((s) => s.partial).length;

  void _startVerify({StoreOrder? order, String? ref}) async {
    final result = await Navigator.of(context).push<ShipSession>(
      MaterialPageRoute(
        builder: (_) => ShipPilotMockScreen(
          order: order,
          onComplete: (s) => Navigator.of(context).pop(s),
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() => _sessions.insert(0, result));
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Ship Pilot',
      subtitle: '扫订单 → 逐件验货 → 生成面单',
      leadingBack: true,
      brandTint: const Color(0xFFF1EAFE),
      action: IconButton(
        tooltip: '筛选',
        icon: const Icon(Icons.tune_rounded),
        onPressed: () => showToast(context, '筛选（mock）'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _ShipScanHero(
            manualCtrl: _manualCtrl,
            onScan: () => _startVerify(),
            onSubmit: (v) {
              if (v.trim().isEmpty) return;
              _manualCtrl.clear();
              _startVerify(ref: v.trim());
            },
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _StatChip(
                  label: '今日',
                  value: '$_totalToday',
                  color: AppColors.ink700,
                  active: _filter == null,
                  onTap: () => setState(() => _filter = null),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _StatChip(
                  label: '完整',
                  value: '$_completeToday',
                  color: AppColors.success,
                  active: _filter == false,
                  onTap: () =>
                      setState(() => _filter = _filter == false ? null : false),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _StatChip(
                  label: '部分发货',
                  value: '$_partialToday',
                  color: const Color(0xFFD97706),
                  active: _filter == true,
                  onTap: () =>
                      setState(() => _filter = _filter == true ? null : true),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(child: _WorkbenchSectionHeader(title: '验货历史')),
              Text(
                '${_filtered.length} 条',
                style: const TextStyle(
                  color: AppColors.ink500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: _EmptyMini(text: '当前筛选下暂无验货记录'),
            )
          else
            for (final s in _filtered) ...[
              _ShipSessionRow(
                session: s,
                onTap: () => _showSessionActions(context, s),
              ),
              const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }

  void _showSessionActions(BuildContext context, ShipSession s) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: s.partial
                          ? const Color(0xFFD97706).withValues(alpha: 0.14)
                          : AppColors.success.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      s.partial
                          ? Icons.warning_amber_rounded
                          : Icons.check_circle_rounded,
                      color: s.partial
                          ? const Color(0xFFD97706)
                          : AppColors.success,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.orderRef,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            const Icon(
                              Icons.person_outline_rounded,
                              size: 12,
                              color: AppColors.ink500,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              s.operator,
                              style: const TextStyle(
                                color: AppColors.ink600,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              s.scannedAt,
                              style: const TextStyle(
                                color: AppColors.ink500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (s.outOfStockItems.isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '缺货商品',
                        style: TextStyle(
                          color: Color(0xFFB45309),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      for (final item in s.outOfStockItems)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            '• $item',
                            style: const TextStyle(
                              color: Color(0xFF92400E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 8),
              const Divider(height: 1, color: AppColors.ink200),
              _ActionRow(
                icon: Icons.print_rounded,
                label: '重新打印面单',
                onTap: () {
                  Navigator.pop(sheetCtx);
                  showToast(context, '${s.orderRef} 面单已重新发送');
                },
              ),
              _ActionRow(
                icon: Icons.fact_check_rounded,
                label: '重新验货',
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _startVerify(ref: s.orderRef);
                },
              ),
              if (s.partial)
                _ActionRow(
                  icon: Icons.add_box_outlined,
                  label: '为缺货商品补单',
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    showToast(
                      context,
                      '已为 ${s.outOfStockItems.length} 项缺货创建补单',
                    );
                  },
                ),
              _ActionRow(
                icon: Icons.delete_outline_rounded,
                label: '从历史移除',
                destructive: true,
                onTap: () {
                  Navigator.pop(sheetCtx);
                  setState(() => _sessions.remove(s));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShipScanHero extends StatelessWidget {
  const _ShipScanHero({
    required this.manualCtrl,
    required this.onScan,
    required this.onSubmit,
  });
  final TextEditingController manualCtrl;
  final VoidCallback onScan;
  final ValueChanged<String> onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withValues(alpha: 0.32),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: InkWell(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              onTap: onScan,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 22,
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.08),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 60,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.fact_check_rounded,
                            color: Color(0xFF6D28D9),
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      '点击扫描订单条码开始验货',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '扫码后逐件校验商品，全部确认再打面单',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 0, 8, 12),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: manualCtrl,
                      onSubmitted: onSubmit,
                      decoration: InputDecoration(
                        hintText: '或手动输入订单号',
                        prefixIcon: const Icon(
                          Icons.keyboard_rounded,
                          size: 18,
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: '确认',
                  icon: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                  ),
                  onPressed: () => onSubmit(manualCtrl.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShipSessionRow extends StatelessWidget {
  const _ShipSessionRow({required this.session, required this.onTap});
  final ShipSession session;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final partial = session.partial;
    final color = partial ? const Color(0xFFD97706) : AppColors.success;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: partial ? color.withValues(alpha: 0.3) : AppColors.border,
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  partial
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle_rounded,
                  color: color,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          session.orderRef,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            partial ? '部分发货' : '完整',
                            style: TextStyle(
                              color: color,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.person_outline_rounded,
                          size: 11,
                          color: AppColors.ink400,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          session.operator,
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          session.scannedAt,
                          style: const TextStyle(
                            color: AppColors.ink400,
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 13,
                          color: color,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${session.verifiedItems} / ${session.totalItems} 件已验',
                          style: TextStyle(
                            color: color,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (partial) ...[
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              '缺：${session.outOfStockItems.join("、")}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.ink500,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.ink400,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MockFlowScreen extends StatelessWidget {
  const MockFlowScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.steps,
    required this.actions,
  });

  final String title;
  final String subtitle;
  final List<String> steps;
  final List<QuickAction> actions;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: title,
      subtitle: subtitle,
      leadingBack: true,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
              boxShadow: AppShadows.soft,
            ),
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                for (var i = 0; i < steps.length; i++)
                  StepTile(
                    index: i + 1,
                    title: steps[i],
                    active: i == 0,
                    completed: false,
                    isLast: i == steps.length - 1,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ActionRow(actions: actions),
        ],
      ),
    );
  }
}

class MockListScreen extends StatelessWidget {
  const MockListScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.items,
    required this.scanContext,
  });

  final String title;
  final String subtitle;
  final List<String> items;
  final String scanContext;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: title,
      subtitle: subtitle,
      leadingBack: true,
      action: IconButton(
        onPressed: () => showScanSheet(context, contextName: scanContext),
        icon: const Icon(Icons.qr_code_scanner_rounded),
        tooltip: '扫码',
      ),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SearchPanel(
            hint: '输入关键字或调用相机',
            onCamera: () => showScanSheet(context, contextName: scanContext),
          ),
          const SizedBox(height: 16),
          for (final item in items) ...[
            _ListItemCard(title: item, subtitle: 'Mock 数据 · 点击后续可进入详情'),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _ListItemCard extends StatelessWidget {
  const _ListItemCard({required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.ink400),
            ],
          ),
        ),
      ),
    );
  }
}

class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.action,
    this.leadingBack = false,
    this.titleImageAsset,
    this.titleImageHeight = 26,
    this.brandTint = const Color(0xFFE7EEFF),
  });

  final String title;
  final String subtitle;
  final Widget child;
  final Widget? action;
  final bool leadingBack;
  final String? titleImageAsset;
  final double titleImageHeight;

  /// 顶部柔和品牌色 tint —— 给每个 tab/详情页加一层轻品牌存在感。
  /// 默认是品牌蓝的极浅色，可被特定页面覆盖（如 Copilot/服务用紫/青）。
  final Color brandTint;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        toolbarHeight: titleImageAsset != null ? 72 : kToolbarHeight,
        backgroundColor: brandTint,
        surfaceTintColor: brandTint,
        leading: leadingBack
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        titleSpacing: leadingBack ? 0 : 20,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (titleImageAsset != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Image.asset(
                  titleImageAsset!,
                  height: titleImageHeight,
                  fit: BoxFit.contain,
                  alignment: Alignment.centerLeft,
                ),
              )
            else
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink900,
                  fontSize: 17,
                  letterSpacing: -0.2,
                ),
              ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(color: AppColors.ink500, fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        actions: action == null ? null : [action!, const SizedBox(width: 4)],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [brandTint, AppColors.background],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.0, 0.22],
          ),
        ),
        child: child,
      ),
    );
  }
}

class ActivityFeed extends StatelessWidget {
  const ActivityFeed({super.key, required this.items});
  final List<ActivityItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            items[i],
            if (i != items.length - 1)
              const Divider(height: 1, indent: 64, endIndent: 16),
          ],
        ],
      ),
    );
  }
}

class ActivityItem extends StatelessWidget {
  const ActivityItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    this.tone = StatusTone.blue,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String timeAgo;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final color = _toneColor(tone);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.ink500, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            timeAgo,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class ShipmentCard extends StatelessWidget {
  const ShipmentCard({
    super.key,
    required this.shipmentNo,
    required this.orderNo,
    required this.status,
    required this.carrier,
    required this.destination,
    required this.onTap,
    this.statusTone = StatusTone.blue,
  });

  final String shipmentNo;
  final String orderNo;
  final String status;
  final String carrier;
  final String destination;
  final VoidCallback onTap;
  final StatusTone statusTone;

  @override
  Widget build(BuildContext context) {
    final color = _toneColor(statusTone);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      Icons.local_shipping_rounded,
                      color: color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          shipmentNo,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          orderNo,
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(height: 1, color: AppColors.ink100),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.business_rounded,
                    size: 14,
                    color: AppColors.ink400,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    carrier,
                    style: const TextStyle(
                      color: AppColors.ink600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.place_outlined,
                    size: 14,
                    color: AppColors.ink400,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    destination,
                    style: const TextStyle(
                      color: AppColors.ink600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InvoiceTile extends StatelessWidget {
  const InvoiceTile({
    super.key,
    required this.invoiceNo,
    required this.amount,
    required this.status,
    required this.onTap,
    this.statusTone = StatusTone.blue,
  });

  final String invoiceNo;
  final String amount;
  final String status;
  final VoidCallback onTap;
  final StatusTone statusTone;

  @override
  Widget build(BuildContext context) {
    final color = _toneColor(statusTone);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(Icons.receipt_long_rounded, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      invoiceNo,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      amount,
                      style: const TextStyle(
                        color: AppColors.ink600,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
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

class SearchPanel extends StatelessWidget {
  const SearchPanel({super.key, required this.hint, required this.onCamera});

  final String hint;
  final VoidCallback onCamera;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: AppShadows.soft,
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: hint,
                prefixIcon: const Icon(Icons.search_rounded),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Material(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onCamera,
            child: const SizedBox(
              width: 50,
              height: 50,
              child: Icon(
                Icons.camera_alt_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ActionRow extends StatelessWidget {
  const ActionRow({super.key, required this.actions});

  final List<QuickAction> actions;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final action in actions)
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: action.onPressed,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(action.icon, size: 17, color: AppColors.primary),
                    const SizedBox(width: 7),
                    Text(
                      action.label,
                      style: const TextStyle(
                        color: AppColors.ink800,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class LargeActionCard extends StatelessWidget {
  const LargeActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onPressed,
    this.tone = AppColors.primary,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onPressed;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      tone.withValues(alpha: 0.2),
                      tone.withValues(alpha: 0.08),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: tone, size: 26),
              ),
              const Spacer(),
              const Icon(
                Icons.arrow_outward_rounded,
                color: AppColors.ink400,
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 18,
              color: AppColors.ink900,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.ink500,
              fontSize: 13,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: tone,
              minimumSize: const Size.fromHeight(46),
            ),
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}

class StepTile extends StatelessWidget {
  const StepTile({
    super.key,
    required this.index,
    required this.title,
    required this.active,
    this.completed = false,
    this.isLast = false,
  });

  final int index;
  final String title;
  final bool active;
  final bool completed;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final color = completed
        ? AppColors.success
        : active
        ? AppColors.primary
        : AppColors.ink200;
    final fg = completed || active ? Colors.white : AppColors.ink500;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 44,
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    boxShadow: active
                        ? [
                            BoxShadow(
                              color: color.withValues(alpha: 0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: completed
                      ? const Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: Colors.white,
                        )
                      : Text(
                          '$index',
                          style: TextStyle(
                            color: fg,
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: AppColors.ink200,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(8, 6, 8, isLast ? 6 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: active ? AppColors.ink900 : AppColors.ink700,
                      fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  if (active) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.play_arrow_rounded,
                                color: AppColors.primary,
                                size: 12,
                              ),
                              SizedBox(width: 3),
                              Text(
                                '进行中',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailBlock extends StatelessWidget {
  const DetailBlock({super.key, required this.title, required this.rows});

  final String title;
  final List<DetailRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 3,
                height: 14,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink900,
                  fontSize: 14.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final row in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 86,
                    child: Text(
                      row.label,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      row.value,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink800,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class StatusBanner extends StatelessWidget {
  const StatusBanner({super.key, required this.label, required this.tone});

  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) {
    final color = _toneColor(tone);
    final icon = switch (tone) {
      StatusTone.blue => Icons.info_outline_rounded,
      StatusTone.green => Icons.check_circle_outline_rounded,
      StatusTone.orange => Icons.warning_amber_rounded,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.13),
            color.withValues(alpha: 0.06),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: color.withValues(alpha: 0.28)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductScanTile extends StatelessWidget {
  const ProductScanTile({
    super.key,
    required this.name,
    required this.sku,
    required this.requiredQty,
    required this.scannedQty,
  });

  final String name;
  final String sku;
  final int requiredQty;
  final int scannedQty;

  @override
  Widget build(BuildContext context) {
    final complete = scannedQty >= requiredQty;
    final color = complete ? AppColors.success : AppColors.ink400;
    final progress = requiredQty == 0
        ? 0.0
        : (scannedQty / requiredQty).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: complete
              ? AppColors.success.withValues(alpha: 0.4)
              : AppColors.border,
        ),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  complete
                      ? Icons.check_circle_rounded
                      : Icons.inventory_2_rounded,
                  color: color,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink900,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      sku,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$scannedQty/$requiredQty',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: AppColors.ink100,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.tone = AppColors.primary,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color tone;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: trailing == null ? (onTap ?? () {}) : null,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: tone.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: tone, size: 19),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink900,
                      fontSize: 14.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            trailing ??
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.ink400,
                ),
          ],
        ),
      ),
    );
  }
}

class _FaceIdSettingsTile extends StatefulWidget {
  const _FaceIdSettingsTile();

  @override
  State<_FaceIdSettingsTile> createState() => _FaceIdSettingsTileState();
}

class _FaceIdSettingsTileState extends State<_FaceIdSettingsTile> {
  bool _enabled = true;

  @override
  Widget build(BuildContext context) {
    return SettingsTile(
      icon: Icons.fingerprint_rounded,
      tone: const Color(0xFF8B5CF6),
      title: 'Face ID / Touch ID',
      subtitle: '快速解锁和敏感操作确认',
      trailing: Switch.adaptive(
        value: _enabled,
        activeThumbColor: AppColors.primary,
        onChanged: (v) => setState(() => _enabled = v),
      ),
    );
  }
}

class Feature {
  const Feature(this.title, this.subtitle, this.icon, this.page, this.accent);

  final String title;
  final String subtitle;
  final IconData icon;
  final FeaturePage page;
  final Color accent;
}

class QuickAction {
  const QuickAction(this.label, this.icon, this.onPressed);

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
}

class DetailRow {
  const DetailRow(this.label, this.value);

  final String label;
  final String value;
}

enum StatusTone { blue, green, orange }

Color _toneColor(StatusTone tone) => switch (tone) {
  StatusTone.blue => AppColors.primary,
  StatusTone.green => AppColors.success,
  StatusTone.orange => AppColors.warning,
};

enum FeaturePage {
  createShipment,
  shipmentSearch,
  shipmentDetail,
  labelReprint,
  storeOrders,
  printPilot,
  shipPilot,
  tickets,
  invoices,
  invoiceDetail,
  returnPackages,
  pickupService,
  cameraRecognition,
  quotes,
  addressBook,
}

TextStyle sectionTitle(BuildContext context) {
  return const TextStyle(
    fontWeight: FontWeight.w800,
    color: AppColors.ink900,
    fontSize: 16,
    letterSpacing: -0.2,
  );
}

void openFeature(BuildContext context, FeaturePage page) {
  Navigator.of(context).push(
    PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, animation, secondaryAnimation) =>
          FeatureScreen(page: page),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.04, 0),
            end: Offset.zero,
          ).animate(curved),
          child: FadeTransition(opacity: curved, child: child),
        );
      },
    ),
  );
}

void showScanSheet(BuildContext context, {String contextName = 'GLOBAL'}) {
  final scenes = <(String, String, IconData, Color)>[
    ('SHIPMENT_SEARCH', '查寄件', Icons.local_shipping_rounded, Color(0xFF2563EB)),
    ('PRINT_PILOT', '扫码打单', Icons.print_rounded, Color(0xFF8B5CF6)),
    ('TICKET_SEARCH', '查售后', Icons.support_agent_rounded, Color(0xFFEC4899)),
  ];
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.qr_code_scanner_rounded,
                  color: AppColors.primary,
                  size: 19,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  '扫一扫',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                    color: AppColors.ink900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            '选择扫描场景，识别后自动跳转',
            style: TextStyle(color: AppColors.ink500, fontSize: 12.5),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              for (var i = 0; i < scenes.length; i++) ...[
                Expanded(
                  child: _ScanSceneCard(
                    label: scenes[i].$2,
                    icon: scenes[i].$3,
                    tone: scenes[i].$4,
                    onTap: () {
                      Navigator.pop(context);
                      showToast(context, '${scenes[i].$1} 已识别：S365000128');
                    },
                  ),
                ),
                if (i != scenes.length - 1) const SizedBox(width: 10),
              ],
            ],
          ),
        ],
      ),
    ),
  );
}

class _ScanSceneCard extends StatelessWidget {
  const _ScanSceneCard({
    required this.label,
    required this.icon,
    required this.tone,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final Color tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      tone.withValues(alpha: 0.18),
                      tone.withValues(alpha: 0.06),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: tone, size: 22),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showRecognitionResult(BuildContext context, String type) {
  final content = switch (type) {
    'REFERENCE' => 'Reference: PO-2026-00128\n置信度: 0.94',
    'INVOICE_NO' => 'Invoice No: INV-202605-001\n置信度: 0.91',
    _ =>
      'John Smith\n+33 1 00 00 00 00\n1 Rue Example, 75001 Paris, FR\n置信度: 0.88',
  };
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: AppColors.success,
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$type 识别结果',
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                color: AppColors.ink900,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
      content: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.ink100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          content,
          style: const TextStyle(
            color: AppColors.ink800,
            height: 1.5,
            fontSize: 13,
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            showToast(context, '识别结果已填入表单');
          },
          child: const Text('确认填入'),
        ),
      ],
    ),
  );
}

// ---------------- After-Sales (SAV) Ticket System ----------------

enum TicketStatus { created, inProgress, closed }

enum TicketResolution { none, delivered, returnedToSender, refused }

enum TicketCause {
  deliveryDispute,
  delayed,
  paeMonitor,
  damaged,
  lost,
  addressIssue,
  labelIssue,
}

extension on TicketStatus {
  String get label => switch (this) {
    TicketStatus.created => '已创建',
    TicketStatus.inProgress => '处理中',
    TicketStatus.closed => '已关闭',
  };
  Color get color => switch (this) {
    TicketStatus.created => const Color(0xFF8B5CF6),
    TicketStatus.inProgress => const Color(0xFFF59E0B),
    TicketStatus.closed => AppColors.success,
  };
}

extension on TicketCause {
  String get label => switch (this) {
    TicketCause.deliveryDispute => '配送争议',
    TicketCause.delayed => '包裹延误',
    TicketCause.paeMonitor => 'PAE 待跟进',
    TicketCause.damaged => '包裹破损',
    TicketCause.lost => '包裹丢失',
    TicketCause.addressIssue => '地址问题',
    TicketCause.labelIssue => '面单问题',
  };
}

extension on TicketResolution {
  String? get label => switch (this) {
    TicketResolution.none => null,
    TicketResolution.delivered => '已送达',
    TicketResolution.returnedToSender => '退回寄件人',
    TicketResolution.refused => '已拒收',
  };
  Color get color => switch (this) {
    TicketResolution.none => AppColors.ink400,
    TicketResolution.delivered => AppColors.success,
    TicketResolution.returnedToSender => const Color(0xFFEF4444),
    TicketResolution.refused => const Color(0xFFF59E0B),
  };
}

class TicketComment {
  const TicketComment({
    required this.author,
    required this.time,
    required this.message,
    this.isSystem = false,
  });
  final String author;
  final String time;
  final String message;
  final bool isSystem;
}

class TicketAttachment {
  const TicketAttachment({
    required this.label,
    required this.required,
    this.filename,
    this.uploadedBy,
    this.uploadedAt,
  });
  final String label;
  final bool required;
  final String? filename;
  final String? uploadedBy;
  final String? uploadedAt;
}

class TicketTrackingEvent {
  const TicketTrackingEvent({
    required this.time,
    required this.message,
    this.isLatest = false,
  });
  final String time;
  final String message;
  final bool isLatest;
}

class Ticket {
  const Ticket({
    required this.id,
    required this.trackingNumber,
    required this.recipientName,
    required this.recipientCompany,
    required this.cause,
    required this.claimDate,
    required this.createDate,
    required this.status,
    required this.resolution,
    required this.carrier,
    required this.carrierColor,
    required this.description,
    required this.senderAddress,
    required this.recipientAddress,
    required this.pickupPoint,
    required this.declaredWeight,
    required this.billedWeight,
    required this.totalAmount,
    required this.comments,
    required this.attachments,
    required this.tracking,
  });

  final String id;
  final String trackingNumber;
  final String recipientName;
  final String recipientCompany;
  final TicketCause cause;
  final String claimDate;
  final String createDate;
  final TicketStatus status;
  final TicketResolution resolution;
  final String carrier;
  final Color carrierColor;
  final String description;
  final String senderAddress;
  final String recipientAddress;
  final String? pickupPoint;
  final String declaredWeight;
  final String billedWeight;
  final String totalAmount;
  final List<TicketComment> comments;
  final List<TicketAttachment> attachments;
  final List<TicketTrackingEvent> tracking;
}

const _ticketBrandTint = Color(0xFFFEE9F1);

const _ticketMocks = <Ticket>[
  Ticket(
    id: '72288186',
    trackingNumber: '72288186',
    recipientName: 'BELZUNCE PRUDENCE',
    recipientCompany: 'BELZUNCE PRUDENCE',
    cause: TicketCause.deliveryDispute,
    claimDate: '2026-06-09',
    createDate: '2026-05-20',
    status: TicketStatus.inProgress,
    resolution: TicketResolution.returnedToSender,
    carrier: 'Mondial Relay',
    carrierColor: Color(0xFFE53935),
    description:
        '收到退件后发现并非原本寄出的物品。原寄件为一批油漆（详见随附发票），但收到的退件中却是一件背心服装（详见随附照片）。请协助核查并告知后续处理方案。',
    senderAddress:
        'SEVIRA KIDS\nNEXT-1 GROUP, 7 Rue du Four Saint-Jacques\n60200 Compiègne, FR\n0360455535 · contact@sevirakids.com',
    recipientAddress:
        'BELZUNCE PRUDENCE\n7 Rue Mazel\n55100 Verdun, FR\n0780402656',
    pickupPoint:
        'FR-032530 · Locker Carrefour Express 55100\n7 Rue Mazel, 55100 Verdun',
    declaredWeight: '0.45 kg',
    billedWeight: '0.45 kg',
    totalAmount: 'EUR 4.12',
    comments: [
      TicketComment(
        author: 'cindy_pfs',
        time: '2026-06-09 19:08',
        message: '已向承运商发起退件投诉',
        isSystem: false,
      ),
    ],
    attachments: [
      TicketAttachment(
        label: '商业发票',
        required: true,
        filename: 'FA211753.pdf',
        uploadedBy: 'cindy_pfs',
        uploadedAt: '2026-06-09 07:07',
      ),
      TicketAttachment(label: '配送争议证明', required: true),
      TicketAttachment(
        label: '其他附件',
        required: false,
        filename: '994dd33f-87b3-48e2-baab.jpg',
        uploadedBy: 'cindy_pfs',
        uploadedAt: '2026-06-09 07:07',
      ),
    ],
    tracking: [
      TicketTrackingEvent(
        time: '2026-06-05 11:35:49',
        message: '包裹已送达寄件人',
        isLatest: true,
      ),
      TicketTrackingEvent(time: '2026-06-03 14:43:24', message: '包裹准备退回'),
      TicketTrackingEvent(
        time: '2026-06-03 14:42:53',
        message: '包裹已退回 Smarty365 仓库',
      ),
      TicketTrackingEvent(time: '2026-05-29 17:04:00', message: '拒收 / 暂存'),
      TicketTrackingEvent(time: '2026-05-29 17:04:00', message: 'MR 已接管（重新贴标）'),
      TicketTrackingEvent(time: '2026-05-29 17:04:00', message: '包裹正在退回寄件人途中'),
      TicketTrackingEvent(time: '2026-05-29 17:02:00', message: '包裹已在站点收取'),
    ],
  ),
  Ticket(
    id: '00KXVKLN',
    trackingNumber: '00KXVKLN',
    recipientName: 'Annie Flore Ibinga',
    recipientCompany: 'Annie Flore',
    cause: TicketCause.deliveryDispute,
    claimDate: '2026-06-03',
    createDate: '2026-05-18',
    status: TicketStatus.inProgress,
    resolution: TicketResolution.delivered,
    carrier: 'Colissimo',
    carrierColor: Color(0xFFFFB300),
    description: '客户反映签收人非本人，需要承运商提供签收凭证。',
    senderAddress: 'SEVIRA KIDS\nCompiègne, FR',
    recipientAddress: 'Annie Flore Ibinga\nParis, FR',
    pickupPoint: null,
    declaredWeight: '1.2 kg',
    billedWeight: '1.2 kg',
    totalAmount: 'EUR 7.20',
    comments: [],
    attachments: [TicketAttachment(label: '签收凭证', required: true)],
    tracking: [
      TicketTrackingEvent(
        time: '2026-06-01 09:12',
        message: '已签收',
        isLatest: true,
      ),
    ],
  ),
  Ticket(
    id: '72065183',
    trackingNumber: '72065183',
    recipientName: 'CECILIA KOUAME AMENAN',
    recipientCompany: 'CECILIA KOUAME',
    cause: TicketCause.delayed,
    claimDate: '2026-06-03',
    createDate: '2026-05-22',
    status: TicketStatus.inProgress,
    resolution: TicketResolution.none,
    carrier: 'Mondial Relay',
    carrierColor: Color(0xFFE53935),
    description: '客户反映包裹超过预计送达时间 5 天，请协查物流节点。',
    senderAddress: 'SEVIRA KIDS\nCompiègne, FR',
    recipientAddress: 'Abidjan, Côte d\'Ivoire',
    pickupPoint: null,
    declaredWeight: '2.4 kg',
    billedWeight: '2.4 kg',
    totalAmount: 'EUR 18.50',
    comments: [],
    attachments: [],
    tracking: [],
  ),
  Ticket(
    id: '71066938',
    trackingNumber: '71066938',
    recipientName: 'EMILE GUENIAT',
    recipientCompany: 'EMILE GUENIAT',
    cause: TicketCause.paeMonitor,
    claimDate: '2026-06-01',
    createDate: '2026-05-15',
    status: TicketStatus.created,
    resolution: TicketResolution.none,
    carrier: 'Mondial Relay',
    carrierColor: Color(0xFFE53935),
    description: 'PAE 节点超过 48 小时未更新，请承运商跟进。',
    senderAddress: 'SEVIRA KIDS',
    recipientAddress: 'Lyon, FR',
    pickupPoint: null,
    declaredWeight: '0.8 kg',
    billedWeight: '0.8 kg',
    totalAmount: 'EUR 5.30',
    comments: [],
    attachments: [],
    tracking: [],
  ),
  Ticket(
    id: '71994113',
    trackingNumber: '71994113',
    recipientName: 'Kelly Martins',
    recipientCompany: 'Kelly Martins',
    cause: TicketCause.delayed,
    claimDate: '2026-05-28',
    createDate: '2026-05-10',
    status: TicketStatus.closed,
    resolution: TicketResolution.returnedToSender,
    carrier: 'Mondial Relay',
    carrierColor: Color(0xFFE53935),
    description: '客户长期未取件，包裹按流程退回寄件人。',
    senderAddress: 'SEVIRA KIDS',
    recipientAddress: 'Bordeaux, FR',
    pickupPoint: null,
    declaredWeight: '0.3 kg',
    billedWeight: '0.3 kg',
    totalAmount: 'EUR 3.10',
    comments: [],
    attachments: [],
    tracking: [],
  ),
];

class TicketListScreen extends StatefulWidget {
  const TicketListScreen({super.key});

  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  TicketStatus? _filter;

  List<Ticket> get _filtered => _filter == null
      ? _ticketMocks
      : _ticketMocks.where((t) => t.status == _filter).toList();

  int _count(TicketStatus? s) => s == null
      ? _ticketMocks.length
      : _ticketMocks.where((t) => t.status == s).length;

  @override
  Widget build(BuildContext context) {
    final tabs = <(TicketStatus?, String)>[
      (null, '全部'),
      (TicketStatus.created, '已创建'),
      (TicketStatus.inProgress, '处理中'),
      (TicketStatus.closed, '已关闭'),
    ];

    return AppPage(
      title: '售后',
      subtitle: '查询、创建和回复 SAV Ticket',
      leadingBack: true,
      brandTint: _ticketBrandTint,
      action: IconButton(
        tooltip: '扫码查',
        icon: const Icon(Icons.qr_code_scanner_rounded),
        onPressed: () => showToast(context, 'SAV 扫码（mock）'),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: SearchPanel(
              hint: '运单号 / 收件人 / 公司',
              onCamera: () => showToast(context, '已扫描 SAV 单号'),
            ),
          ),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (_, i) {
                final (st, label) = tabs[i];
                final active = _filter == st;
                return _TicketFilterChip(
                  label: '$label · ${_count(st)}',
                  active: active,
                  onTap: () => setState(() => _filter = st),
                );
              },
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemCount: tabs.length,
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _filtered.isEmpty
                ? const _TicketEmpty()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    itemCount: _filtered.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (_, i) => _TicketRow(
                      ticket: _filtered[i],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              TicketDetailScreen(ticket: _filtered[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _TicketFilterChip extends StatelessWidget {
  const _TicketFilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? AppColors.primary : Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: active ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : AppColors.ink700,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _TicketEmpty extends StatelessWidget {
  const _TicketEmpty();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.ink100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.inbox_rounded,
              color: AppColors.ink400,
              size: 32,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            '该状态下暂无 Ticket',
            style: TextStyle(color: AppColors.ink500, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _TicketRow extends StatelessWidget {
  const _TicketRow({required this.ticket, required this.onTap});
  final Ticket ticket;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final resolutionLabel = ticket.resolution.label;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: ticket.status.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      ticket.status.label,
                      style: TextStyle(
                        color: ticket.status.color,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      ticket.recipientName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  if (resolutionLabel != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: ticket.resolution.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        resolutionLabel,
                        style: TextStyle(
                          color: ticket.resolution.color,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    size: 13,
                    color: AppColors.ink500,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      ticket.cause.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink700,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '申诉 ${ticket.claimDate.substring(5)}',
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(height: 1, color: AppColors.ink100),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: ticket.carrierColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${ticket.trackingNumber} · ${ticket.carrier}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.ink400,
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TicketDetailScreen extends StatelessWidget {
  const TicketDetailScreen({super.key, required this.ticket});
  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    final resolutionLabel = ticket.resolution.label;
    return DefaultTabController(
      length: 2,
      child: AppPage(
        title: ticket.id,
        subtitle: '${ticket.cause.label} · ${ticket.carrier}',
        leadingBack: true,
        brandTint: _ticketBrandTint,
        action: IconButton(
          tooltip: '更多',
          icon: const Icon(Icons.more_horiz_rounded),
          onPressed: () => showToast(context, '更多操作（mock）'),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: _TicketStatusBanner(
                status: ticket.status,
                resolution: ticket.resolution,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.ink100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: AppShadows.soft,
                ),
                indicatorPadding: const EdgeInsets.all(4),
                dividerColor: Colors.transparent,
                labelColor: AppColors.ink900,
                unselectedLabelColor: AppColors.ink500,
                labelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                tabs: const [
                  Tab(text: '售后详情'),
                  Tab(text: '包裹详情'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                children: [
                  _TicketSavTab(
                    ticket: ticket,
                    resolutionLabel: resolutionLabel,
                  ),
                  _TicketColisTab(ticket: ticket),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TicketStatusBanner extends StatelessWidget {
  const _TicketStatusBanner({required this.status, required this.resolution});
  final TicketStatus status;
  final TicketResolution resolution;

  @override
  Widget build(BuildContext context) {
    final color = status.color;
    final hasResolution = resolution.label != null;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.16),
            color.withValues(alpha: 0.06),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              switch (status) {
                TicketStatus.created => Icons.fiber_new_rounded,
                TicketStatus.inProgress => Icons.timelapse_rounded,
                TicketStatus.closed => Icons.check_circle_outline_rounded,
              },
              color: color,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              status.label,
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          if (hasResolution)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: resolution.color.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                resolution.label!,
                style: TextStyle(
                  color: resolution.color,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TicketSavTab extends StatelessWidget {
  const _TicketSavTab({required this.ticket, required this.resolutionLabel});
  final Ticket ticket;
  final String? resolutionLabel;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        _SectionCard(
          title: '基本信息',
          icon: Icons.info_outline_rounded,
          children: [
            _kv('申诉日期', ticket.claimDate),
            _kv('问题原因', ticket.cause.label),
            _kv('包裹创建', ticket.createDate),
            _kv('预计回复', '—'),
            _kv('关闭日期', '—'),
          ],
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: '问题描述',
          icon: Icons.description_outlined,
          children: [
            Text(
              ticket.description,
              style: const TextStyle(
                color: AppColors.ink700,
                fontSize: 13,
                height: 1.55,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _MiniColisCard(ticket: ticket),
        const SizedBox(height: 12),
        _SectionCard(
          title: '历史记录',
          icon: Icons.forum_outlined,
          children: [
            if (ticket.comments.isEmpty)
              const _EmptyMini(text: '暂无回复记录')
            else
              for (final c in ticket.comments) _CommentBubble(comment: c),
            const SizedBox(height: 10),
            _CommentInput(onSend: (text) => showToast(context, '回复已发送：$text')),
          ],
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: '附件',
          icon: Icons.attach_file_rounded,
          trailing: Text(
            '${ticket.attachments.where((a) => a.filename != null).length}/${ticket.attachments.length}',
            style: const TextStyle(
              color: AppColors.ink500,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          children: [
            for (final a in ticket.attachments) _AttachmentRow(attachment: a),
          ],
        ),
      ],
    );
  }
}

class _MiniColisCard extends StatelessWidget {
  const _MiniColisCard({required this.ticket});
  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ticket.carrierColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.local_shipping_rounded,
                  color: ticket.carrierColor,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ticket.trackingNumber,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${ticket.carrier} · ${ticket.billedWeight} · ${ticket.totalAmount}',
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => showToast(context, '已查看面单'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(38),
                    backgroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.description_outlined, size: 15),
                  label: const Text('面单'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => showToast(context, '已发送到默认打印机'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(38),
                  ),
                  icon: const Icon(Icons.print_rounded, size: 15),
                  label: const Text('打印'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CommentBubble extends StatelessWidget {
  const _CommentBubble({required this.comment});
  final TicketComment comment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primaryLight, AppColors.accent],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              comment.author.substring(0, 2).toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        comment.author,
                        style: const TextStyle(
                          color: AppColors.ink900,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      comment.time,
                      style: const TextStyle(
                        color: AppColors.ink400,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.ink100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    comment.message,
                    style: const TextStyle(
                      color: AppColors.ink800,
                      fontSize: 12.5,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CommentInput extends StatefulWidget {
  const _CommentInput({required this.onSend});
  final ValueChanged<String> onSend;

  @override
  State<_CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends State<_CommentInput> {
  final _ctrl = TextEditingController();
  bool _has = false;

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() {
      final has = _ctrl.text.trim().isNotEmpty;
      if (has != _has) setState(() => _has = has);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _ctrl,
              minLines: 1,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: '输入回复内容…',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                fillColor: Colors.transparent,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
                hintStyle: TextStyle(color: AppColors.ink400, fontSize: 13),
              ),
              style: const TextStyle(fontSize: 13),
            ),
          ),
          Material(
            color: _has ? AppColors.primary : AppColors.ink300,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _has
                  ? () {
                      widget.onSend(_ctrl.text.trim());
                      _ctrl.clear();
                    }
                  : null,
              child: const SizedBox(
                width: 36,
                height: 36,
                child: Icon(Icons.send_rounded, color: Colors.white, size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AttachmentRow extends StatelessWidget {
  const _AttachmentRow({required this.attachment});
  final TicketAttachment attachment;

  @override
  Widget build(BuildContext context) {
    final uploaded = attachment.filename != null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: uploaded
                  ? AppColors.primary.withValues(alpha: 0.14)
                  : AppColors.ink100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              uploaded ? Icons.check_rounded : Icons.attachment_rounded,
              color: uploaded ? AppColors.primary : AppColors.ink400,
              size: 15,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        attachment.label,
                        style: const TextStyle(
                          color: AppColors.ink900,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    if (attachment.required) ...[
                      const SizedBox(width: 4),
                      Text(
                        '*',
                        style: TextStyle(
                          color: AppColors.danger,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ],
                ),
                if (uploaded) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.insert_drive_file_outlined,
                        size: 13,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          attachment.filename!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${attachment.uploadedBy} · ${attachment.uploadedAt}',
                    style: const TextStyle(
                      color: AppColors.ink400,
                      fontSize: 10.5,
                    ),
                  ),
                ] else
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '尚未上传',
                      style: TextStyle(color: AppColors.ink400, fontSize: 11.5),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          if (uploaded)
            IconButton(
              tooltip: '下载',
              onPressed: () =>
                  showToast(context, '正在下载 ${attachment.filename}'),
              icon: const Icon(Icons.download_rounded, size: 18),
            ),
          IconButton(
            tooltip: '上传',
            onPressed: () => showToast(context, '上传 ${attachment.label}'),
            icon: Icon(
              Icons.cloud_upload_outlined,
              size: 18,
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketColisTab extends StatelessWidget {
  const _TicketColisTab({required this.ticket});
  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        _SectionCard(
          title: '地址',
          icon: Icons.contacts_rounded,
          children: [
            _AddressBlock(
              label: '寄件地址',
              icon: Icons.outbox_rounded,
              tone: AppColors.primary,
              content: ticket.senderAddress,
            ),
            const SizedBox(height: 10),
            _AddressBlock(
              label: '收件地址',
              icon: Icons.location_on_outlined,
              tone: const Color(0xFFEC4899),
              content: ticket.recipientAddress,
            ),
          ],
        ),
        if (ticket.pickupPoint != null) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Point Relais / 取件点',
            icon: Icons.store_mall_directory_outlined,
            children: [
              Text(
                ticket.pickupPoint!,
                style: const TextStyle(
                  color: AppColors.ink800,
                  fontSize: 13,
                  height: 1.55,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        _SectionCard(
          title: '包裹详情',
          icon: Icons.inventory_2_outlined,
          children: [
            _kv('运单号', ticket.trackingNumber),
            _kv('承运商', ticket.carrier),
            _kv('创建日期', ticket.createDate),
            _kv('申报重量', ticket.declaredWeight),
            _kv('计费重量', ticket.billedWeight),
            _kv('总金额', ticket.totalAmount),
          ],
        ),
        if (ticket.tracking.isNotEmpty) ...[
          const SizedBox(height: 12),
          _SectionCard(
            title: '物流轨迹',
            icon: Icons.timeline_rounded,
            children: [
              for (var i = 0; i < ticket.tracking.length; i++)
                _TrackingEventRow(
                  event: ticket.tracking[i],
                  isLast: i == ticket.tracking.length - 1,
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _AddressBlock extends StatelessWidget {
  const _AddressBlock({
    required this.label,
    required this.icon,
    required this.tone,
    required this.content,
  });
  final String label;
  final IconData icon;
  final Color tone;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: tone),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  color: tone,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: const TextStyle(
              color: AppColors.ink800,
              fontSize: 12.5,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrackingEventRow extends StatelessWidget {
  const _TrackingEventRow({required this.event, required this.isLast});
  final TicketTrackingEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final color = event.isLatest ? AppColors.primary : AppColors.ink300;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 22,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: event.isLatest
                        ? Border.all(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            width: 4,
                          )
                        : null,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      color: AppColors.ink200,
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(8, 2, 0, isLast ? 4 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.message,
                    style: TextStyle(
                      color: event.isLatest
                          ? AppColors.ink900
                          : AppColors.ink700,
                      fontSize: 13,
                      fontWeight: event.isLatest
                          ? FontWeight.w800
                          : FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    event.time,
                    style: const TextStyle(
                      color: AppColors.ink400,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
    this.trailing,
  });
  final String title;
  final IconData icon;
  final List<Widget> children;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppColors.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _EmptyMini extends StatelessWidget {
  const _EmptyMini({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: AppColors.ink400, fontSize: 12),
      ),
    );
  }
}

Widget _kv(String label, String value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 78,
          child: Text(
            label,
            style: const TextStyle(color: AppColors.ink500, fontSize: 12.5),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: AppColors.ink800,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              height: 1.45,
            ),
          ),
        ),
      ],
    ),
  );
}

// ---------------- User Management ----------------

enum UserRole { admin, standard, accountant, warehouse }

extension UserRoleX on UserRole {
  String get label => switch (this) {
    UserRole.admin => '管理员',
    UserRole.standard => '标准用户',
    UserRole.accountant => '会计',
    UserRole.warehouse => '仓库',
  };
  String get englishLabel => switch (this) {
    UserRole.admin => 'Administrator',
    UserRole.standard => 'Standard User',
    UserRole.accountant => 'Accountant',
    UserRole.warehouse => 'Warehouse',
  };
  String get hint => switch (this) {
    UserRole.admin => '全部权限',
    UserRole.standard => '日常寄件和查询',
    UserRole.accountant => '只读访问发票和财务',
    UserRole.warehouse => '面单与发货校验',
  };
  Color get color => switch (this) {
    UserRole.admin => const Color(0xFF7C3AED),
    UserRole.standard => const Color(0xFF2563EB),
    UserRole.accountant => const Color(0xFF10B981),
    UserRole.warehouse => const Color(0xFFF59E0B),
  };
  IconData get icon => switch (this) {
    UserRole.admin => Icons.admin_panel_settings_rounded,
    UserRole.standard => Icons.person_rounded,
    UserRole.accountant => Icons.calculate_rounded,
    UserRole.warehouse => Icons.warehouse_rounded,
  };
}

class TeamMember {
  TeamMember({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
    required this.active,
    this.pending = false,
  });

  final String id;
  String username;
  String firstName;
  String lastName;
  String email;
  UserRole role;
  bool active;
  bool pending;

  String get displayName {
    final n = '$firstName $lastName'.trim();
    return n.isEmpty ? username : n;
  }

  String get initials {
    final s1 = firstName.isNotEmpty ? firstName[0] : '';
    final s2 = lastName.isNotEmpty ? lastName[0] : '';
    final i = '$s1$s2'.toUpperCase();
    return i.isEmpty ? username.substring(0, 1).toUpperCase() : i;
  }
}

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  late final List<TeamMember> _members = [
    TeamMember(
      id: '1',
      username: 'morgane',
      firstName: 'Morgane',
      lastName: 'SARRAZIN',
      email: 'morgane@sevirakids.com',
      role: UserRole.admin,
      active: true,
    ),
    TeamMember(
      id: '2',
      username: 'service_client',
      firstName: 'Sevira',
      lastName: 'Kids',
      email: 'serviceclient@sevirakids.com',
      role: UserRole.standard,
      active: true,
    ),
    TeamMember(
      id: '3',
      username: 'next-1group',
      firstName: 'Petra',
      lastName: 'Virapin',
      email: 'petra.virapin@next-1group.com',
      role: UserRole.admin,
      active: true,
    ),
    TeamMember(
      id: '4',
      username: 'marie.dupont',
      firstName: 'Marie',
      lastName: 'Dupont',
      email: 'marie.dupont@accounting.fr',
      role: UserRole.accountant,
      active: false,
      pending: true,
    ),
  ];

  UserRole? _filter;
  String _query = '';

  List<TeamMember> get _filtered {
    return _members.where((m) {
      if (_filter != null && m.role != _filter) return false;
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return m.username.toLowerCase().contains(q) ||
          m.email.toLowerCase().contains(q) ||
          m.displayName.toLowerCase().contains(q);
    }).toList();
  }

  bool get _hasAccountant =>
      _members.any((m) => m.role == UserRole.accountant && !m.pending);

  int _roleCount(UserRole? r) =>
      r == null ? _members.length : _members.where((m) => m.role == r).length;

  @override
  Widget build(BuildContext context) {
    final filters = <(UserRole?, String)>[
      (null, '全部'),
      (UserRole.admin, '管理员'),
      (UserRole.standard, '标准'),
      (UserRole.accountant, '会计'),
    ];

    return AppPage(
      title: '用户管理',
      subtitle: '${_members.length} 个成员',
      leadingBack: true,
      brandTint: const Color(0xFFEDEEFC),
      action: IconButton(
        tooltip: '新增用户',
        icon: const Icon(Icons.person_add_rounded),
        onPressed: () => _openCreate(context),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: '搜索用户名 / 邮箱 / 姓名',
                prefixIcon: const Icon(Icons.search_rounded),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filters.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final (r, l) = filters[i];
                final active = _filter == r;
                return _TicketFilterChip(
                  label: '$l · ${_roleCount(r)}',
                  active: active,
                  onTap: () => setState(() => _filter = r),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              children: [
                if (!_hasAccountant) ...[
                  _InviteAccountantPromo(
                    onTap: () => showInviteAccountantSheet(
                      context,
                      onInvited: (member) =>
                          setState(() => _members.add(member)),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                _AddUserPill(onTap: () => _openCreate(context)),
                const SizedBox(height: 12),
                for (final m in _filtered) ...[
                  _UserCard(
                    member: m,
                    onToggle: (v) => setState(() {
                      m.active = v;
                      m.pending = false;
                    }),
                    onTap: () => showToast(context, '编辑 ${m.displayName}'),
                  ),
                  const SizedBox(height: 10),
                ],
                if (_filtered.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: _TicketEmpty(),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openCreate(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final created = await Navigator.of(context).push<TeamMember>(
      MaterialPageRoute(builder: (_) => const CreateUserScreen()),
    );
    if (!mounted || created == null) return;
    setState(() => _members.add(created));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '已创建用户 ${created.displayName}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        ),
      );
  }
}

class _InviteAccountantPromo extends StatelessWidget {
  const _InviteAccountantPromo({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF059669)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF10B981).withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
                child: const Icon(
                  Icons.calculate_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '邀请你的会计',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      '只读访问发票和财务，无需共享密码',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '邀请',
                      style: TextStyle(
                        color: Color(0xFF059669),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(width: 2),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Color(0xFF059669),
                      size: 14,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddUserPill extends StatelessWidget {
  const _AddUserPill({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.06),
                AppColors.primary.withValues(alpha: 0.01),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.person_add_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '新增用户',
                      style: TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '直接创建账号并设置角色',
                      style: TextStyle(color: AppColors.ink500, fontSize: 11.5),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.ink400),
            ],
          ),
        ),
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  const _UserCard({
    required this.member,
    required this.onToggle,
    required this.onTap,
  });
  final TeamMember member;
  final ValueChanged<bool> onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Avatar(member: member),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                member.displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.ink900,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            _RoleBadge(role: member.role),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '@${member.username}',
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: member.active,
                    activeThumbColor: AppColors.primary,
                    onChanged: onToggle,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.email_outlined,
                      size: 14,
                      color: AppColors.ink500,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        member.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.ink700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    if (member.pending)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFF59E0B,
                          ).withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          '待激活',
                          style: TextStyle(
                            color: Color(0xFFB45309),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.member});
  final TeamMember member;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [member.role.color, member.role.color.withValues(alpha: 0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        member.initials,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 13,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  const _RoleBadge({required this.role});
  final UserRole role;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: role.color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(role.icon, size: 11, color: role.color),
          const SizedBox(width: 3),
          Text(
            role.label,
            style: TextStyle(
              color: role.color,
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({super.key});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  final _usernameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  UserRole? _role;
  bool _active = true;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    for (final c in [
      _usernameCtrl,
      _emailCtrl,
      _firstNameCtrl,
      _lastNameCtrl,
      _passwordCtrl,
    ]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [
      _usernameCtrl,
      _emailCtrl,
      _firstNameCtrl,
      _lastNameCtrl,
      _passwordCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _valid =>
      _usernameCtrl.text.trim().isNotEmpty &&
      _emailCtrl.text.trim().isNotEmpty &&
      _passwordCtrl.text.trim().isNotEmpty &&
      _role != null;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '新增用户',
      subtitle: '创建账号并分配角色',
      leadingBack: true,
      brandTint: const Color(0xFFEDEEFC),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                    boxShadow: AppShadows.soft,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.ink100,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.person_outline_rounded,
                              size: 28,
                              color: AppColors.ink400,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '头像',
                                  style: TextStyle(
                                    color: AppColors.ink900,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '可选，PNG / JPG，最大 2MB',
                                  style: TextStyle(
                                    color: AppColors.ink500,
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => showToast(context, '上传头像（mock）'),
                            icon: const Icon(Icons.upload_rounded, size: 15),
                            label: const Text('上传'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      _TextRow(
                        label: '用户名',
                        required: true,
                        controller: _usernameCtrl,
                        hint: '英文 / 数字，唯一',
                        icon: Icons.alternate_email_rounded,
                      ),
                      const SizedBox(height: 14),
                      _TextRow(
                        label: '邮箱',
                        required: true,
                        controller: _emailCtrl,
                        hint: 'name@example.com',
                        icon: Icons.email_outlined,
                        keyboard: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: _TextRow(
                              label: '姓',
                              controller: _lastNameCtrl,
                              hint: '可选',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _TextRow(
                              label: '名',
                              controller: _firstNameCtrl,
                              hint: '可选',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _TextRow(
                        label: '密码',
                        required: true,
                        controller: _passwordCtrl,
                        hint: '至少 8 位，含字母和数字',
                        icon: Icons.lock_outline_rounded,
                        obscure: _obscure,
                        suffix: IconButton(
                          icon: Icon(
                            _obscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 18,
                          ),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                    boxShadow: AppShadows.soft,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Text(
                            '选择角色',
                            style: TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            '*',
                            style: TextStyle(
                              color: AppColors.danger,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      for (final r in UserRole.values)
                        _RoleOption(
                          role: r,
                          selected: _role == r,
                          onTap: () => setState(() => _role = r),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                    boxShadow: AppShadows.soft,
                  ),
                  child: SettingsTile(
                    icon: Icons.power_settings_new_rounded,
                    tone: AppColors.success,
                    title: '启用状态',
                    subtitle: _active ? '账号创建后立即可登录' : '账号创建为停用，需后续手动开启',
                    trailing: Switch.adaptive(
                      value: _active,
                      activeThumbColor: AppColors.primary,
                      onChanged: (v) => setState(() => _active = v),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _usernameCtrl.clear();
                        _emailCtrl.clear();
                        _firstNameCtrl.clear();
                        _lastNameCtrl.clear();
                        _passwordCtrl.clear();
                        setState(() => _role = null);
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        foregroundColor: AppColors.danger,
                        side: BorderSide(
                          color: AppColors.danger.withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Text('重置'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _valid ? _save : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: AppColors.primary.withValues(
                          alpha: 0.35,
                        ),
                        disabledForegroundColor: Colors.white,
                      ),
                      child: const Text('保存并创建'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _save() {
    final member = TeamMember(
      id: DateTime(
        2026,
        6,
        11,
      ).microsecondsSinceEpoch.remainder(1 << 31).toString(),
      username: _usernameCtrl.text.trim(),
      firstName: _firstNameCtrl.text.trim(),
      lastName: _lastNameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      role: _role!,
      active: _active,
    );
    Navigator.of(context).pop(member);
  }
}

class _TextRow extends StatelessWidget {
  const _TextRow({
    required this.label,
    required this.controller,
    this.required = false,
    this.hint,
    this.icon,
    this.suffix,
    this.obscure = false,
    this.keyboard,
  });

  final String label;
  final TextEditingController controller;
  final bool required;
  final String? hint;
  final IconData? icon;
  final Widget? suffix;
  final bool obscure;
  final TextInputType? keyboard;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.ink700,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (required) ...[
              const SizedBox(width: 3),
              Text(
                '*',
                style: TextStyle(
                  color: AppColors.danger,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboard,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon == null ? null : Icon(icon, size: 18),
            suffixIcon: suffix,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 14,
            ),
          ),
        ),
      ],
    );
  }
}

class _RoleOption extends StatelessWidget {
  const _RoleOption({
    required this.role,
    required this.selected,
    required this.onTap,
  });
  final UserRole role;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected
                ? role.color.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected
                  ? role.color.withValues(alpha: 0.45)
                  : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: role.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(role.icon, color: role.color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role.label,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      role.hint,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? role.color : Colors.transparent,
                  shape: BoxShape.circle,
                  border: selected
                      ? null
                      : Border.all(color: AppColors.ink300, width: 1.5),
                ),
                child: selected
                    ? const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 14,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showInviteAccountantSheet(
  BuildContext context, {
  ValueChanged<TeamMember>? onInvited,
}) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
      ),
      child: _InviteAccountantForm(
        onInvited: (m) {
          Navigator.pop(sheetCtx);
          onInvited?.call(m);
        },
      ),
    ),
  );
}

class _InviteAccountantForm extends StatefulWidget {
  const _InviteAccountantForm({required this.onInvited});
  final ValueChanged<TeamMember> onInvited;

  @override
  State<_InviteAccountantForm> createState() => _InviteAccountantFormState();
}

class _InviteAccountantFormState extends State<_InviteAccountantForm> {
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  bool _sent = false;

  @override
  void initState() {
    super.initState();
    for (final c in [_firstNameCtrl, _lastNameCtrl, _emailCtrl]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  bool get _valid =>
      _firstNameCtrl.text.trim().isNotEmpty &&
      _emailCtrl.text.trim().isNotEmpty &&
      _emailCtrl.text.trim().contains('@');

  void _sendInvite() {
    final member = TeamMember(
      id: DateTime(
        2026,
        6,
        11,
      ).microsecondsSinceEpoch.remainder(1 << 31).toString(),
      username: _emailCtrl.text.trim().split('@').first.toLowerCase(),
      firstName: _firstNameCtrl.text.trim(),
      lastName: _lastNameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      role: UserRole.accountant,
      active: false,
      pending: true,
    );
    setState(() => _sent = true);
    Future<void>.delayed(const Duration(milliseconds: 1100), () {
      if (!mounted) return;
      widget.onInvited(member);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: _sent ? _buildSuccess() : _buildForm(),
    );
  }

  Widget _buildForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF10B981), Color(0xFF059669)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.calculate_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '邀请会计',
                    style: TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '我们会发送一封邮件邀请链接',
                    style: TextStyle(color: AppColors.ink500, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.success.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.success.withValues(alpha: 0.22),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _IncludedItem(text: '查看和导出所有发票'),
              _IncludedItem(text: '查看交易和运单数据（只读）'),
              _IncludedItem(text: '导出 PDF / CSV 报表'),
              _IncludedItem(text: '✗ 不能下单、不能修改设置', neg: true),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _TextRow(
                label: '姓',
                controller: _lastNameCtrl,
                hint: 'DUPONT',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _TextRow(
                label: '名',
                required: true,
                controller: _firstNameCtrl,
                hint: 'Marie',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _TextRow(
          label: '邮箱',
          required: true,
          controller: _emailCtrl,
          hint: 'marie@accounting.fr',
          icon: Icons.email_outlined,
          keyboard: TextInputType.emailAddress,
        ),
        const SizedBox(height: 22),
        FilledButton.icon(
          onPressed: _valid ? _sendInvite : null,
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            backgroundColor: const Color(0xFF10B981),
            disabledBackgroundColor: const Color(
              0xFF10B981,
            ).withValues(alpha: 0.35),
            disabledForegroundColor: Colors.white,
          ),
          icon: const Icon(Icons.send_rounded, size: 17),
          label: const Text('发送邀请链接'),
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            '会计收到邮件后点链接创建密码，登录即可访问只读账务',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.ink400,
              fontSize: 11.5,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccess() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 12),
        Container(
          width: 64,
          height: 64,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.success.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.mark_email_read_rounded,
            color: AppColors.success,
            size: 32,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          '邀请已发送',
          style: TextStyle(
            color: AppColors.ink900,
            fontWeight: FontWeight.w800,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '我们已向 ${_emailCtrl.text.trim()} 发送了邀请链接',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.ink500, fontSize: 13, height: 1.4),
        ),
        const SizedBox(height: 22),
        SizedBox(
          width: 160,
          child: SizedBox(
            height: 22,
            child: LinearProgressIndicator(
              backgroundColor: AppColors.ink100,
              valueColor: const AlwaysStoppedAnimation(AppColors.success),
            ),
          ),
        ),
        const SizedBox(height: 22),
      ],
    );
  }
}

class _IncludedItem extends StatelessWidget {
  const _IncludedItem({required this.text, this.neg = false});
  final String text;
  final bool neg;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            neg ? Icons.cancel_rounded : Icons.check_circle_rounded,
            size: 14,
            color: neg ? AppColors.ink400 : AppColors.success,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text.replaceFirst('✗ ', ''),
              style: TextStyle(
                color: neg ? AppColors.ink500 : AppColors.ink700,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Package Sizes ----------------

class PackageSize {
  PackageSize({
    required this.id,
    required this.name,
    required this.length,
    required this.width,
    required this.height,
    this.weight,
    this.note,
  });

  final String id;
  String name;
  double length;
  double width;
  double height;
  double? weight;
  String? note;

  String get dimensions =>
      '${_fmt(length)} × ${_fmt(width)} × ${_fmt(height)} cm';

  String get volumeLabel {
    final v = (length * width * height) / 1000; // dm³ = L
    return '${v.toStringAsFixed(v >= 10 ? 0 : 1)} L';
  }
}

String _fmt(double v) =>
    v == v.toInt() ? v.toInt().toString() : v.toStringAsFixed(1);

class PackageSizesScreen extends StatefulWidget {
  const PackageSizesScreen({super.key});

  @override
  State<PackageSizesScreen> createState() => _PackageSizesScreenState();
}

final List<PackageSize> kSavedPackageSizes = [
  PackageSize(
    id: 's',
    name: '小号箱',
    length: 30,
    width: 20,
    height: 15,
    weight: 1.0,
    note: '电商小件、配件',
  ),
  PackageSize(
    id: 'm',
    name: '中号箱',
    length: 40,
    width: 30,
    height: 20,
    weight: 3.0,
    note: '服装、鞋盒',
  ),
  PackageSize(
    id: 'l',
    name: '大号箱',
    length: 50,
    width: 40,
    height: 30,
    weight: 5.0,
    note: '日用品、家居小件',
  ),
  PackageSize(
    id: 'env',
    name: '文件袋',
    length: 35,
    width: 25,
    height: 5,
    weight: 0.5,
    note: '文件、扁平件',
  ),
];

class _PackageSizesScreenState extends State<PackageSizesScreen> {
  static const _tone = Color(0xFFF97316);

  List<PackageSize> get _sizes => kSavedPackageSizes;

  String _defaultId = 'm';

  PackageSize get _default => _sizes.firstWhere((s) => s.id == _defaultId);

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '包裹尺寸',
      subtitle: '常用尺寸和默认设置',
      leadingBack: true,
      brandTint: const Color(0xFFFFEDD5),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _DefaultPackageHero(size: _default, tone: _tone),
          const SizedBox(height: 22),
          _AddPackagePill(tone: _tone, onTap: () => _openEdit(context, null)),
          const SizedBox(height: 14),
          Row(
            children: [
              const Expanded(child: _WorkbenchSectionHeader(title: '我的尺寸')),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${_sizes.length} 种',
                  style: const TextStyle(
                    color: AppColors.ink700,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final s in _sizes) ...[
            _PackageSizeCard(
              size: s,
              isDefault: s.id == _defaultId,
              tone: _tone,
              onTap: () => _openEdit(context, s),
              onSetDefault: () => setState(() => _defaultId = s.id),
              onCopy: () => _duplicate(s),
              onDelete: () => _delete(s),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.15),
              ),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lightbulb_outline_rounded,
                  size: 16,
                  color: AppColors.primary,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '下单时点「使用尺寸」可从此列表一键填入，无需手动输入。',
                    style: TextStyle(
                      color: AppColors.ink700,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openEdit(BuildContext context, PackageSize? existing) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await showModalBottomSheet<PackageSize>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: _PackageSizeEditForm(existing: existing, tone: _tone),
      ),
    );
    if (!mounted || result == null) return;
    setState(() {
      if (existing != null) {
        final i = _sizes.indexWhere((e) => e.id == existing.id);
        if (i >= 0) _sizes[i] = result;
      } else {
        _sizes.add(result);
      }
    });
    final msg = existing != null ? '已更新 ${result.name}' : '已添加 ${result.name}';
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(msg, style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        ),
      );
  }

  void _duplicate(PackageSize s) {
    setState(() {
      _sizes.add(
        PackageSize(
          id: '${s.id}_copy_${_sizes.length}',
          name: '${s.name} 副本',
          length: s.length,
          width: s.width,
          height: s.height,
          weight: s.weight,
          note: s.note,
        ),
      );
    });
    showToast(context, '已复制 ${s.name}');
  }

  void _delete(PackageSize s) {
    if (s.id == _defaultId) {
      showToast(context, '默认尺寸不能删除，请先切换默认');
      return;
    }
    setState(() => _sizes.removeWhere((e) => e.id == s.id));
    showToast(context, '已删除 ${s.name}');
  }
}

class _DefaultPackageHero extends StatelessWidget {
  const _DefaultPackageHero({required this.size, required this.tone});
  final PackageSize size;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [tone.withValues(alpha: 0.18), tone.withValues(alpha: 0.06)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tone.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star_rounded, color: tone, size: 13),
                const SizedBox(width: 4),
                Text(
                  '默认包裹',
                  style: TextStyle(
                    color: tone,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: AppShadows.soft,
                ),
                child: Icon(Icons.inventory_2_rounded, color: tone, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      size.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      size.dimensions,
                      style: const TextStyle(
                        color: AppColors.ink700,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        if (size.weight != null) ...[
                          Icon(
                            Icons.scale_rounded,
                            size: 12,
                            color: AppColors.ink500,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${_fmt(size.weight!)} kg',
                            style: const TextStyle(
                              color: AppColors.ink500,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Icon(
                          Icons.view_in_ar_rounded,
                          size: 12,
                          color: AppColors.ink500,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          size.volumeLabel,
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddPackagePill extends StatelessWidget {
  const _AddPackagePill({required this.tone, required this.onTap});
  final Color tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: tone.withValues(alpha: 0.4)),
            gradient: LinearGradient(
              colors: [
                tone.withValues(alpha: 0.06),
                tone.withValues(alpha: 0.01),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(Icons.add_rounded, color: tone, size: 18),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '添加新尺寸',
                      style: TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      '保存常用规格，下单一键填入',
                      style: TextStyle(color: AppColors.ink500, fontSize: 11.5),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.ink400),
            ],
          ),
        ),
      ),
    );
  }
}

class _PackageSizeCard extends StatelessWidget {
  const _PackageSizeCard({
    required this.size,
    required this.isDefault,
    required this.tone,
    required this.onTap,
    required this.onSetDefault,
    required this.onCopy,
    required this.onDelete,
  });
  final PackageSize size;
  final bool isDefault;
  final Color tone;
  final VoidCallback onTap;
  final VoidCallback onSetDefault;
  final VoidCallback onCopy;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDefault
                  ? tone.withValues(alpha: 0.45)
                  : AppColors.border,
              width: isDefault ? 1.5 : 1,
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.inventory_2_rounded, color: tone, size: 22),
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
                            size.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        if (isDefault) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: tone.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '默认',
                              style: TextStyle(
                                color: tone,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      size.dimensions,
                      style: const TextStyle(
                        color: AppColors.ink700,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        if (size.weight != null) ...[
                          const Icon(
                            Icons.scale_rounded,
                            size: 11,
                            color: AppColors.ink400,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${_fmt(size.weight!)} kg',
                            style: const TextStyle(
                              color: AppColors.ink500,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: Text(
                            size.note ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.ink500,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                tooltip: '更多',
                icon: const Icon(
                  Icons.more_horiz_rounded,
                  color: AppColors.ink500,
                  size: 20,
                ),
                position: PopupMenuPosition.under,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onSelected: (v) {
                  switch (v) {
                    case 'default':
                      onSetDefault();
                      break;
                    case 'edit':
                      onTap();
                      break;
                    case 'copy':
                      onCopy();
                      break;
                    case 'delete':
                      onDelete();
                      break;
                  }
                },
                itemBuilder: (_) => [
                  if (!isDefault)
                    const PopupMenuItem(
                      value: 'default',
                      child: Row(
                        children: [
                          Icon(
                            Icons.star_outline_rounded,
                            size: 18,
                            color: AppColors.ink700,
                          ),
                          SizedBox(width: 10),
                          Text('设为默认'),
                        ],
                      ),
                    ),
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          size: 18,
                          color: AppColors.ink700,
                        ),
                        SizedBox(width: 10),
                        Text('编辑'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'copy',
                    child: Row(
                      children: [
                        Icon(
                          Icons.copy_rounded,
                          size: 18,
                          color: AppColors.ink700,
                        ),
                        SizedBox(width: 10),
                        Text('复制'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          size: 18,
                          color: AppColors.danger,
                        ),
                        SizedBox(width: 10),
                        Text('删除', style: TextStyle(color: AppColors.danger)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PackageSizeEditForm extends StatefulWidget {
  const _PackageSizeEditForm({required this.existing, required this.tone});
  final PackageSize? existing;
  final Color tone;

  @override
  State<_PackageSizeEditForm> createState() => _PackageSizeEditFormState();
}

class _PackageSizeEditFormState extends State<_PackageSizeEditForm> {
  late final _nameCtrl = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  late final _lenCtrl = TextEditingController(
    text: widget.existing != null ? _fmt(widget.existing!.length) : '',
  );
  late final _widCtrl = TextEditingController(
    text: widget.existing != null ? _fmt(widget.existing!.width) : '',
  );
  late final _hgtCtrl = TextEditingController(
    text: widget.existing != null ? _fmt(widget.existing!.height) : '',
  );
  late final _wgtCtrl = TextEditingController(
    text: widget.existing?.weight != null ? _fmt(widget.existing!.weight!) : '',
  );
  late final _noteCtrl = TextEditingController(
    text: widget.existing?.note ?? '',
  );

  @override
  void initState() {
    super.initState();
    for (final c in [
      _nameCtrl,
      _lenCtrl,
      _widCtrl,
      _hgtCtrl,
      _wgtCtrl,
      _noteCtrl,
    ]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _lenCtrl,
      _widCtrl,
      _hgtCtrl,
      _wgtCtrl,
      _noteCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _valid {
    if (_nameCtrl.text.trim().isEmpty) return false;
    final l = double.tryParse(_lenCtrl.text.trim());
    final w = double.tryParse(_widCtrl.text.trim());
    final h = double.tryParse(_hgtCtrl.text.trim());
    return l != null && l > 0 && w != null && w > 0 && h != null && h > 0;
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: widget.tone.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.inventory_2_rounded,
                  color: widget.tone,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  isEdit ? '编辑包裹尺寸' : '添加包裹尺寸',
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _TextRow(
            label: '名称',
            required: true,
            controller: _nameCtrl,
            hint: '如：小号箱、文件袋',
            icon: Icons.label_outline_rounded,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _NumberInput(
                  label: '长',
                  controller: _lenCtrl,
                  suffix: 'cm',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _NumberInput(
                  label: '宽',
                  controller: _widCtrl,
                  suffix: 'cm',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _NumberInput(
                  label: '高',
                  controller: _hgtCtrl,
                  suffix: 'cm',
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _NumberInput(
            label: '默认重量（可选）',
            controller: _wgtCtrl,
            suffix: 'kg',
            required: false,
          ),
          const SizedBox(height: 14),
          _TextRow(
            label: '备注（可选）',
            controller: _noteCtrl,
            hint: '简短描述，如"用于文件类小件"',
          ),
          const SizedBox(height: 18),
          if (_valid)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: widget.tone.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.view_in_ar_rounded, size: 16, color: widget.tone),
                  const SizedBox(width: 6),
                  Text(
                    '体积约 ${_previewVolume()} L',
                    style: TextStyle(
                      color: widget.tone,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('取消'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: _valid ? _save : null,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    backgroundColor: widget.tone,
                    disabledBackgroundColor: widget.tone.withValues(
                      alpha: 0.35,
                    ),
                    disabledForegroundColor: Colors.white,
                  ),
                  child: Text(isEdit ? '保存修改' : '添加'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _previewVolume() {
    final l = double.tryParse(_lenCtrl.text.trim()) ?? 0;
    final w = double.tryParse(_widCtrl.text.trim()) ?? 0;
    final h = double.tryParse(_hgtCtrl.text.trim()) ?? 0;
    final v = (l * w * h) / 1000;
    return v.toStringAsFixed(v >= 10 ? 0 : 1);
  }

  void _save() {
    final result = PackageSize(
      id:
          widget.existing?.id ??
          'pkg_${DateTime(2026, 6, 11).microsecondsSinceEpoch.remainder(1 << 31)}',
      name: _nameCtrl.text.trim(),
      length: double.parse(_lenCtrl.text.trim()),
      width: double.parse(_widCtrl.text.trim()),
      height: double.parse(_hgtCtrl.text.trim()),
      weight: _wgtCtrl.text.trim().isEmpty
          ? null
          : double.tryParse(_wgtCtrl.text.trim()),
      note: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
    );
    Navigator.pop(context, result);
  }
}

class _NumberInput extends StatelessWidget {
  const _NumberInput({
    required this.label,
    required this.controller,
    required this.suffix,
    this.required = true,
  });

  final String label;
  final TextEditingController controller;
  final String suffix;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.ink700,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (required) ...[
              const SizedBox(width: 3),
              Text(
                '*',
                style: TextStyle(
                  color: AppColors.danger,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            hintText: '0',
            suffixText: suffix,
            suffixStyle: const TextStyle(
              color: AppColors.ink500,
              fontWeight: FontWeight.w600,
              fontSize: 12.5,
            ),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 12,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------- Store Orders ----------------

enum OrderStatus { toProcess, toShip, shipped, cancelled }

extension OrderStatusX on OrderStatus {
  String get label => switch (this) {
    OrderStatus.toProcess => '待处理',
    OrderStatus.toShip => '待发货',
    OrderStatus.shipped => '已发货',
    OrderStatus.cancelled => '已取消',
  };
  Color get color => switch (this) {
    OrderStatus.toProcess => const Color(0xFFF59E0B),
    OrderStatus.toShip => const Color(0xFF2563EB),
    OrderStatus.shipped => AppColors.success,
    OrderStatus.cancelled => AppColors.ink400,
  };
  IconData get icon => switch (this) {
    OrderStatus.toProcess => Icons.pending_actions_rounded,
    OrderStatus.toShip => Icons.inventory_2_rounded,
    OrderStatus.shipped => Icons.local_shipping_rounded,
    OrderStatus.cancelled => Icons.cancel_rounded,
  };
}

enum ShopChannel { shopify, prestashop, woocommerce, amazon, ebay }

extension ShopChannelX on ShopChannel {
  String get label => switch (this) {
    ShopChannel.shopify => 'Shopify',
    ShopChannel.prestashop => 'PrestaShop',
    ShopChannel.woocommerce => 'WooCommerce',
    ShopChannel.amazon => 'Amazon',
    ShopChannel.ebay => 'eBay',
  };
  String? get asset => switch (this) {
    ShopChannel.shopify => 'assets/images/Shopify.png',
    ShopChannel.prestashop => 'assets/images/PrestaShop.png',
    ShopChannel.woocommerce => 'assets/images/woocommerce.webp',
    _ => null,
  };
  Color get color => switch (this) {
    ShopChannel.shopify => const Color(0xFF95BF47),
    ShopChannel.prestashop => const Color(0xFFDF0067),
    ShopChannel.woocommerce => const Color(0xFF7F54B3),
    ShopChannel.amazon => const Color(0xFFFF9900),
    ShopChannel.ebay => const Color(0xFFE53238),
  };
  IconData get icon => switch (this) {
    ShopChannel.shopify => Icons.shopping_bag_rounded,
    ShopChannel.prestashop => Icons.shopping_basket_rounded,
    ShopChannel.woocommerce => Icons.store_mall_directory_rounded,
    ShopChannel.amazon => Icons.store_rounded,
    ShopChannel.ebay => Icons.gavel_rounded,
  };
}

enum Carrier { chronopost, mondialRelay, colissimo, dpd, fedex, ups, gls }

extension CarrierX on Carrier {
  String get label => switch (this) {
    Carrier.chronopost => 'Chronopost',
    Carrier.mondialRelay => 'Mondial Relay',
    Carrier.colissimo => 'Colissimo',
    Carrier.dpd => 'DPD',
    Carrier.fedex => 'FedEx',
    Carrier.ups => 'UPS',
    Carrier.gls => 'GLS Europe',
  };
  String get asset => switch (this) {
    Carrier.chronopost => 'assets/images/Chronopost.png',
    Carrier.mondialRelay => 'assets/images/MR.svg',
    Carrier.colissimo => 'assets/images/colissimo.svg',
    Carrier.dpd => 'assets/images/DPD.png',
    Carrier.fedex => 'assets/images/FedEx.png',
    Carrier.ups => 'assets/images/UPS.png',
    Carrier.gls => 'assets/images/GLS.webp',
  };
  Color get color => switch (this) {
    Carrier.chronopost => const Color(0xFFE2231A),
    Carrier.mondialRelay => const Color(0xFFE2231A),
    Carrier.colissimo => const Color(0xFFFCD230),
    Carrier.dpd => const Color(0xFF8B0E1F),
    Carrier.fedex => const Color(0xFF4D148C),
    Carrier.ups => const Color(0xFF351C15),
    Carrier.gls => const Color(0xFFFFCC00),
  };
}

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, required this.asset, this.height, this.width});
  final String asset;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    if (asset.toLowerCase().endsWith('.svg')) {
      return SvgPicture.asset(
        asset,
        height: height,
        width: width,
        fit: BoxFit.contain,
      );
    }
    return Image.asset(
      asset,
      height: height,
      width: width,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );
  }
}

class OrderAddress {
  OrderAddress({
    this.name = '',
    this.company = '',
    this.phone = '',
    this.email = '',
    this.line1 = '',
    this.line2 = '',
    this.city = '',
    this.zip = '',
    this.country = 'FR',
  });

  String name;
  String company;
  String phone;
  String email;
  String line1;
  String line2;
  String city;
  String zip;
  String country;

  String get oneLine {
    final parts = <String>[];
    if (line1.isNotEmpty) parts.add(line1);
    if (line2.isNotEmpty) parts.add(line2);
    final cityZip = [zip, city].where((s) => s.isNotEmpty).join(' ');
    if (cityZip.isNotEmpty) parts.add(cityZip);
    if (country.isNotEmpty) parts.add(country);
    return parts.join(', ');
  }

  String get formatted {
    final parts = <String>[];
    if (name.isNotEmpty) parts.add(name);
    if (company.isNotEmpty) parts.add(company);
    if (line1.isNotEmpty) parts.add(line1);
    if (line2.isNotEmpty) parts.add(line2);
    final cityZip = [zip, city].where((s) => s.isNotEmpty).join(' ');
    if (cityZip.isNotEmpty || country.isNotEmpty) {
      parts.add('$cityZip${country.isNotEmpty ? ' $country' : ''}'.trim());
    }
    if (phone.isNotEmpty) parts.add(phone);
    if (email.isNotEmpty) parts.add(email);
    return parts.join('\n');
  }

  OrderAddress copy() => OrderAddress(
    name: name,
    company: company,
    phone: phone,
    email: email,
    line1: line1,
    line2: line2,
    city: city,
    zip: zip,
    country: country,
  );
}

class OrderPackage {
  OrderPackage({
    required this.id,
    required this.weight,
    this.length = 0,
    this.width = 0,
    this.height = 0,
    this.carrier,
    this.carrierPrice,
  });

  final String id;
  double weight;
  double length;
  double width;
  double height;
  Carrier? carrier;
  double? carrierPrice;

  String get weightLabel =>
      weight == weight.toInt() ? '${weight.toInt()} kg' : '$weight kg';

  String? get dimensionsLabel {
    if (length <= 0 || width <= 0 || height <= 0) return null;
    return '${_fmtDim(length)}×${_fmtDim(width)}×${_fmtDim(height)} cm';
  }

  static String _fmtDim(double v) =>
      v == v.toInt() ? v.toInt().toString() : v.toStringAsFixed(1);
}

class StoreOrder {
  StoreOrder({
    required this.ref,
    required this.channel,
    required this.date,
    required this.shippingMethod,
    required this.amount,
    required this.status,
    required this.products,
    required this.senderAddress,
    required this.recipientAddress,
    required this.packages,
    this.pickupPoint,
  });

  final String ref;
  final ShopChannel channel;
  final String date;
  String shippingMethod;
  final String amount;
  OrderStatus status;
  final List<OrderProduct> products;
  OrderAddress senderAddress;
  OrderAddress recipientAddress;
  List<OrderPackage> packages;
  String? pickupPoint;

  double get totalWeight => packages.fold<double>(0, (s, p) => s + p.weight);

  String get totalWeightLabel {
    final w = totalWeight;
    return w == w.toInt() ? '${w.toInt()} kg' : '${w.toStringAsFixed(2)} kg';
  }
}

class OrderProduct {
  const OrderProduct({
    required this.name,
    required this.qty,
    required this.price,
    required this.weight,
    this.sku,
  });
  final String name;
  final int qty;
  final String price;
  final String weight;
  final String? sku;
}

List<StoreOrder> _buildOrderMocks() => [
  StoreOrder(
    ref: '#51515',
    channel: ShopChannel.shopify,
    date: '11/06',
    shippingMethod: 'Chrono 2Shop 取件点',
    amount: '59 €',
    status: OrderStatus.toShip,
    senderAddress: OrderAddress(
      name: 'ORAIJE',
      line1: '8 rue de la haie coq, LOT 96',
      zip: '93300',
      city: 'Aubervilliers',
      country: 'FR',
      phone: '0148340955',
      email: 'bonjour@oraije.com',
    ),
    recipientAddress: OrderAddress(
      name: 'Floriane COURTIER',
      line1: '12 Bd Michelet',
      zip: '13008',
      city: 'Marseille',
      country: 'FR',
      phone: '0612345678',
    ),
    products: const [
      OrderProduct(
        name: 'Robe noire — taille M',
        qty: 1,
        price: '59 €',
        weight: '0.45 kg',
        sku: 'JD413-H-40',
      ),
    ],
    packages: [
      OrderPackage(
        id: 'p1',
        weight: 0.45,
        length: 35,
        width: 25,
        height: 8,
        carrier: Carrier.chronopost,
        carrierPrice: 4.09,
      ),
    ],
  ),
  StoreOrder(
    ref: '#51514',
    channel: ShopChannel.shopify,
    date: '11/06',
    shippingMethod: 'Mondial Relay 取件点',
    amount: '59 €',
    status: OrderStatus.toShip,
    senderAddress: OrderAddress(name: 'ORAIJE', country: 'FR'),
    recipientAddress: OrderAddress(
      name: 'Nathalie DEBERNARD',
      city: 'Lyon',
      country: 'FR',
    ),
    pickupPoint: 'FR-69001 · La Poste Lyon Bellecour\n69001 LYON',
    products: const [],
    packages: [
      OrderPackage(
        id: 'p1',
        weight: 0.6,
        carrier: Carrier.mondialRelay,
        carrierPrice: 3.40,
      ),
    ],
  ),
  StoreOrder(
    ref: '#51513',
    channel: ShopChannel.shopify,
    date: '11/06',
    shippingMethod: '送货上门 (GLS Europe)',
    amount: '69 €',
    status: OrderStatus.toProcess,
    senderAddress: OrderAddress(name: 'ORAIJE', country: 'FR'),
    recipientAddress: OrderAddress(
      name: 'Sylvia GOOSSENS',
      city: 'Bruxelles',
      country: 'BE',
    ),
    products: const [],
    packages: [
      OrderPackage(
        id: 'p1',
        weight: 1.2,
        carrier: Carrier.gls,
        carrierPrice: 13.16,
      ),
    ],
  ),
  StoreOrder(
    ref: '#51511',
    channel: ShopChannel.prestashop,
    date: '11/06',
    shippingMethod: 'Mondial Relay 取件点',
    amount: '49.5 €',
    status: OrderStatus.toProcess,
    senderAddress: OrderAddress(name: 'ORAIJE', country: 'FR'),
    recipientAddress: OrderAddress(
      name: 'Isabelle GLOANEC',
      city: 'Brest',
      country: 'FR',
    ),
    products: const [],
    packages: [OrderPackage(id: 'p1', weight: 0.4)],
  ),
  StoreOrder(
    ref: '#51510',
    channel: ShopChannel.shopify,
    date: '11/06',
    shippingMethod: 'Chrono 2Shop 取件点',
    amount: '65 €',
    status: OrderStatus.toShip,
    senderAddress: OrderAddress(
      name: 'ORAIJE',
      line1: '8 rue de la haie coq, LOT 96 CIFA',
      zip: '93300',
      city: 'Aubervilliers',
      country: 'FR',
      phone: '0148340955',
      email: 'bonjour@oraije.com',
    ),
    recipientAddress: OrderAddress(
      name: 'NADINE LEROY JAFFRAIN',
      line1: '8 Avenue du Parc Cordier',
      zip: '14360',
      city: 'Trouville-sur-Mer',
      country: 'FR',
      phone: '0607254904',
      email: 'leroy.nadine@gmail.com',
    ),
    pickupPoint: 'FR-80290 · La Poste de DEAUVILLE\n14800 - DEAUVILLE',
    products: const [
      OrderProduct(
        name: 'Jean Victorine — denim brut',
        qty: 1,
        price: '65 €',
        weight: '0.62 kg',
        sku: 'JD413-H-40',
      ),
    ],
    packages: [
      OrderPackage(
        id: 'p1',
        weight: 0.62,
        length: 38,
        width: 28,
        height: 6,
        carrier: Carrier.chronopost,
        carrierPrice: 4.09,
      ),
    ],
  ),
  StoreOrder(
    ref: '#51508',
    channel: ShopChannel.woocommerce,
    date: '10/06',
    shippingMethod: 'Mondial Relay 取件点',
    amount: '59 €',
    status: OrderStatus.shipped,
    senderAddress: OrderAddress(name: 'ORAIJE', country: 'FR'),
    recipientAddress: OrderAddress(
      name: 'Charline JEAN',
      city: 'Toulouse',
      country: 'FR',
    ),
    products: const [],
    packages: [
      OrderPackage(
        id: 'p1',
        weight: 0.5,
        carrier: Carrier.mondialRelay,
        carrierPrice: 3.40,
      ),
    ],
  ),
  StoreOrder(
    ref: '#51507',
    channel: ShopChannel.shopify,
    date: '10/06',
    shippingMethod: '送货上门 (Colissimo)',
    amount: '260 €',
    status: OrderStatus.shipped,
    senderAddress: OrderAddress(name: 'ORAIJE', country: 'FR'),
    recipientAddress: OrderAddress(
      name: 'Laetitia POCQUET',
      city: 'Bordeaux',
      country: 'FR',
    ),
    products: const [],
    packages: [
      OrderPackage(
        id: 'p1',
        weight: 3.4,
        carrier: Carrier.colissimo,
        carrierPrice: 8.20,
      ),
    ],
  ),
];

class StoreOrdersScreen extends StatefulWidget {
  const StoreOrdersScreen({super.key});

  @override
  State<StoreOrdersScreen> createState() => _StoreOrdersScreenState();
}

class _StoreOrdersScreenState extends State<StoreOrdersScreen> {
  late final List<StoreOrder> _orders = _buildOrderMocks();
  OrderStatus? _filter;
  String _query = '';
  final Set<String> _selected = {};
  bool _selectMode = false;

  List<StoreOrder> get _list {
    return _orders.where((o) {
      if (_filter != null && o.status != _filter) return false;
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return o.ref.toLowerCase().contains(q) ||
          o.recipientAddress.name.toLowerCase().contains(q);
    }).toList();
  }

  int _count(OrderStatus? s) =>
      s == null ? _orders.length : _orders.where((o) => o.status == s).length;

  @override
  Widget build(BuildContext context) {
    final tabs = <(OrderStatus?, String)>[
      (null, '全部'),
      (OrderStatus.toProcess, '待处理'),
      (OrderStatus.toShip, '待发货'),
      (OrderStatus.shipped, '已发货'),
    ];

    return AppPage(
      title: _selectMode ? '已选 ${_selected.length}' : '店铺订单',
      subtitle: _selectMode ? '点右上完成或选更多' : '同步、生成面单、批量管理',
      leadingBack: true,
      brandTint: const Color(0xFFEDE9FE),
      action: _selectMode
          ? TextButton(
              onPressed: () => setState(() {
                _selectMode = false;
                _selected.clear();
              }),
              child: const Text('完成'),
            )
          : IconButton(
              tooltip: '筛选',
              icon: const Icon(Icons.tune_rounded),
              onPressed: () => _showFilterSheet(context),
            ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: _SyncBanner(
              onSync: () => showToast(context, '正在同步 Shopify 订单…'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: '搜索订单号 / 收件人',
                prefixIcon: const Icon(Icons.search_rounded),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: tabs.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final (s, l) = tabs[i];
                return _TicketFilterChip(
                  label: '$l · ${_count(s)}',
                  active: _filter == s,
                  onTap: () => setState(() => _filter = s),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: _list.isEmpty
                ? const _TicketEmpty()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: _list.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final o = _list[i];
                      return _OrderCard(
                        order: o,
                        selected: _selected.contains(o.ref),
                        selectMode: _selectMode,
                        onTap: () {
                          if (_selectMode) {
                            setState(() {
                              if (_selected.contains(o.ref)) {
                                _selected.remove(o.ref);
                                if (_selected.isEmpty) _selectMode = false;
                              } else {
                                _selected.add(o.ref);
                              }
                            });
                          } else {
                            Navigator.of(context)
                                .push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => OrderDetailScreen(order: o),
                                  ),
                                )
                                .then((_) => setState(() {}));
                          }
                        },
                        onLongPress: () {
                          setState(() {
                            _selectMode = true;
                            _selected.add(o.ref);
                          });
                        },
                      );
                    },
                  ),
          ),
          if (_selectMode && _selected.isNotEmpty)
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: AppColors.border)),
                  boxShadow: AppShadows.card,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            showToast(context, '已取消 ${_selected.length} 单的面单'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(46),
                          foregroundColor: AppColors.danger,
                          side: BorderSide(
                            color: AppColors.danger.withValues(alpha: 0.4),
                          ),
                        ),
                        icon: const Icon(Icons.cancel_outlined, size: 17),
                        label: const Text('取消面单'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: FilledButton.icon(
                        onPressed: () {
                          showToast(context, '已为 ${_selected.length} 单生成面单');
                          setState(() {
                            _selectMode = false;
                            _selected.clear();
                          });
                        },
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(46),
                        ),
                        icon: const Icon(
                          Icons.local_printshop_rounded,
                          size: 17,
                        ),
                        label: const Text('批量生成面单'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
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
                      '高级筛选',
                      style: TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(sheetCtx),
                    child: const Text('重置'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              for (final f in const [
                ('店铺', '全部店铺'),
                ('承运商', '全部'),
                ('配送方式', '全部'),
                ('国家 / 地区', '全部'),
                ('重量范围', '0 – 30 kg'),
                ('创建日期', '近 30 天'),
              ])
                _FilterRow(label: f.$1, value: f.$2),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.pop(sheetCtx),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text('应用筛选'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.ink100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    value,
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.ink400),
          ],
        ),
      ),
    );
  }
}

class _SyncBanner extends StatelessWidget {
  const _SyncBanner({required this.onSync});
  final VoidCallback onSync;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.sync_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '同步店铺订单',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '上次同步 11:03',
                  style: TextStyle(color: Colors.white70, fontSize: 11.5),
                ),
              ],
            ),
          ),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: onSync,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Text(
                  '同步',
                  style: TextStyle(
                    color: Color(0xFF6D28D9),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChannelBadge extends StatelessWidget {
  const _ChannelBadge({required this.channel, this.height = 26});
  final ShopChannel channel;
  final double height;

  @override
  Widget build(BuildContext context) {
    final asset = channel.asset;
    if (asset != null) {
      return Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: AppColors.ink200),
        ),
        child: BrandLogo(asset: asset, height: height - 8),
      );
    }
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: channel.color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(channel.icon, color: channel.color, size: height - 12),
          const SizedBox(width: 4),
          Text(
            channel.label,
            style: TextStyle(
              color: channel.color,
              fontSize: height / 2.4,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _CarrierBadge extends StatelessWidget {
  const _CarrierBadge({required this.carrier, this.height = 20});
  final Carrier carrier;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.ink200),
      ),
      child: BrandLogo(asset: carrier.asset, height: height - 4),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.order,
    required this.selected,
    required this.selectMode,
    required this.onTap,
    required this.onLongPress,
  });
  final StoreOrder order;
  final bool selected;
  final bool selectMode;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final firstCarrier = order.packages.isNotEmpty
        ? order.packages.first.carrier
        : null;
    final multiPackage = order.packages.length > 1;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.5)
                  : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (selectMode)
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.primary
                              : Colors.transparent,
                          shape: BoxShape.circle,
                          border: selected
                              ? null
                              : Border.all(color: AppColors.ink300, width: 1.5),
                        ),
                        child: selected
                            ? const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 14,
                              )
                            : null,
                      ),
                    ),
                  _ChannelBadge(channel: order.channel),
                  const SizedBox(width: 8),
                  Text(
                    order.ref,
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                    ),
                  ),
                  if (multiPackage) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${order.packages.length} 件',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: order.status.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      order.status.label,
                      style: TextStyle(
                        color: order.status.color,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.person_pin_circle_outlined,
                    size: 14,
                    color: AppColors.ink500,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      order.recipientAddress.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink800,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  Text(
                    '${order.recipientAddress.city.isEmpty ? "—" : order.recipientAddress.city} · ${order.recipientAddress.country}',
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.local_shipping_outlined,
                    size: 13,
                    color: AppColors.ink400,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      order.shippingMethod,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                  Text(
                    order.totalWeightLabel,
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(height: 1, color: AppColors.ink100),
              const SizedBox(height: 8),
              Row(
                children: [
                  if (firstCarrier != null) ...[
                    _CarrierBadge(carrier: firstCarrier, height: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        firstCarrier.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.ink700,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ] else ...[
                    Icon(
                      Icons.error_outline_rounded,
                      size: 13,
                      color: const Color(0xFFB45309),
                    ),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text(
                        '未分配承运商',
                        style: TextStyle(
                          color: Color(0xFFB45309),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                  Text(
                    order.amount,
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key, required this.order});
  final StoreOrder order;

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  late StoreOrder o = widget.order;
  int _packageCounter = 0;

  @override
  void initState() {
    super.initState();
    _packageCounter = o.packages.length;
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: o.ref,
      subtitle: '${o.channel.label} · ${o.recipientAddress.name}',
      leadingBack: true,
      brandTint: const Color(0xFFEDE9FE),
      action: IconButton(
        tooltip: '更多',
        icon: const Icon(Icons.more_horiz_rounded),
        onPressed: () => showToast(context, '更多操作（mock）'),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                _OrderStatusBanner(order: o),
                const SizedBox(height: 14),
                _SectionCard(
                  title: '地址',
                  icon: Icons.contacts_rounded,
                  children: [
                    _EditableAddressBlock(
                      label: '寄件地址',
                      icon: Icons.outbox_rounded,
                      tone: AppColors.primary,
                      address: o.senderAddress,
                      onEdit: () => _editAddress(true),
                    ),
                    const SizedBox(height: 10),
                    _EditableAddressBlock(
                      label: '收件地址',
                      icon: Icons.location_on_outlined,
                      tone: const Color(0xFF8B5CF6),
                      address: o.recipientAddress,
                      onEdit: () => _editAddress(false),
                    ),
                  ],
                ),
                if (o.pickupPoint != null) ...[
                  const SizedBox(height: 12),
                  _SectionCard(
                    title: 'Point Relais',
                    icon: Icons.store_mall_directory_outlined,
                    trailing: TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () => showToast(context, '修改取件点（mock）'),
                      child: const Text('修改'),
                    ),
                    children: [
                      Text(
                        o.pickupPoint!,
                        style: const TextStyle(
                          color: AppColors.ink800,
                          fontSize: 13,
                          height: 1.55,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                _SectionCard(
                  title: '商品 (${o.products.length})',
                  icon: Icons.shopping_bag_outlined,
                  children: [
                    if (o.products.isEmpty)
                      const _EmptyMini(text: '此 mock 订单暂无商品详情')
                    else
                      for (final p in o.products) _OrderProductRow(p: p),
                    const SizedBox(height: 4),
                    Container(height: 1, color: AppColors.ink100),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            '合计 (HT)',
                            style: TextStyle(
                              color: AppColors.ink500,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Text(
                          o.amount,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: '包裹与配送 (${o.packages.length})',
                  icon: Icons.inventory_2_outlined,
                  trailing: TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: _addPackage,
                    icon: const Icon(Icons.add_rounded, size: 16),
                    label: const Text('加包裹'),
                  ),
                  children: [
                    for (var i = 0; i < o.packages.length; i++) ...[
                      _PackageCard(
                        index: i + 1,
                        package: o.packages[i],
                        canDelete: o.packages.length > 1,
                        onEditWeight: () => _editPackageWeight(i),
                        onEditDimensions: () => _editPackageDims(i),
                        onChangeCarrier: () => _changeCarrier(i),
                        onDelete: () => setState(() => o.packages.removeAt(i)),
                      ),
                      if (i != o.packages.length - 1)
                        const SizedBox(height: 10),
                    ],
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.ink100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.scale_rounded,
                            size: 14,
                            color: AppColors.ink500,
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            '总重量',
                            style: TextStyle(
                              color: AppColors.ink500,
                              fontSize: 12.5,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            o.totalWeightLabel,
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                children: [
                  if (o.status != OrderStatus.shipped)
                    _ShipPilotBar(
                      productCount: o.products.isEmpty
                          ? 1
                          : o.products.fold<int>(0, (s, p) => s + p.qty),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ShipPilotMockScreen(order: o),
                        ),
                      ),
                    ),
                  if (o.status != OrderStatus.shipped)
                    const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => showToast(context, '已保存修改'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            backgroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.save_outlined, size: 16),
                          label: const Text('保存'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: FilledButton.icon(
                          onPressed: o.status == OrderStatus.shipped
                              ? null
                              : () {
                                  showToast(
                                    context,
                                    '已为 ${o.packages.length} 件包裹生成面单',
                                  );
                                  setState(
                                    () => o.status = OrderStatus.shipped,
                                  );
                                },
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            disabledBackgroundColor: AppColors.primary
                                .withValues(alpha: 0.35),
                            disabledForegroundColor: Colors.white,
                          ),
                          icon: const Icon(
                            Icons.local_printshop_rounded,
                            size: 16,
                          ),
                          label: Text(
                            o.status == OrderStatus.shipped
                                ? '已发货'
                                : '直接生成 · ${o.packages.length} 件',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _editAddress(bool sender) async {
    final current = sender ? o.senderAddress : o.recipientAddress;
    final result = await showModalBottomSheet<OrderAddress>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: _AddressEditForm(
          initial: current.copy(),
          title: sender ? '编辑寄件地址' : '编辑收件地址',
          tone: sender ? AppColors.primary : const Color(0xFF8B5CF6),
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() {
      if (sender) {
        o.senderAddress = result;
      } else {
        o.recipientAddress = result;
      }
    });
    showToast(context, '已更新${sender ? "寄件" : "收件"}地址');
  }

  void _editPackageWeight(int i) async {
    final pkg = o.packages[i];
    final result = await showModalBottomSheet<double>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: _NumberEditForm(
          title: '修改重量',
          initial: pkg.weight,
          suffix: 'kg',
          hint: '0.45',
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() => pkg.weight = result);
    showToast(context, '已更新包裹 ${i + 1} 重量');
  }

  void _editPackageDims(int i) async {
    final pkg = o.packages[i];
    final result = await showModalBottomSheet<List<double>>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: _DimensionsEditForm(
          length: pkg.length,
          width: pkg.width,
          height: pkg.height,
          onUseSavedSize: () {
            Navigator.pop(sheetCtx);
            showToast(context, '从我的常用尺寸选择（mock）');
          },
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() {
      pkg.length = result[0];
      pkg.width = result[1];
      pkg.height = result[2];
    });
    showToast(context, '已更新包裹 ${i + 1} 尺寸');
  }

  void _changeCarrier(int i) async {
    final pkg = o.packages[i];
    final result = await showModalBottomSheet<(Carrier, double)>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) =>
          _CarrierPickerSheet(current: pkg.carrier, weight: pkg.weight),
    );
    if (!mounted || result == null) return;
    setState(() {
      pkg.carrier = result.$1;
      pkg.carrierPrice = result.$2;
    });
    showToast(context, '已切换为 ${result.$1.label}');
  }

  void _addPackage() {
    setState(() {
      _packageCounter += 1;
      o.packages.add(OrderPackage(id: 'p$_packageCounter', weight: 0));
    });
  }
}

class _ShipPilotBar extends StatelessWidget {
  const _ShipPilotBar({required this.productCount, required this.onTap});
  final int productCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7C3AED).withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.qr_code_scanner_rounded,
                  color: Colors.white,
                  size: 17,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Ship Pilot 验货',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.auto_awesome_rounded,
                          color: Colors.white70,
                          size: 12,
                        ),
                      ],
                    ),
                    SizedBox(height: 1),
                    Text(
                      '逐件扫码校验，避免错发',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '开始',
                      style: TextStyle(
                        color: const Color(0xFF6D28D9),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: Color(0xFF6D28D9),
                      size: 13,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderStatusBanner extends StatelessWidget {
  const _OrderStatusBanner({required this.order});
  final StoreOrder order;

  @override
  Widget build(BuildContext context) {
    final color = order.status.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.16),
            color.withValues(alpha: 0.06),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(order.status.icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      order.status.label,
                      style: TextStyle(
                        color: color,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _ChannelBadge(channel: order.channel, height: 22),
                  ],
                ),
                const SizedBox(height: 1),
                Text(
                  '${order.date} · ${order.channel.label} · ${order.packages.length} 件包裹',
                  style: const TextStyle(
                    color: AppColors.ink600,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          Text(
            order.amount,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w900,
              fontSize: 18,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderProductRow extends StatelessWidget {
  const _OrderProductRow({required this.p});
  final OrderProduct p;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.ink100,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.image_outlined,
              color: AppColors.ink400,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '× ${p.qty} · ${p.weight}${p.sku != null ? ' · ${p.sku}' : ''}',
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            p.price,
            style: const TextStyle(
              color: AppColors.ink900,
              fontWeight: FontWeight.w800,
              fontSize: 13.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _EditableAddressBlock extends StatelessWidget {
  const _EditableAddressBlock({
    required this.label,
    required this.icon,
    required this.tone,
    required this.address,
    required this.onEdit,
  });
  final String label;
  final IconData icon;
  final Color tone;
  final OrderAddress address;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.ink100,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onEdit,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 14, color: tone),
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: TextStyle(
                      color: tone,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.edit_outlined,
                    size: 14,
                    color: tone.withValues(alpha: 0.7),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                address.name,
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  height: 1.4,
                ),
              ),
              if (address.oneLine.isNotEmpty) ...[
                const SizedBox(height: 3),
                Text(
                  address.oneLine,
                  style: const TextStyle(
                    color: AppColors.ink700,
                    fontSize: 12.5,
                    height: 1.55,
                  ),
                ),
              ],
              if (address.phone.isNotEmpty || address.email.isNotEmpty) ...[
                const SizedBox(height: 6),
                Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  children: [
                    if (address.phone.isNotEmpty)
                      _ContactChip(
                        icon: Icons.phone_outlined,
                        text: address.phone,
                      ),
                    if (address.email.isNotEmpty)
                      _ContactChip(
                        icon: Icons.email_outlined,
                        text: address.email,
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactChip extends StatelessWidget {
  const _ContactChip({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: AppColors.ink500),
        const SizedBox(width: 3),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.ink600,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({
    required this.index,
    required this.package,
    required this.canDelete,
    required this.onEditWeight,
    required this.onEditDimensions,
    required this.onChangeCarrier,
    required this.onDelete,
  });
  final int index;
  final OrderPackage package;
  final bool canDelete;
  final VoidCallback onEditWeight;
  final VoidCallback onEditDimensions;
  final VoidCallback onChangeCarrier;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$index',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                '包裹',
                style: TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                ),
              ),
              const Spacer(),
              if (canDelete)
                IconButton(
                  tooltip: '删除包裹',
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  color: AppColors.danger,
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _PackageEditField(
                  icon: Icons.scale_rounded,
                  label: '重量',
                  value: package.weightLabel,
                  onTap: onEditWeight,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _PackageEditField(
                  icon: Icons.straighten_rounded,
                  label: '尺寸',
                  value: package.dimensionsLabel ?? '未填写',
                  faded: package.dimensionsLabel == null,
                  onTap: onEditDimensions,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Material(
            color: package.carrier != null
                ? package.carrier!.color.withValues(alpha: 0.05)
                : AppColors.ink100,
            borderRadius: BorderRadius.circular(11),
            child: InkWell(
              borderRadius: BorderRadius.circular(11),
              onTap: onChangeCarrier,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(
                    color: package.carrier != null
                        ? package.carrier!.color.withValues(alpha: 0.3)
                        : AppColors.ink200,
                  ),
                ),
                child: Row(
                  children: [
                    if (package.carrier != null) ...[
                      _CarrierBadge(carrier: package.carrier!, height: 22),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              package.carrier!.label,
                              style: const TextStyle(
                                color: AppColors.ink900,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              '运费 ${(package.carrierPrice ?? 0).toStringAsFixed(2)} € HT',
                              style: const TextStyle(
                                color: AppColors.ink500,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      Container(
                        width: 30,
                        height: 30,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.ink200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.local_shipping_outlined,
                          size: 16,
                          color: AppColors.ink500,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          '选择承运商',
                          style: TextStyle(
                            color: AppColors.ink600,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                    const Icon(
                      Icons.swap_horiz_rounded,
                      size: 16,
                      color: AppColors.ink500,
                    ),
                    const SizedBox(width: 2),
                    const Text(
                      '更换',
                      style: TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PackageEditField extends StatelessWidget {
  const _PackageEditField({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.faded = false,
  });
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.ink100,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            children: [
              Icon(icon, size: 14, color: AppColors.ink500),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 10.5,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      value,
                      style: TextStyle(
                        color: faded ? AppColors.ink400 : AppColors.ink900,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.edit_outlined,
                size: 13,
                color: AppColors.ink400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddressBookPicker extends StatelessWidget {
  const _AddressBookPicker({required this.tone, required this.onPick});
  final Color tone;
  final ValueChanged<AddressEntry> onPick;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: tone.withValues(alpha: 0.07),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          final picked = await showModalBottomSheet<AddressEntry>(
            context: context,
            backgroundColor: Colors.white,
            isScrollControlled: true,
            showDragHandle: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            builder: (sheetCtx) => Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
              ),
              child: const _AddressBookPickerSheet(),
            ),
          );
          if (picked != null) onPick(picked);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: tone.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Icon(Icons.contacts_rounded, size: 17, color: tone),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '从地址簿选择',
                  style: TextStyle(
                    color: tone,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${kAddressBook.length} 个',
                  style: TextStyle(
                    color: tone,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right_rounded, size: 18, color: tone),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddressBookPickerSheet extends StatefulWidget {
  const _AddressBookPickerSheet();

  @override
  State<_AddressBookPickerSheet> createState() =>
      _AddressBookPickerSheetState();
}

class _AddressBookPickerSheetState extends State<_AddressBookPickerSheet> {
  String _query = '';
  AddressType? _typeFilter;

  List<AddressEntry> get _filtered {
    return kAddressBook.where((e) {
      if (_typeFilter != null && e.type != _typeFilter) return false;
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return e.name.toLowerCase().contains(q) ||
          e.phone.toLowerCase().contains(q) ||
          e.address.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '从地址簿选择',
              style: TextStyle(
                color: AppColors.ink900,
                fontWeight: FontWeight.w800,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              autofocus: true,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: '搜索姓名、电话或地址',
                prefixIcon: const Icon(Icons.search_rounded),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: Row(
                children: [
                  for (final f in const [
                    (null, '全部'),
                    (AddressType.sender, '寄件人'),
                    (AddressType.receiver, '收件人'),
                  ]) ...[
                    _TicketFilterChip(
                      label: f.$2,
                      active: _typeFilter == f.$1,
                      onTap: () => setState(() => _typeFilter = f.$1),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: _filtered.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: _EmptyMini(text: '没有找到符合条件的地址'),
                    )
                  : ListView.separated(
                      shrinkWrap: true,
                      itemCount: _filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final e = _filtered[i];
                        return _AddressPickerRow(
                          entry: e,
                          onTap: () => Navigator.pop(context, e),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressPickerRow extends StatelessWidget {
  const _AddressPickerRow({required this.entry, required this.onTap});
  final AddressEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isSender = entry.type == AddressType.sender;
    final tone = isSender ? AppColors.primary : const Color(0xFFEC4899);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isSender
                      ? Icons.outbox_rounded
                      : Icons.person_pin_circle_rounded,
                  color: tone,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            entry.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        if (entry.favorite)
                          const Icon(
                            Icons.star_rounded,
                            color: Color(0xFFF59E0B),
                            size: 13,
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      entry.address,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.ink400,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddressEditForm extends StatefulWidget {
  const _AddressEditForm({
    required this.initial,
    required this.title,
    required this.tone,
  });
  final OrderAddress initial;
  final String title;
  final Color tone;

  @override
  State<_AddressEditForm> createState() => _AddressEditFormState();
}

class _AddressEditFormState extends State<_AddressEditForm> {
  late final _nameCtrl = TextEditingController(text: widget.initial.name);
  late final _companyCtrl = TextEditingController(text: widget.initial.company);
  late final _phoneCtrl = TextEditingController(text: widget.initial.phone);
  late final _emailCtrl = TextEditingController(text: widget.initial.email);
  late final _line1Ctrl = TextEditingController(text: widget.initial.line1);
  late final _line2Ctrl = TextEditingController(text: widget.initial.line2);
  late final _cityCtrl = TextEditingController(text: widget.initial.city);
  late final _zipCtrl = TextEditingController(text: widget.initial.zip);
  late final _countryCtrl = TextEditingController(text: widget.initial.country);

  @override
  void initState() {
    super.initState();
    for (final c in [
      _nameCtrl,
      _companyCtrl,
      _phoneCtrl,
      _emailCtrl,
      _line1Ctrl,
      _line2Ctrl,
      _cityCtrl,
      _zipCtrl,
      _countryCtrl,
    ]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [
      _nameCtrl,
      _companyCtrl,
      _phoneCtrl,
      _emailCtrl,
      _line1Ctrl,
      _line2Ctrl,
      _cityCtrl,
      _zipCtrl,
      _countryCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _valid =>
      _nameCtrl.text.trim().isNotEmpty &&
      _line1Ctrl.text.trim().isNotEmpty &&
      _cityCtrl.text.trim().isNotEmpty;

  void _fillFromEntry(AddressEntry e) {
    setState(() {
      _nameCtrl.text = e.name;
      _companyCtrl.text = e.company;
      _phoneCtrl.text = e.phone;
      _emailCtrl.text = e.email;
      _line1Ctrl.text = e.line1.isNotEmpty ? e.line1 : e.address;
      _line2Ctrl.text = '';
      _cityCtrl.text = e.city;
      _zipCtrl.text = e.zip;
      _countryCtrl.text = e.country;
    });
  }

  void _save() {
    Navigator.pop(
      context,
      OrderAddress(
        name: _nameCtrl.text.trim(),
        company: _companyCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        line1: _line1Ctrl.text.trim(),
        line2: _line2Ctrl.text.trim(),
        city: _cityCtrl.text.trim(),
        zip: _zipCtrl.text.trim(),
        country: _countryCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: widget.tone.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.contact_mail_outlined,
                    color: widget.tone,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _AddressBookPicker(tone: widget.tone, onPick: _fillFromEntry),
            const SizedBox(height: 14),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _TextRow(
                      label: '姓名',
                      required: true,
                      controller: _nameCtrl,
                      icon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '公司（可选）',
                      controller: _companyCtrl,
                      icon: Icons.business_outlined,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: _TextRow(
                            label: '电话',
                            controller: _phoneCtrl,
                            keyboard: TextInputType.phone,
                            icon: Icons.phone_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '邮箱',
                      controller: _emailCtrl,
                      keyboard: TextInputType.emailAddress,
                      icon: Icons.email_outlined,
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '地址行 1',
                      required: true,
                      controller: _line1Ctrl,
                      icon: Icons.home_outlined,
                    ),
                    const SizedBox(height: 12),
                    _TextRow(label: '地址行 2（可选）', controller: _line2Ctrl),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _TextRow(
                            label: '邮编',
                            controller: _zipCtrl,
                            keyboard: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 3,
                          child: _TextRow(
                            label: '城市',
                            required: true,
                            controller: _cityCtrl,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '国家 / 地区',
                      controller: _countryCtrl,
                      hint: 'FR',
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: const Text('取消'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    onPressed: _valid ? _save : null,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      backgroundColor: widget.tone,
                      disabledBackgroundColor: widget.tone.withValues(
                        alpha: 0.35,
                      ),
                      disabledForegroundColor: Colors.white,
                    ),
                    child: const Text('保存'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NumberEditForm extends StatefulWidget {
  const _NumberEditForm({
    required this.title,
    required this.initial,
    required this.suffix,
    this.hint,
  });
  final String title;
  final double initial;
  final String suffix;
  final String? hint;

  @override
  State<_NumberEditForm> createState() => _NumberEditFormState();
}

class _NumberEditFormState extends State<_NumberEditForm> {
  late final TextEditingController _ctrl = TextEditingController(
    text: widget.initial == 0
        ? ''
        : (widget.initial == widget.initial.toInt()
              ? widget.initial.toInt().toString()
              : widget.initial.toString()),
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              color: AppColors.ink900,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _ctrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: true,
            decoration: InputDecoration(
              hintText: widget.hint ?? '0',
              suffixText: widget.suffix,
              suffixStyle: const TextStyle(
                color: AppColors.ink500,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
                horizontal: 16,
              ),
            ),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('取消'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: () {
                    final v = double.tryParse(_ctrl.text.trim());
                    if (v == null) return;
                    Navigator.pop(context, v);
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('确定'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DimensionsEditForm extends StatefulWidget {
  const _DimensionsEditForm({
    required this.length,
    required this.width,
    required this.height,
    required this.onUseSavedSize,
  });
  final double length;
  final double width;
  final double height;
  final VoidCallback onUseSavedSize;

  @override
  State<_DimensionsEditForm> createState() => _DimensionsEditFormState();
}

class _DimensionsEditFormState extends State<_DimensionsEditForm> {
  late final _lCtrl = TextEditingController(
    text: widget.length == 0 ? '' : OrderPackage._fmtDim(widget.length),
  );
  late final _wCtrl = TextEditingController(
    text: widget.width == 0 ? '' : OrderPackage._fmtDim(widget.width),
  );
  late final _hCtrl = TextEditingController(
    text: widget.height == 0 ? '' : OrderPackage._fmtDim(widget.height),
  );

  @override
  void dispose() {
    _lCtrl.dispose();
    _wCtrl.dispose();
    _hCtrl.dispose();
    super.dispose();
  }

  bool get _valid {
    final l = double.tryParse(_lCtrl.text.trim());
    final w = double.tryParse(_wCtrl.text.trim());
    final h = double.tryParse(_hCtrl.text.trim());
    return l != null && l > 0 && w != null && w > 0 && h != null && h > 0;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  '修改尺寸',
                  style: TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: widget.onUseSavedSize,
                icon: const Icon(Icons.list_alt_rounded, size: 15),
                label: const Text('我的尺寸'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _NumberInput(
                  label: '长',
                  controller: _lCtrl,
                  suffix: 'cm',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _NumberInput(
                  label: '宽',
                  controller: _wCtrl,
                  suffix: 'cm',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _NumberInput(
                  label: '高',
                  controller: _hCtrl,
                  suffix: 'cm',
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('取消'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: _valid
                      ? () => Navigator.pop(context, [
                          double.parse(_lCtrl.text.trim()),
                          double.parse(_wCtrl.text.trim()),
                          double.parse(_hCtrl.text.trim()),
                        ])
                      : null,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: const Text('保存'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CarrierPickerSheet extends StatelessWidget {
  const _CarrierPickerSheet({required this.current, required this.weight});
  final Carrier? current;
  final double weight;

  static const _basePrices = <Carrier, double>{
    Carrier.chronopost: 4.09,
    Carrier.mondialRelay: 3.40,
    Carrier.colissimo: 5.20,
    Carrier.dpd: 4.80,
    Carrier.fedex: 12.50,
    Carrier.ups: 11.20,
    Carrier.gls: 8.50,
  };

  double _price(Carrier c) {
    final base = _basePrices[c]!;
    final w = weight <= 0 ? 0.5 : weight;
    return base + (w > 1 ? (w - 1) * 0.85 : 0);
  }

  @override
  Widget build(BuildContext context) {
    final sorted = [...Carrier.values]
      ..sort((a, b) => _price(a).compareTo(_price(b)));
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '选择承运商',
              style: TextStyle(
                color: AppColors.ink900,
                fontWeight: FontWeight.w800,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '基于包裹重量 ${weight <= 0 ? "—" : "${weight}kg"} 的实时报价',
              style: const TextStyle(color: AppColors.ink500, fontSize: 12),
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < sorted.length; i++) ...[
              _CarrierOption(
                carrier: sorted[i],
                price: _price(sorted[i]),
                selected: sorted[i] == current,
                cheapest: i == 0,
                onTap: () =>
                    Navigator.pop(context, (sorted[i], _price(sorted[i]))),
              ),
              if (i != sorted.length - 1) const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _CarrierOption extends StatelessWidget {
  const _CarrierOption({
    required this.carrier,
    required this.price,
    required this.selected,
    required this.cheapest,
    required this.onTap,
  });
  final Carrier carrier;
  final double price;
  final bool selected;
  final bool cheapest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
            color: selected ? AppColors.primary.withValues(alpha: 0.04) : null,
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 38,
                padding: const EdgeInsets.all(4),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.ink200),
                ),
                child: BrandLogo(asset: carrier.asset, height: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          carrier.label,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                        if (cheapest) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              '最便宜',
                              style: TextStyle(
                                color: AppColors.success,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      '预计 2-3 工作日',
                      style: TextStyle(color: AppColors.ink500, fontSize: 11.5),
                    ),
                  ],
                ),
              ),
              Text(
                '${price.toStringAsFixed(2)} €',
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Print Pilot ----------------

enum PrintScanStatus { success, failed, pending }

class PrintScan {
  PrintScan({
    required this.ref,
    required this.scannedAt,
    required this.status,
    required this.operator,
    this.carrier,
    this.trackingNumber,
    this.errorMessage,
    this.printed = false,
  });

  final String ref;
  final String scannedAt;
  final String operator;
  PrintScanStatus status;
  Carrier? carrier;
  String? trackingNumber;
  String? errorMessage;
  bool printed;
}

const _mockOperators = ['Ling Bo', '李华', '张伟', '王芳', '刘洋'];

List<PrintScan> _seedPrintScans() => [
  PrintScan(
    ref: '#51402',
    scannedAt: '10/06 01:41',
    operator: '李华',
    status: PrintScanStatus.failed,
    errorMessage: '取件点已被关闭，请重新选择',
  ),
  PrintScan(
    ref: '#51420',
    scannedAt: '10/06 01:40',
    operator: '李华',
    status: PrintScanStatus.failed,
    errorMessage: '订单未匹配到路线规则，请检查',
  ),
  PrintScan(
    ref: '#51366',
    scannedAt: '09/06 02:09',
    operator: '张伟',
    status: PrintScanStatus.success,
    carrier: Carrier.mondialRelay,
    trackingNumber: '72773505',
    printed: true,
  ),
  PrintScan(
    ref: '#51299',
    scannedAt: '08/06 04:11',
    operator: '王芳',
    status: PrintScanStatus.success,
    carrier: Carrier.gls,
    trackingNumber: 'ZWLMBK5N',
    printed: true,
  ),
  PrintScan(
    ref: '#51239',
    scannedAt: '08/06 12:33',
    operator: '李华',
    status: PrintScanStatus.success,
    carrier: Carrier.chronopost,
    trackingNumber: 'XR639346035TS',
    printed: true,
  ),
  PrintScan(
    ref: '#51257',
    scannedAt: '08/06 12:33',
    operator: '刘洋',
    status: PrintScanStatus.failed,
    errorMessage: '取件点已被关闭，请重新选择',
  ),
  PrintScan(
    ref: '#51274',
    scannedAt: '08/06 12:32',
    operator: '李华',
    status: PrintScanStatus.success,
    carrier: Carrier.chronopost,
    trackingNumber: 'XT330814965TS',
    printed: true,
  ),
];

class PrintPilotScreen extends StatefulWidget {
  const PrintPilotScreen({super.key});

  @override
  State<PrintPilotScreen> createState() => _PrintPilotScreenState();
}

class _PrintPilotScreenState extends State<PrintPilotScreen> {
  late final List<PrintScan> _scans = _seedPrintScans();
  final _manualCtrl = TextEditingController();
  PrintScanStatus? _filter;
  int _counter = 0;

  @override
  void dispose() {
    _manualCtrl.dispose();
    super.dispose();
  }

  int _todayCount() => _scans.length;
  int _todaySuccess() =>
      _scans.where((s) => s.status == PrintScanStatus.success).length;
  int _todayFail() =>
      _scans.where((s) => s.status == PrintScanStatus.failed).length;

  List<PrintScan> get _filtered => _filter == null
      ? _scans
      : _scans.where((s) => s.status == _filter).toList();

  void _onScan() {
    setState(() {
      _counter++;
      final lucky = _counter % 3 != 0; // 2/3 success rate for mock
      final carriers = [
        Carrier.chronopost,
        Carrier.mondialRelay,
        Carrier.gls,
        Carrier.colissimo,
      ];
      _scans.insert(
        0,
        PrintScan(
          ref: '#5${1500 + _counter}',
          scannedAt: '刚刚',
          operator: _mockOperators.first,
          status: lucky ? PrintScanStatus.success : PrintScanStatus.failed,
          carrier: lucky ? carriers[_counter % carriers.length] : null,
          trackingNumber: lucky
              ? 'TRK${(_counter * 7).toString().padLeft(6, '0')}'
              : null,
          errorMessage: lucky ? null : '订单未匹配到路线规则，请检查',
          printed: lucky,
        ),
      );
    });
    final last = _scans.first;
    if (last.status == PrintScanStatus.success) {
      showToast(context, '${last.ref} 面单已自动打印');
    } else {
      showToast(context, '${last.ref} 扫码失败：${last.errorMessage}');
    }
  }

  void _onManualSubmit(String v) {
    if (v.trim().isEmpty) return;
    _onScan();
    _manualCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Print Pilot',
      subtitle: '扫码 → 自动匹配 → 打印面单',
      leadingBack: true,
      brandTint: const Color(0xFFE7EEFF),
      action: IconButton(
        tooltip: '筛选',
        icon: const Icon(Icons.tune_rounded),
        onPressed: () => _showFilter(context),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _PrintScanHero(
            manualCtrl: _manualCtrl,
            onScan: _onScan,
            onSubmit: _onManualSubmit,
          ),
          const SizedBox(height: 14),
          _PrintStatBar(
            total: _todayCount(),
            success: _todaySuccess(),
            fail: _todayFail(),
            activeFilter: _filter,
            onFilter: (f) => setState(() => _filter = f),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(child: _WorkbenchSectionHeader(title: '扫描历史')),
              Text(
                '${_filtered.length} 条',
                style: const TextStyle(
                  color: AppColors.ink500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: _EmptyMini(text: '当前筛选下暂无记录'),
            )
          else
            for (final scan in _filtered) ...[
              _PrintScanRow(
                scan: scan,
                onTap: () => _showScanActions(context, scan),
              ),
              const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }

  void _showScanActions(BuildContext context, PrintScan scan) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scan.status == PrintScanStatus.success
                          ? AppColors.success.withValues(alpha: 0.14)
                          : AppColors.danger.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      scan.status == PrintScanStatus.success
                          ? Icons.check_circle_rounded
                          : Icons.error_outline_rounded,
                      color: scan.status == PrintScanStatus.success
                          ? AppColors.success
                          : AppColors.danger,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          scan.ref,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            const Icon(
                              Icons.person_outline_rounded,
                              size: 12,
                              color: AppColors.ink500,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              scan.operator,
                              style: const TextStyle(
                                color: AppColors.ink600,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              scan.scannedAt,
                              style: const TextStyle(
                                color: AppColors.ink500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Divider(height: 1, color: AppColors.ink200),
              if (scan.status == PrintScanStatus.success) ...[
                _ActionRow(
                  icon: Icons.print_rounded,
                  label: '重新打印',
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    showToast(context, '${scan.ref} 已重新发送到打印机');
                  },
                ),
                _ActionRow(
                  icon: Icons.copy_rounded,
                  label: '复制运单号',
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    Clipboard.setData(
                      ClipboardData(text: scan.trackingNumber ?? ''),
                    );
                    showToast(context, '已复制 ${scan.trackingNumber}');
                  },
                ),
                _ActionRow(
                  icon: Icons.local_shipping_outlined,
                  label: '查看物流',
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    showToast(context, '打开物流轨迹（mock）');
                  },
                ),
              ] else ...[
                _ActionRow(
                  icon: Icons.warning_amber_rounded,
                  label: '查看错误详情',
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    showToast(context, scan.errorMessage ?? '错误详情');
                  },
                ),
                _ActionRow(
                  icon: Icons.swap_horiz_rounded,
                  label: '手动选择承运商重试',
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    showToast(context, '弹出承运商选择（mock）');
                  },
                ),
                _ActionRow(
                  icon: Icons.refresh_rounded,
                  label: '重新匹配规则',
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    setState(() {
                      scan.status = PrintScanStatus.success;
                      scan.carrier = Carrier.chronopost;
                      scan.trackingNumber = 'TRK000${_counter++}';
                      scan.errorMessage = null;
                      scan.printed = true;
                    });
                    showToast(context, '${scan.ref} 已匹配并打印');
                  },
                ),
              ],
              _ActionRow(
                icon: Icons.delete_outline_rounded,
                label: '从历史移除',
                destructive: true,
                onTap: () {
                  Navigator.pop(sheetCtx);
                  setState(() => _scans.remove(scan));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFilter(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '高级筛选',
                style: TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 14),
              for (final f in const [
                ('日期范围', '近 7 天'),
                ('承运商', '全部'),
                ('运单号', '—'),
                ('订单引用', '—'),
              ])
                _FilterRow(label: f.$1, value: f.$2),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.pop(sheetCtx),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text('应用筛选'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrintScanHero extends StatelessWidget {
  const _PrintScanHero({
    required this.manualCtrl,
    required this.onScan,
    required this.onSubmit,
  });
  final TextEditingController manualCtrl;
  final VoidCallback onScan;
  final ValueChanged<String> onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.32),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: InkWell(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              onTap: onScan,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 22,
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.08),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Container(
                          width: 60,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.qr_code_scanner_rounded,
                            color: AppColors.primary,
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      '点击扫描订单条码',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '扫码后自动匹配规则并发送到默认打印机',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 0, 8, 12),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: manualCtrl,
                      onSubmitted: onSubmit,
                      decoration: InputDecoration(
                        hintText: '或手动输入订单号',
                        prefixIcon: const Icon(
                          Icons.keyboard_rounded,
                          size: 18,
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: '确认',
                  icon: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                  ),
                  onPressed: () => onSubmit(manualCtrl.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PrintStatBar extends StatelessWidget {
  const _PrintStatBar({
    required this.total,
    required this.success,
    required this.fail,
    required this.activeFilter,
    required this.onFilter,
  });
  final int total;
  final int success;
  final int fail;
  final PrintScanStatus? activeFilter;
  final ValueChanged<PrintScanStatus?> onFilter;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatChip(
            label: '今日',
            value: '$total',
            color: AppColors.ink700,
            active: activeFilter == null,
            onTap: () => onFilter(null),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatChip(
            label: '成功',
            value: '$success',
            color: AppColors.success,
            active: activeFilter == PrintScanStatus.success,
            onTap: () => onFilter(
              activeFilter == PrintScanStatus.success
                  ? null
                  : PrintScanStatus.success,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StatChip(
            label: '失败',
            value: '$fail',
            color: AppColors.danger,
            active: activeFilter == PrintScanStatus.failed,
            onTap: () => onFilter(
              activeFilter == PrintScanStatus.failed
                  ? null
                  : PrintScanStatus.failed,
            ),
          ),
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
    required this.active,
    required this.onTap,
  });
  final String label;
  final String value;
  final Color color;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? color.withValues(alpha: 0.12) : Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: active ? color.withValues(alpha: 0.4) : AppColors.border,
              width: active ? 1.3 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: active ? color : AppColors.ink500,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  color: active ? color : AppColors.ink900,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrintScanRow extends StatelessWidget {
  const _PrintScanRow({required this.scan, required this.onTap});
  final PrintScan scan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final success = scan.status == PrintScanStatus.success;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: success
                  ? AppColors.border
                  : AppColors.danger.withValues(alpha: 0.25),
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: success
                      ? AppColors.success.withValues(alpha: 0.14)
                      : AppColors.danger.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  success
                      ? Icons.check_circle_rounded
                      : Icons.error_outline_rounded,
                  color: success ? AppColors.success : AppColors.danger,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          scan.ref,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.person_outline_rounded,
                          size: 11,
                          color: AppColors.ink400,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          scan.operator,
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          scan.scannedAt,
                          style: const TextStyle(
                            color: AppColors.ink400,
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    if (success)
                      Row(
                        children: [
                          if (scan.carrier != null) ...[
                            _CarrierBadge(carrier: scan.carrier!, height: 18),
                            const SizedBox(width: 6),
                          ],
                          Flexible(
                            child: Text(
                              scan.trackingNumber ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.ink600,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          if (scan.printed)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.success.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Text(
                                '已打印',
                                style: TextStyle(
                                  color: AppColors.success,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                        ],
                      )
                    else
                      Text(
                        scan.errorMessage ?? '未知错误',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.danger,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.ink400,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Quote / Pricing ----------------

class _Country {
  const _Country(this.code, this.name, this.flag);
  final String code;
  final String name;
  final String flag;
}

const _countries = [
  _Country('FR', 'France', '🇫🇷'),
  _Country('DE', 'Germany', '🇩🇪'),
  _Country('IT', 'Italy', '🇮🇹'),
  _Country('ES', 'Spain', '🇪🇸'),
  _Country('BE', 'Belgium', '🇧🇪'),
  _Country('NL', 'Netherlands', '🇳🇱'),
  _Country('GB', 'United Kingdom', '🇬🇧'),
  _Country('US', 'United States', '🇺🇸'),
  _Country('CN', 'China', '🇨🇳'),
];

class _Service {
  const _Service({
    required this.carrier,
    required this.name,
    required this.delivery,
    required this.basePrice,
    required this.serviceType,
  });
  final Carrier carrier;
  final String name;
  final String delivery;
  final double basePrice; // HT base for 0.5kg
  final _ServiceType serviceType;
}

enum _ServiceType { home, relay, express, returns }

extension on _ServiceType {
  String get label => switch (this) {
    _ServiceType.home => '送货上门',
    _ServiceType.relay => '取件点',
    _ServiceType.express => '加急',
    _ServiceType.returns => '退件',
  };
  Color get color => switch (this) {
    _ServiceType.home => const Color(0xFF2563EB),
    _ServiceType.relay => const Color(0xFF10B981),
    _ServiceType.express => const Color(0xFFEF4444),
    _ServiceType.returns => const Color(0xFFF59E0B),
  };
}

const _allServices = <_Service>[
  _Service(
    carrier: Carrier.chronopost,
    name: 'Chrono 2Shop Direct SML',
    delivery: '24–48h',
    basePrice: 3.66,
    serviceType: _ServiceType.relay,
  ),
  _Service(
    carrier: Carrier.chronopost,
    name: 'Chronopost SML 13',
    delivery: '24h',
    basePrice: 8.28,
    serviceType: _ServiceType.express,
  ),
  _Service(
    carrier: Carrier.chronopost,
    name: 'Chrono Relais 13H SML',
    delivery: '24h',
    basePrice: 6.89,
    serviceType: _ServiceType.relay,
  ),
  _Service(
    carrier: Carrier.chronopost,
    name: 'Chrono 13H B2C SML',
    delivery: '24h',
    basePrice: 8.68,
    serviceType: _ServiceType.express,
  ),
  _Service(
    carrier: Carrier.gls,
    name: 'GLS SML',
    delivery: '24–48h',
    basePrice: 11.30,
    serviceType: _ServiceType.home,
  ),
  _Service(
    carrier: Carrier.gls,
    name: 'GLS FDS TRACK SML',
    delivery: '24–48h',
    basePrice: 6.03,
    serviceType: _ServiceType.home,
  ),
  _Service(
    carrier: Carrier.colissimo,
    name: 'Colissimo sans signature SML',
    delivery: '24–48h',
    basePrice: 5.58,
    serviceType: _ServiceType.home,
  ),
  _Service(
    carrier: Carrier.colissimo,
    name: 'Colissimo avec signature SML',
    delivery: '24–48h',
    basePrice: 7.43,
    serviceType: _ServiceType.home,
  ),
  _Service(
    carrier: Carrier.colissimo,
    name: 'Colissimo Bureau de Poste SML',
    delivery: '24–48h',
    basePrice: 4.15,
    serviceType: _ServiceType.relay,
  ),
  _Service(
    carrier: Carrier.colissimo,
    name: 'Colissimo Point Relais SML',
    delivery: '24–48h',
    basePrice: 4.15,
    serviceType: _ServiceType.relay,
  ),
  _Service(
    carrier: Carrier.mondialRelay,
    name: 'Mondial Relay SML L',
    delivery: '48h',
    basePrice: 2.83,
    serviceType: _ServiceType.relay,
  ),
  _Service(
    carrier: Carrier.dpd,
    name: 'DPD Classic SML',
    delivery: '24–48h',
    basePrice: 5.20,
    serviceType: _ServiceType.home,
  ),
];

enum _QuoteSort { priceAsc, deliveryAsc }

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tab = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '报价查询',
      subtitle: '实时报价 + 完整价目表',
      leadingBack: true,
      brandTint: const Color(0xFFFFF4DD),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 6, 16, 6),
            decoration: BoxDecoration(
              color: AppColors.ink100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tab,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: AppShadows.soft,
              ),
              indicatorPadding: const EdgeInsets.all(4),
              dividerColor: Colors.transparent,
              labelColor: AppColors.ink900,
              unselectedLabelColor: AppColors.ink500,
              labelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              tabs: const [
                Tab(text: '快速报价'),
                Tab(text: '完整价目表'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tab,
              children: const [_QuickQuoteTab(), _PriceTableTab()],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickQuoteTab extends StatefulWidget {
  const _QuickQuoteTab();

  @override
  State<_QuickQuoteTab> createState() => _QuickQuoteTabState();
}

class _QuickQuoteTabState extends State<_QuickQuoteTab> {
  _Country _fromCountry = _countries.first;
  _Country _toCountry = _countries.first;
  final _zipCtrl = TextEditingController(text: '75020');
  final _weightCtrl = TextEditingController(text: '1');
  final _lengthCtrl = TextEditingController();
  final _widthCtrl = TextEditingController();
  final _heightCtrl = TextEditingController();
  int _packageCount = 1;
  _QuoteSort _sort = _QuoteSort.priceAsc;

  @override
  void initState() {
    super.initState();
    for (final c in [
      _weightCtrl,
      _zipCtrl,
      _lengthCtrl,
      _widthCtrl,
      _heightCtrl,
    ]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _zipCtrl.dispose();
    _weightCtrl.dispose();
    _lengthCtrl.dispose();
    _widthCtrl.dispose();
    _heightCtrl.dispose();
    super.dispose();
  }

  double get _weight => double.tryParse(_weightCtrl.text.trim()) ?? 1.0;

  bool get _international => _fromCountry.code != _toCountry.code;

  List<_QuoteResult> get _results {
    final w = _weight <= 0 ? 1.0 : _weight;
    final list = _allServices.map((s) {
      var base = s.basePrice;
      base += (w > 0.5 ? (w - 0.5) * 0.85 : 0);
      if (_international) base += 4.5;
      final fuelTax = base * 0.06;
      final ht = base * _packageCount;
      final ttc = (base + fuelTax) * _packageCount * 1.2;
      return _QuoteResult(service: s, ht: ht, ttc: ttc, fuelTax: fuelTax);
    }).toList();
    switch (_sort) {
      case _QuoteSort.priceAsc:
        list.sort((a, b) => a.ttc.compareTo(b.ttc));
        break;
      case _QuoteSort.deliveryAsc:
        list.sort((a, b) => a.service.delivery.compareTo(b.service.delivery));
        break;
    }
    return list;
  }

  Future<void> _pickCountry(bool from) async {
    final picked = await showModalBottomSheet<_Country>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(sheetCtx).size.height * 0.6,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  from ? '寄出国家 / 地区' : '目的国家 / 地区',
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: _countries.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1, color: AppColors.ink200),
                    itemBuilder: (context, i) {
                      final c = _countries[i];
                      return ListTile(
                        leading: Text(
                          c.flag,
                          style: const TextStyle(fontSize: 22),
                        ),
                        title: Text(
                          '${c.code} · ${c.name}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        onTap: () => Navigator.pop(context, c),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (picked == null) return;
    setState(() {
      if (from) {
        _fromCountry = picked;
      } else {
        _toCountry = picked;
      }
    });
  }

  void _useDefaultSize() {
    setState(() {
      _lengthCtrl.text = '40';
      _widthCtrl.text = '30';
      _heightCtrl.text = '20';
      _weightCtrl.text = '3';
    });
    showToast(context, '已应用默认中号箱尺寸');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
      children: [
        _SectionCard(
          title: '目的地',
          icon: Icons.public_rounded,
          children: [
            Row(
              children: [
                Expanded(
                  child: _CountryButton(
                    label: '从',
                    country: _fromCountry,
                    onTap: () => _pickCountry(true),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.ink400,
                  size: 16,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _CountryButton(
                    label: '到',
                    country: _toCountry,
                    onTap: () => _pickCountry(false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _TextRow(
              label: '目的邮编',
              controller: _zipCtrl,
              icon: Icons.location_on_outlined,
              keyboard: TextInputType.number,
              hint: '如 75020',
            ),
          ],
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: '包裹规格',
          icon: Icons.inventory_2_outlined,
          trailing: TextButton.icon(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: _useDefaultSize,
            icon: const Icon(Icons.flash_on_rounded, size: 14),
            label: const Text('用默认'),
          ),
          children: [
            Row(
              children: [
                Expanded(
                  child: _NumberInput(
                    label: '长',
                    controller: _lengthCtrl,
                    suffix: 'cm',
                    required: false,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _NumberInput(
                    label: '宽',
                    controller: _widthCtrl,
                    suffix: 'cm',
                    required: false,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _NumberInput(
                    label: '高',
                    controller: _heightCtrl,
                    suffix: 'cm',
                    required: false,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _NumberInput(
                    label: '重量',
                    controller: _weightCtrl,
                    suffix: 'kg',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _PackageCountStepper(
                    count: _packageCount,
                    onChanged: (v) => setState(() => _packageCount = v),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _WorkbenchSectionHeader(title: '可选服务（${_results.length}）'),
            ),
            _SortDropdown(
              value: _sort,
              onChanged: (v) => setState(() => _sort = v),
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (final r in _results) ...[
          _QuoteResultCard(
            result: r,
            cheapest: r == _results.first && _sort == _QuoteSort.priceAsc,
            onPick: () => showToast(context, '已选择 ${r.service.name}，正在创建寄件…'),
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: () => showToast(context, '已保存报价为草稿'),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
            backgroundColor: const Color(0xFFF59E0B),
          ),
          icon: const Icon(Icons.bookmark_add_outlined, size: 17),
          label: const Text('保存报价 / 转为寄件'),
        ),
      ],
    );
  }
}

class _QuoteResult {
  const _QuoteResult({
    required this.service,
    required this.ht,
    required this.ttc,
    required this.fuelTax,
  });
  final _Service service;
  final double ht;
  final double ttc;
  final double fuelTax;
}

class _CountryButton extends StatelessWidget {
  const _CountryButton({
    required this.label,
    required this.country,
    required this.onTap,
  });
  final String label;
  final _Country country;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.ink100,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Text(country.flag, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 10.5,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '${country.code} · ${country.name}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.expand_more_rounded,
                color: AppColors.ink400,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PackageCountStepper extends StatelessWidget {
  const _PackageCountStepper({required this.count, required this.onChanged});
  final int count;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '数量',
          style: TextStyle(
            color: AppColors.ink700,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              _StepBtn(
                icon: Icons.remove_rounded,
                onTap: count > 1 ? () => onChanged(count - 1) : null,
              ),
              Expanded(
                child: Center(
                  child: Text(
                    '$count',
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w800,
                      fontSize: 14.5,
                    ),
                  ),
                ),
              ),
              _StepBtn(
                icon: Icons.add_rounded,
                onTap: count < 99 ? () => onChanged(count + 1) : null,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StepBtn extends StatelessWidget {
  const _StepBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 36,
        height: 44,
        child: Icon(
          icon,
          size: 18,
          color: onTap == null ? AppColors.ink300 : AppColors.primary,
        ),
      ),
    );
  }
}

class _SortDropdown extends StatelessWidget {
  const _SortDropdown({required this.value, required this.onChanged});
  final _QuoteSort value;
  final ValueChanged<_QuoteSort> onChanged;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () async {
          final picked = await showModalBottomSheet<_QuoteSort>(
            context: context,
            backgroundColor: Colors.white,
            showDragHandle: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            builder: (sheetCtx) => SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.euro_rounded),
                    title: const Text('按价格从低到高'),
                    trailing: value == _QuoteSort.priceAsc
                        ? const Icon(
                            Icons.check_rounded,
                            color: AppColors.primary,
                          )
                        : null,
                    onTap: () => Navigator.pop(sheetCtx, _QuoteSort.priceAsc),
                  ),
                  ListTile(
                    leading: const Icon(Icons.schedule_rounded),
                    title: const Text('按时效快慢'),
                    trailing: value == _QuoteSort.deliveryAsc
                        ? const Icon(
                            Icons.check_rounded,
                            color: AppColors.primary,
                          )
                        : null,
                    onTap: () =>
                        Navigator.pop(sheetCtx, _QuoteSort.deliveryAsc),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          );
          if (picked != null) onChanged(picked);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                value == _QuoteSort.priceAsc
                    ? Icons.euro_rounded
                    : Icons.schedule_rounded,
                size: 13,
                color: AppColors.ink600,
              ),
              const SizedBox(width: 4),
              Text(
                value == _QuoteSort.priceAsc ? '价格' : '时效',
                style: const TextStyle(
                  color: AppColors.ink700,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.expand_more_rounded,
                size: 14,
                color: AppColors.ink500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuoteResultCard extends StatelessWidget {
  const _QuoteResultCard({
    required this.result,
    required this.cheapest,
    required this.onPick,
  });
  final _QuoteResult result;
  final bool cheapest;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final s = result.service;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPick,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: cheapest
                  ? AppColors.success.withValues(alpha: 0.45)
                  : AppColors.border,
              width: cheapest ? 1.5 : 1,
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 30,
                    padding: const EdgeInsets.all(2),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.ink200),
                    ),
                    child: BrandLogo(asset: s.carrier.asset, height: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                s.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.ink900,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                            if (cheapest) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withValues(
                                    alpha: 0.14,
                                  ),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: const Text(
                                  '最便宜',
                                  style: TextStyle(
                                    color: AppColors.success,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.schedule_rounded,
                              size: 12,
                              color: AppColors.ink500,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              s.delivery,
                              style: const TextStyle(
                                color: AppColors.ink500,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: s.serviceType.color.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                s.serviceType.label,
                                style: TextStyle(
                                  color: s.serviceType.color,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(height: 1, color: AppColors.ink100),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${result.ttc.toStringAsFixed(2)} €',
                        style: TextStyle(
                          color: cheapest
                              ? AppColors.success
                              : AppColors.ink900,
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.4,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            '${result.ht.toStringAsFixed(2)} € HT',
                            style: const TextStyle(
                              color: AppColors.ink500,
                              fontSize: 11.5,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              '+ 燃油税',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: onPick,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 36),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      backgroundColor: cheapest
                          ? AppColors.success
                          : AppColors.primary,
                    ),
                    icon: const Icon(Icons.local_shipping_rounded, size: 14),
                    label: const Text('选择'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriceTableTab extends StatefulWidget {
  const _PriceTableTab();

  @override
  State<_PriceTableTab> createState() => _PriceTableTabState();
}

class _PriceTableTabState extends State<_PriceTableTab> {
  int _category = 0; // 0=Fret, 1=Frais service, 2=Surcharge, 3=Taxe fuel
  String _query = '';
  Carrier? _carrierFilter;
  String? _fromFilter;
  String? _toFilter;

  List<String> get _fromOptions {
    final s = <String>{};
    for (final r in _mockRules) {
      s.add(r.from);
    }
    return s.toList()..sort();
  }

  List<String> get _toOptions {
    final s = <String>{};
    for (final r in _mockRules) {
      s.add(r.to);
    }
    return s.toList()..sort();
  }

  Future<void> _pickCountry({required bool from}) async {
    final options = from ? _fromOptions : _toOptions;
    final current = from ? _fromFilter : _toFilter;
    final picked = await showModalBottomSheet<String?>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                from ? '寄件国家 / 地区' : '收件国家 / 地区',
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 10),
              _PriceCountryOption(
                code: null,
                label: '全部',
                selected: current == null,
                onTap: () => Navigator.pop(sheetCtx, null),
              ),
              for (final c in options)
                _PriceCountryOption(
                  code: c,
                  label: c,
                  selected: current == c,
                  onTap: () => Navigator.pop(sheetCtx, c),
                ),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;
    setState(() {
      if (from) {
        _fromFilter = picked;
      } else {
        _toFilter = picked;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['运费', '服务费', '附加费', '燃油税'];
    final rules = _filteredRules();
    final hasCountryFilter = _fromFilter != null || _toFilter != null;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: '搜索服务名称或承运商',
              prefixIcon: const Icon(Icons.search_rounded),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 16,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              return _TicketFilterChip(
                label: categories[i],
                active: _category == i,
                onTap: () => setState(() => _category = i),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: _CountryFilterButton(
                  label: '寄件',
                  value: _fromFilter,
                  onTap: () => _pickCountry(from: true),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 14,
                color: AppColors.ink400,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _CountryFilterButton(
                  label: '收件',
                  value: _toFilter,
                  onTap: () => _pickCountry(from: false),
                ),
              ),
              if (hasCountryFilter) ...[
                const SizedBox(width: 6),
                IconButton(
                  tooltip: '清除',
                  onPressed: () => setState(() {
                    _fromFilter = null;
                    _toFilter = null;
                  }),
                  icon: const Icon(Icons.close_rounded, size: 16),
                  color: AppColors.ink500,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _CarrierFilterChip(
                active: _carrierFilter == null,
                onTap: () => setState(() => _carrierFilter = null),
              ),
              const SizedBox(width: 8),
              for (final c in Carrier.values) ...[
                _CarrierFilterChip(
                  carrier: c,
                  active: _carrierFilter == c,
                  onTap: () => setState(() => _carrierFilter = c),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                '${rules.length} 条规则',
                style: const TextStyle(
                  color: AppColors.ink500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () => showToast(context, '导出 Excel（mock）'),
                icon: const Icon(Icons.file_download_outlined, size: 14),
                label: const Text('导出'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: rules.isEmpty
              ? const _TicketEmpty()
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: rules.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, i) => _PriceRuleCard(rule: rules[i]),
                ),
        ),
      ],
    );
  }

  List<_PriceRule> _filteredRules() {
    return _mockRules.where((r) {
      if (_carrierFilter != null && r.carrier != _carrierFilter) return false;
      if (_fromFilter != null && r.from != _fromFilter) return false;
      if (_toFilter != null && r.to != _toFilter) return false;
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return r.service.toLowerCase().contains(q) ||
          r.carrier.label.toLowerCase().contains(q);
    }).toList();
  }
}

class _CountryFilterButton extends StatelessWidget {
  const _CountryFilterButton({
    required this.label,
    required this.value,
    required this.onTap,
  });
  final String label;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final active = value != null;
    return Material(
      color: active ? AppColors.primary.withValues(alpha: 0.08) : Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  value ?? '全部',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: active ? AppColors.ink900 : AppColors.ink600,
                    fontSize: 12.5,
                    fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
              ),
              const Icon(
                Icons.expand_more_rounded,
                size: 16,
                color: AppColors.ink400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriceCountryOption extends StatelessWidget {
  const _PriceCountryOption({
    required this.code,
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String? code;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: code == null
                    ? AppColors.ink100
                    : AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                code ?? '★',
                style: TextStyle(
                  color: code == null ? AppColors.ink500 : AppColors.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                  letterSpacing: 0.3,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: AppColors.ink900,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_rounded,
                color: AppColors.primary,
                size: 18,
              ),
          ],
        ),
      ),
    );
  }
}

class _CarrierFilterChip extends StatelessWidget {
  const _CarrierFilterChip({
    this.carrier,
    required this.active,
    required this.onTap,
  });
  final Carrier? carrier;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (carrier == null) {
      return _TicketFilterChip(label: '全部承运商', active: active, onTap: onTap);
    }
    return Material(
      color: active ? AppColors.primary : Colors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: active ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Row(
            children: [
              Container(
                height: 18,
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: BrandLogo(asset: carrier!.asset, height: 14),
              ),
              const SizedBox(width: 5),
              Text(
                carrier!.label,
                style: TextStyle(
                  color: active ? Colors.white : AppColors.ink700,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriceRule {
  const _PriceRule({
    required this.id,
    required this.carrier,
    required this.service,
    required this.delivery,
    required this.from,
    required this.to,
    required this.validFrom,
    required this.validTo,
    required this.brackets,
  });
  final String id;
  final Carrier carrier;
  final String service;
  final String delivery;
  final String from;
  final String to;
  final String validFrom;
  final String validTo;
  final List<_PriceBracket> brackets;
  bool get active => true;
}

class _PriceBracket {
  const _PriceBracket(this.range, this.price);
  final String range;
  final String price;
}

const _mockRules = <_PriceRule>[
  _PriceRule(
    id: '36550',
    carrier: Carrier.chronopost,
    service: 'Chrono 2Shop Direct SML',
    delivery: '24–48h',
    from: 'FR',
    to: 'FR',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 0.5 kg', '3.29 €'),
      _PriceBracket('0.5 – 0.75 kg', '3.42 €'),
      _PriceBracket('0.75 – 1 kg', '3.42 €'),
      _PriceBracket('1 – 2 kg', '3.82 €'),
      _PriceBracket('2 – 5 kg', '4.55 €'),
    ],
  ),
  _PriceRule(
    id: '36551',
    carrier: Carrier.chronopost,
    service: 'Chrono 2Shop Retour SML',
    delivery: '24–48h',
    from: 'FR',
    to: 'FR',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 0.5 kg', '3.29 €'),
      _PriceBracket('0.5 – 0.75 kg', '3.42 €'),
      _PriceBracket('1 – 2 kg', '3.82 €'),
    ],
  ),
  _PriceRule(
    id: '36552',
    carrier: Carrier.chronopost,
    service: 'Chronopost 2Shop Europe SML',
    delivery: '48–72h',
    from: 'FR',
    to: 'EU',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 0.5 kg', '5.80 €'),
      _PriceBracket('0.5 – 2 kg', '6.95 €'),
      _PriceBracket('2 – 5 kg', '9.40 €'),
    ],
  ),
  _PriceRule(
    id: '36601',
    carrier: Carrier.mondialRelay,
    service: 'Mondial Relay SML L',
    delivery: '48h',
    from: 'FR',
    to: 'FR',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 0.5 kg', '2.83 €'),
      _PriceBracket('0.5 – 2 kg', '3.40 €'),
      _PriceBracket('2 – 5 kg', '4.20 €'),
    ],
  ),
  _PriceRule(
    id: '36710',
    carrier: Carrier.gls,
    service: 'GLS FDS TRACK SML',
    delivery: '24–48h',
    from: 'FR',
    to: 'FR',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 1 kg', '6.03 €'),
      _PriceBracket('1 – 3 kg', '7.20 €'),
      _PriceBracket('3 – 10 kg', '10.80 €'),
    ],
  ),
  _PriceRule(
    id: '36810',
    carrier: Carrier.colissimo,
    service: 'Colissimo Point Relais SML',
    delivery: '24–48h',
    from: 'FR',
    to: 'FR',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 0.5 kg', '4.15 €'),
      _PriceBracket('0.5 – 2 kg', '4.98 €'),
      _PriceBracket('2 – 5 kg', '6.10 €'),
    ],
  ),
  _PriceRule(
    id: '36920',
    carrier: Carrier.dpd,
    service: 'DPD Classic FR → DE',
    delivery: '48–72h',
    from: 'FR',
    to: 'DE',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 1 kg', '6.40 €'),
      _PriceBracket('1 – 3 kg', '7.90 €'),
      _PriceBracket('3 – 10 kg', '11.20 €'),
    ],
  ),
  _PriceRule(
    id: '37001',
    carrier: Carrier.gls,
    service: 'GLS EuroBusiness FR → BE',
    delivery: '24–48h',
    from: 'FR',
    to: 'BE',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 2 kg', '7.80 €'),
      _PriceBracket('2 – 5 kg', '10.50 €'),
    ],
  ),
  _PriceRule(
    id: '37120',
    carrier: Carrier.colissimo,
    service: 'Colissimo International FR → IT',
    delivery: '48–96h',
    from: 'FR',
    to: 'IT',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 0.5 kg', '8.90 €'),
      _PriceBracket('0.5 – 2 kg', '11.20 €'),
      _PriceBracket('2 – 5 kg', '15.50 €'),
    ],
  ),
  _PriceRule(
    id: '37250',
    carrier: Carrier.ups,
    service: 'UPS Standard FR → ES',
    delivery: '24–72h',
    from: 'FR',
    to: 'ES',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 1 kg', '9.20 €'),
      _PriceBracket('1 – 5 kg', '13.40 €'),
      _PriceBracket('5 – 10 kg', '18.60 €'),
    ],
  ),
  _PriceRule(
    id: '37380',
    carrier: Carrier.fedex,
    service: 'FedEx Economy FR → GB',
    delivery: '72–96h',
    from: 'FR',
    to: 'GB',
    validFrom: '2026-05-25',
    validTo: '2026-12-31',
    brackets: [
      _PriceBracket('0 – 0.5 kg', '14.20 €'),
      _PriceBracket('0.5 – 2 kg', '19.80 €'),
      _PriceBracket('2 – 5 kg', '28.50 €'),
    ],
  ),
];

class _PriceRuleCard extends StatefulWidget {
  const _PriceRuleCard({required this.rule});
  final _PriceRule rule;

  @override
  State<_PriceRuleCard> createState() => _PriceRuleCardState();
}

class _PriceRuleCardState extends State<_PriceRuleCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final r = widget.rule;
    final visible = _expanded ? r.brackets : r.brackets.take(3).toList();
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => setState(() => _expanded = !_expanded),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 30,
                    padding: const EdgeInsets.all(2),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: AppColors.ink200),
                    ),
                    child: BrandLogo(asset: r.carrier.asset, height: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.service,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'ID ${r.id} · ${r.delivery}',
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: r.active
                          ? AppColors.success.withValues(alpha: 0.14)
                          : AppColors.ink200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: r.active
                                ? AppColors.success
                                : AppColors.ink400,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          r.active ? '在服务' : '停用',
                          style: TextStyle(
                            color: r.active
                                ? AppColors.success
                                : AppColors.ink500,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 4,
                children: [
                  _MiniInfo(
                    icon: Icons.public_rounded,
                    text: '${r.from} → ${r.to}',
                  ),
                  const _MiniInfo(icon: Icons.scale_rounded, text: '按包裹'),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    for (final b in visible)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                b.range,
                                style: const TextStyle(
                                  color: AppColors.ink600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Text(
                              b.price,
                              style: const TextStyle(
                                color: AppColors.ink900,
                                fontWeight: FontWeight.w800,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (r.brackets.length > 3) ...[
                const SizedBox(height: 6),
                Center(
                  child: Text(
                    _expanded ? '收起' : '展开更多 (${r.brackets.length - 3}) ↓',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniInfo extends StatelessWidget {
  const _MiniInfo({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: AppColors.ink500),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.ink600,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ---------------- Create Shipment Wizard ----------------

class CreateShipmentScreen extends StatefulWidget {
  const CreateShipmentScreen({super.key});

  @override
  State<CreateShipmentScreen> createState() => _CreateShipmentScreenState();
}

class _CreateShipmentScreenState extends State<CreateShipmentScreen> {
  int _step = 0;

  // Sender / Recipient
  late OrderAddress _sender =
      DefaultAddresses.sender?.toOrderAddress() ??
      OrderAddress(name: '未设置', country: 'FR');
  OrderAddress? _recipient;

  // Packages (start empty, user adds via form)
  final List<OrderPackage> _packages = [];
  final List<String> _packageRefs = [];
  int _pkgCounter = 0;

  // Carrier
  _Service? _service;

  // Customs
  final _customsDescCtrl = TextEditingController();
  final _customsValueCtrl = TextEditingController();
  final _customsHsCtrl = TextEditingController();
  String _customsOrigin = 'FR';
  bool _customsCompleted = false;

  // Final
  bool _agreed = false;

  bool get _isInternational =>
      _recipient != null && _recipient!.country != _sender.country;

  List<({String key, String label, IconData icon})> get _steps {
    return [
      (key: 'address', label: '地址', icon: Icons.contacts_rounded),
      (key: 'packages', label: '包裹', icon: Icons.inventory_2_rounded),
      (key: 'carrier', label: '服务商', icon: Icons.local_shipping_rounded),
      if (_isInternational)
        (key: 'customs', label: '海关', icon: Icons.public_rounded),
      (key: 'summary', label: '确认', icon: Icons.check_circle_rounded),
    ];
  }

  @override
  void dispose() {
    _customsDescCtrl.dispose();
    _customsValueCtrl.dispose();
    _customsHsCtrl.dispose();
    super.dispose();
  }

  bool get _canGoNext {
    final stepKey = _steps[_step].key;
    switch (stepKey) {
      case 'address':
        return _recipient != null;
      case 'packages':
        return _packages.isNotEmpty;
      case 'carrier':
        return _service != null;
      case 'customs':
        return _customsCompleted ||
            (_customsDescCtrl.text.trim().isNotEmpty &&
                _customsValueCtrl.text.trim().isNotEmpty);
      case 'summary':
        return _agreed;
    }
    return false;
  }

  void _goNext() {
    if (_step < _steps.length - 1) {
      setState(() => _step++);
    }
  }

  void _goPrev() {
    if (_step > 0) setState(() => _step--);
  }

  double get _basePriceTotal {
    if (_service == null) return 0;
    final totalWeight = _packages.fold<double>(0, (s, p) => s + p.weight);
    final base =
        _service!.basePrice +
        (totalWeight > 0.5 ? (totalWeight - 0.5) * 0.85 : 0);
    final intl = _isInternational ? 4.5 : 0;
    return (base + intl) * _packages.length;
  }

  double get _fuelTax => _basePriceTotal * 0.06;
  double get _customsFee => _isInternational ? 5.0 : 0;
  double get _htTotal => _basePriceTotal + _fuelTax + _customsFee;
  double get _tva => _htTotal * 0.2;
  double get _ttcTotal => _htTotal + _tva;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '新建寄件',
      subtitle:
          '第 ${_step + 1} 步 / 共 ${_steps.length} 步 · ${_steps[_step].label}',
      leadingBack: true,
      brandTint: const Color(0xFFE7EEFF),
      child: Column(
        children: [
          _WizardProgress(steps: _steps, current: _step),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              transitionBuilder: (child, animation) {
                final offsetAnimation = Tween<Offset>(
                  begin: const Offset(0.05, 0),
                  end: Offset.zero,
                ).animate(animation);
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: offsetAnimation,
                    child: child,
                  ),
                );
              },
              child: KeyedSubtree(key: ValueKey(_step), child: _buildStep()),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildStep() {
    final key = _steps[_step].key;
    switch (key) {
      case 'address':
        return _AddressStep(
          sender: _sender,
          recipient: _recipient,
          onPickSender: _pickSender,
          onPickRecipient: _pickRecipient,
          onCreateRecipient: _createRecipient,
        );
      case 'packages':
        return _PackagesStep(
          packages: _packages,
          onAdd: _addPackage,
          onRemove: _removePackage,
          onDuplicate: _duplicatePackage,
        );
      case 'carrier':
        return _CarrierStep(
          packages: _packages,
          international: _isInternational,
          selected: _service,
          onSelect: (s) => setState(() => _service = s),
        );
      case 'customs':
        return _CustomsStep(
          descCtrl: _customsDescCtrl,
          valueCtrl: _customsValueCtrl,
          hsCtrl: _customsHsCtrl,
          origin: _customsOrigin,
          onOriginChange: (v) => setState(() => _customsOrigin = v),
          onScanInvoice: () {
            showToast(context, '正在识别发票…');
            Future.delayed(const Duration(milliseconds: 800), () {
              if (!mounted) return;
              setState(() {
                _customsDescCtrl.text = '服装 5 件 · 棉质';
                _customsValueCtrl.text = '125.00';
                _customsHsCtrl.text = '6109.10';
                _customsCompleted = true;
              });
              showToast(context, '已从发票自动填入');
            });
          },
        );
      case 'summary':
        return _SummaryStep(
          sender: _sender,
          recipient: _recipient!,
          packages: _packages,
          service: _service!,
          isInternational: _isInternational,
          basePriceTotal: _basePriceTotal,
          fuelTax: _fuelTax,
          customsFee: _customsFee,
          ht: _htTotal,
          tva: _tva,
          ttc: _ttcTotal,
          agreed: _agreed,
          onAgree: (v) => setState(() => _agreed = v),
        );
    }
    return const SizedBox.shrink();
  }

  Widget _buildBottomBar() {
    final isLast = _step == _steps.length - 1;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.ink100)),
        ),
        child: Row(
          children: [
            if (_step > 0) ...[
              Expanded(
                child: OutlinedButton(
                  onPressed: _goPrev,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                  ),
                  child: const Text('上一步'),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              flex: 2,
              child: isLast
                  ? FilledButton.icon(
                      onPressed: _canGoNext ? _confirm : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        disabledBackgroundColor: AppColors.primary.withValues(
                          alpha: 0.35,
                        ),
                        disabledForegroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.local_printshop_rounded, size: 17),
                      label: const Text('确认并生成面单'),
                    )
                  : FilledButton(
                      onPressed: _canGoNext ? _goNext : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        disabledBackgroundColor: AppColors.primary.withValues(
                          alpha: 0.35,
                        ),
                        disabledForegroundColor: Colors.white,
                      ),
                      child: const Text('下一步'),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickSender() async {
    final picked = await showModalBottomSheet<AddressEntry>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: const _AddressBookPickerSheet(),
      ),
    );
    if (!mounted || picked == null) return;
    setState(() => _sender = picked.toOrderAddress());
  }

  Future<void> _pickRecipient() async {
    final picked = await showModalBottomSheet<AddressEntry>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: const _AddressBookPickerSheet(),
      ),
    );
    if (!mounted || picked == null) return;
    setState(() => _recipient = picked.toOrderAddress());
  }

  Future<void> _createRecipient() async {
    final created = await showModalBottomSheet<OrderAddress>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: const _CreateRecipientForm(),
      ),
    );
    if (!mounted || created == null) return;
    setState(() => _recipient = created);
    // 同时加入地址簿
    kAddressBook.add(
      AddressEntry(
        name: created.name,
        phone: created.phone,
        email: created.email,
        address: created.oneLine,
        line1: created.line1,
        city: created.city,
        zip: created.zip,
        country: created.country,
        tag: '客户',
        type: AddressType.receiver,
        favorite: false,
      ),
    );
    showToast(context, '已新建收件人并加入地址簿');
  }

  void _addPackage(_DraftPkg d) {
    setState(() {
      _pkgCounter++;
      _packages.add(
        OrderPackage(
          id: 'p$_pkgCounter',
          weight: d.weight,
          length: d.length,
          width: d.width,
          height: d.height,
        ),
      );
      _packageRefs.add(d.ref);
    });
  }

  void _removePackage(int index) {
    setState(() {
      _packages.removeAt(index);
      _packageRefs.removeAt(index);
    });
  }

  void _duplicatePackage(int index) {
    setState(() {
      _pkgCounter++;
      final src = _packages[index];
      _packages.add(
        OrderPackage(
          id: 'p$_pkgCounter',
          weight: src.weight,
          length: src.length,
          width: src.width,
          height: src.height,
        ),
      );
      _packageRefs.add(_packageRefs[index]);
    });
  }

  void _confirm() {
    showDialog<void>(
      context: context,
      builder: (dCtx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 30,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                '面单已生成',
                style: TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${_packages.length} 张面单已发送到打印机\nTTC ${_ttcTotal.toStringAsFixed(2)} €',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.ink500,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(dCtx);
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                      ),
                      child: const Text('查看寄件'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.pop(dCtx);
                        Navigator.pop(context);
                      },
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(46),
                      ),
                      child: const Text('完成'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WizardProgress extends StatelessWidget {
  const _WizardProgress({required this.steps, required this.current});
  final List<({String key, String label, IconData icon})> steps;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: Row(
        children: [
          for (var i = 0; i < steps.length; i++) ...[
            _StepDot(
              icon: steps[i].icon,
              label: steps[i].label,
              done: i < current,
              active: i == current,
            ),
            if (i != steps.length - 1)
              Expanded(
                child: Container(
                  height: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: i < current ? AppColors.primary : AppColors.ink200,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({
    required this.icon,
    required this.label,
    required this.done,
    required this.active,
  });
  final IconData icon;
  final String label;
  final bool done;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active || done ? AppColors.primary : AppColors.ink300;
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: active ? 32 : 28,
          height: active ? 32 : 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active
                ? AppColors.primary
                : done
                ? AppColors.primary.withValues(alpha: 0.14)
                : AppColors.ink100,
            shape: BoxShape.circle,
            border: Border.all(color: color, width: active ? 0 : 1.3),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.32),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: done
              ? const Icon(
                  Icons.check_rounded,
                  color: AppColors.primary,
                  size: 14,
                )
              : Icon(icon, color: active ? Colors.white : color, size: 14),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: active || done ? AppColors.primary : AppColors.ink400,
            fontSize: 10.5,
            fontWeight: active ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _AddressStep extends StatelessWidget {
  const _AddressStep({
    required this.sender,
    required this.recipient,
    required this.onPickSender,
    required this.onPickRecipient,
    required this.onCreateRecipient,
  });
  final OrderAddress sender;
  final OrderAddress? recipient;
  final VoidCallback onPickSender;
  final VoidCallback onPickRecipient;
  final VoidCallback onCreateRecipient;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        _AddressSlotCard(
          label: '寄件地址',
          icon: Icons.outbox_rounded,
          tone: AppColors.primary,
          address: sender,
          onTap: onPickSender,
          showDefaultPill: true,
        ),
        const SizedBox(height: 12),
        if (recipient == null)
          _EmptyAddressCard(
            label: '收件地址',
            icon: Icons.location_on_outlined,
            tone: const Color(0xFFEC4899),
            onPick: onPickRecipient,
            onCreate: onCreateRecipient,
          )
        else
          _AddressSlotCard(
            label: '收件地址',
            icon: Icons.location_on_outlined,
            tone: const Color(0xFFEC4899),
            address: recipient!,
            onTap: onPickRecipient,
            secondaryAction: ('新建', onCreateRecipient),
          ),
        if (recipient != null && recipient!.country != sender.country) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.public_rounded,
                  color: Color(0xFFB45309),
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '国际寄件 ${sender.country} → ${recipient!.country}，需海关申报',
                    style: const TextStyle(
                      color: Color(0xFFB45309),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _AddressSlotCard extends StatelessWidget {
  const _AddressSlotCard({
    required this.label,
    required this.icon,
    required this.tone,
    required this.address,
    required this.onTap,
    this.showDefaultPill = false,
    this.secondaryAction,
  });
  final String label;
  final IconData icon;
  final Color tone;
  final OrderAddress address;
  final VoidCallback onTap;
  final bool showDefaultPill;
  final (String, VoidCallback)? secondaryAction;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: tone.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: tone, size: 17),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    label,
                    style: TextStyle(
                      color: tone,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                    ),
                  ),
                  if (showDefaultPill) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: tone.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Text(
                        '默认',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (secondaryAction != null) ...[
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: secondaryAction!.$2,
                      child: Text(secondaryAction!.$1),
                    ),
                    const SizedBox(width: 4),
                  ],
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: onTap,
                    child: const Text('更换'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                address.name,
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
              if (address.oneLine.isNotEmpty) ...[
                const SizedBox(height: 3),
                Text(
                  address.oneLine,
                  style: const TextStyle(
                    color: AppColors.ink700,
                    fontSize: 12.5,
                    height: 1.5,
                  ),
                ),
              ],
              if (address.phone.isNotEmpty) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.phone_outlined,
                      size: 11,
                      color: AppColors.ink500,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      address.phone,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyAddressCard extends StatelessWidget {
  const _EmptyAddressCard({
    required this.label,
    required this.icon,
    required this.tone,
    required this.onPick,
    required this.onCreate,
  });
  final String label;
  final IconData icon;
  final Color tone;
  final VoidCallback onPick;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tone.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tone.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: tone, size: 22),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              color: tone,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '从地址簿选择，或新建（支持相机识别）',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.ink500, fontSize: 11.5),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onPick,
                  style: FilledButton.styleFrom(
                    backgroundColor: tone,
                    minimumSize: const Size.fromHeight(40),
                  ),
                  icon: const Icon(Icons.contacts_rounded, size: 15),
                  label: const Text('从地址簿选', style: TextStyle(fontSize: 12.5)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onCreate,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(40),
                    backgroundColor: Colors.white,
                    foregroundColor: tone,
                    side: BorderSide(color: tone.withValues(alpha: 0.4)),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 15),
                  label: const Text('新建', style: TextStyle(fontSize: 12.5)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CreateRecipientForm extends StatefulWidget {
  const _CreateRecipientForm();

  @override
  State<_CreateRecipientForm> createState() => _CreateRecipientFormState();
}

class _CreateRecipientFormState extends State<_CreateRecipientForm> {
  // 类型
  bool _isParticulier = true; // true=个人, false=企业

  // 公司信息
  final _raisonCtrl = TextEditingController();
  final _enseigneCtrl = TextEditingController();
  final _tvaCtrl = TextEditingController();
  final _eoriCtrl = TextEditingController();
  final _siretCtrl = TextEditingController();

  // 收件人
  final _lastNameCtrl = TextEditingController();
  final _firstNameCtrl = TextEditingController();

  // 地址
  final _countryCtrl = TextEditingController(text: 'FR - France');
  final _streetCtrl = TextEditingController();
  final _complementCtrl = TextEditingController();
  final _zipCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _instructionCtrl = TextEditingController();

  // 联系
  final _phoneFixCtrl = TextEditingController();
  final _phoneMobileCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _commentCtrl = TextEditingController();
  bool _showComment = false;

  @override
  void initState() {
    super.initState();
    for (final c in _allCtrls) {
      c.addListener(() => setState(() {}));
    }
  }

  List<TextEditingController> get _allCtrls => [
    _raisonCtrl,
    _enseigneCtrl,
    _tvaCtrl,
    _eoriCtrl,
    _siretCtrl,
    _lastNameCtrl,
    _firstNameCtrl,
    _countryCtrl,
    _streetCtrl,
    _complementCtrl,
    _zipCtrl,
    _cityCtrl,
    _instructionCtrl,
    _phoneFixCtrl,
    _phoneMobileCtrl,
    _emailCtrl,
    _commentCtrl,
  ];

  @override
  void dispose() {
    for (final c in _allCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _valid =>
      _lastNameCtrl.text.trim().isNotEmpty &&
      _streetCtrl.text.trim().isNotEmpty &&
      _zipCtrl.text.trim().isNotEmpty &&
      _cityCtrl.text.trim().isNotEmpty;

  void _ocrScan() {
    showToast(context, '正在识别地址…');
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _lastNameCtrl.text = 'SMITH';
        _firstNameCtrl.text = 'John';
        _phoneMobileCtrl.text = '+33 6 12 34 56 78';
        _emailCtrl.text = 'john.smith@email.com';
        _streetCtrl.text = '1 Rue Example';
        _zipCtrl.text = '75001';
        _cityCtrl.text = 'Paris';
        _countryCtrl.text = 'FR - France';
      });
      showToast(context, '已从相机自动填入，请核对');
    });
  }

  void _save() {
    final fullName = _firstNameCtrl.text.trim().isEmpty
        ? _lastNameCtrl.text.trim()
        : '${_firstNameCtrl.text.trim()} ${_lastNameCtrl.text.trim()}';
    final phone = _phoneMobileCtrl.text.trim().isNotEmpty
        ? _phoneMobileCtrl.text.trim()
        : _phoneFixCtrl.text.trim();
    Navigator.pop(
      context,
      OrderAddress(
        name: fullName,
        company: _isParticulier
            ? ''
            : (_enseigneCtrl.text.trim().isNotEmpty
                  ? _enseigneCtrl.text.trim()
                  : _raisonCtrl.text.trim()),
        phone: phone,
        email: _emailCtrl.text.trim(),
        line1: _streetCtrl.text.trim(),
        line2: _complementCtrl.text.trim(),
        zip: _zipCtrl.text.trim(),
        city: _cityCtrl.text.trim(),
        country: _countryCtrl.text.trim().split(' ').first,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.9,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.person_add_alt_1_rounded,
                  color: Color(0xFFEC4899),
                  size: 22,
                ),
                SizedBox(width: 8),
                Text(
                  '新建地址',
                  style: TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // OCR scan button
            Material(
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: _ocrScan,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEC4899), Color(0xFFDB2777)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFEC4899).withValues(alpha: 0.3),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.camera_enhance_rounded,
                          color: Colors.white,
                          size: 17,
                        ),
                      ),
                      const SizedBox(width: 11),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '相机识别地址',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 13.5,
                              ),
                            ),
                            SizedBox(height: 1),
                            Text(
                              'OCR 自动填写所有字段',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 17,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Particulier / Business toggle
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.ink100,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _TypePill(
                      label: '个人',
                      icon: Icons.person_outline_rounded,
                      active: _isParticulier,
                      onTap: () => setState(() => _isParticulier = true),
                    ),
                  ),
                  Expanded(
                    child: _TypePill(
                      label: '企业',
                      icon: Icons.business_outlined,
                      active: !_isParticulier,
                      onTap: () => setState(() => _isParticulier = false),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ---------- Adresse 提示 ----------
                    if (!_isParticulier)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(
                              0xFFF59E0B,
                            ).withValues(alpha: 0.3),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline_rounded,
                              color: Color(0xFFB45309),
                              size: 15,
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '填写「店招名」可以改善配送条件',
                                style: TextStyle(
                                  color: Color(0xFFB45309),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    // ---------- 公司字段 ----------
                    if (!_isParticulier) ...[
                      _SectionLabel(text: '公司信息'),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: _TextRow(
                              label: '公司全称',
                              controller: _raisonCtrl,
                              icon: Icons.business_outlined,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _TextRow(
                              label: '店招名',
                              controller: _enseigneCtrl,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _TextRow(
                              label: '增值税号 (TVA)',
                              controller: _tvaCtrl,
                              hint: 'FR12345678901',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _TextRow(
                              label: 'EORI',
                              controller: _eoriCtrl,
                              hint: 'FR12345...',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _TextRow(
                        label: 'SIRET（法国企业）',
                        controller: _siretCtrl,
                        hint: '12345678901234',
                        keyboard: TextInputType.number,
                      ),
                      const SizedBox(height: 16),
                    ],
                    // ---------- 收件人 ----------
                    _SectionLabel(text: '收件人'),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _TextRow(
                            label: '姓',
                            required: true,
                            controller: _lastNameCtrl,
                            icon: Icons.badge_outlined,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _TextRow(
                            label: '名',
                            controller: _firstNameCtrl,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // ---------- 地址 ----------
                    _SectionLabel(text: '地址'),
                    const SizedBox(height: 10),
                    _TextRow(
                      label: '国家 / 地区',
                      required: true,
                      controller: _countryCtrl,
                      icon: Icons.public_rounded,
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '街道号码与名称',
                      required: true,
                      controller: _streetCtrl,
                      icon: Icons.home_outlined,
                      hint: '1 Rue Example',
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '补充信息（楼号 / 单元 / 备注）',
                      controller: _complementCtrl,
                      hint: '楼 A · 3 层 · 305 室',
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _TextRow(
                            label: '邮政编码',
                            required: true,
                            controller: _zipCtrl,
                            keyboard: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 3,
                          child: _TextRow(
                            label: '城市',
                            required: true,
                            controller: _cityCtrl,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '配送备注（可选）',
                      controller: _instructionCtrl,
                      hint: '例如：留门卫 / 周末送达',
                      icon: Icons.edit_note_rounded,
                    ),
                    const SizedBox(height: 16),
                    // ---------- 联系 ----------
                    _SectionLabel(text: '联系方式'),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _TextRow(
                            label: '固定电话',
                            controller: _phoneFixCtrl,
                            icon: Icons.phone_outlined,
                            keyboard: TextInputType.phone,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _TextRow(
                            label: '手机',
                            controller: _phoneMobileCtrl,
                            icon: Icons.smartphone_rounded,
                            keyboard: TextInputType.phone,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '邮箱',
                      controller: _emailCtrl,
                      icon: Icons.email_outlined,
                      keyboard: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 12),
                    if (!_showComment)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => setState(() => _showComment = true),
                          icon: const Icon(Icons.add_rounded, size: 15),
                          label: const Text('添加备注'),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      )
                    else
                      _TextRow(
                        label: '备注',
                        controller: _commentCtrl,
                        hint: '客户特殊要求…',
                        icon: Icons.chat_bubble_outline_rounded,
                      ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      foregroundColor: AppColors.danger,
                      side: BorderSide(
                        color: AppColors.danger.withValues(alpha: 0.4),
                      ),
                    ),
                    child: const Text('取消'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton(
                    onPressed: _valid ? _save : null,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                      backgroundColor: const Color(0xFFEC4899),
                      disabledBackgroundColor: const Color(
                        0xFFEC4899,
                      ).withValues(alpha: 0.35),
                      disabledForegroundColor: Colors.white,
                    ),
                    child: const Text('保存地址'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TypePill extends StatelessWidget {
  const _TypePill({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: active ? AppShadows.soft : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 15,
              color: active ? const Color(0xFFEC4899) : AppColors.ink500,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                color: active ? AppColors.ink900 : AppColors.ink500,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 12,
          decoration: BoxDecoration(
            color: const Color(0xFFEC4899),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: AppColors.ink900,
            fontWeight: FontWeight.w800,
            fontSize: 13.5,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }
}

class _PackagesStep extends StatefulWidget {
  const _PackagesStep({
    required this.packages,
    required this.onAdd,
    required this.onRemove,
    required this.onDuplicate,
  });
  final List<OrderPackage> packages;
  final ValueChanged<_DraftPkg> onAdd;
  final ValueChanged<int> onRemove;
  final ValueChanged<int> onDuplicate;

  @override
  State<_PackagesStep> createState() => _PackagesStepState();
}

class _DraftPkg {
  _DraftPkg({
    required this.ref,
    required this.length,
    required this.width,
    required this.height,
    required this.weight,
  });
  final String ref;
  final double length;
  final double width;
  final double height;
  final double weight;
}

class _PackagesStepState extends State<_PackagesStep> {
  final _refCtrl = TextEditingController();
  final _lenCtrl = TextEditingController();
  final _widCtrl = TextEditingController();
  final _hgtCtrl = TextEditingController();
  final _wgtCtrl = TextEditingController();
  PackageSize? _selectedSize;

  @override
  void initState() {
    super.initState();
    for (final c in [_refCtrl, _lenCtrl, _widCtrl, _hgtCtrl, _wgtCtrl]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [_refCtrl, _lenCtrl, _widCtrl, _hgtCtrl, _wgtCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _canAdd => (double.tryParse(_wgtCtrl.text.trim()) ?? 0) > 0;

  void _applySize(PackageSize? s) {
    if (s == null) return;
    setState(() {
      _selectedSize = s;
      _lenCtrl.text = OrderPackage._fmtDim(s.length);
      _widCtrl.text = OrderPackage._fmtDim(s.width);
      _hgtCtrl.text = OrderPackage._fmtDim(s.height);
      if (s.weight != null && (_wgtCtrl.text.trim().isEmpty)) {
        _wgtCtrl.text = s.weight!.toString();
      }
    });
  }

  void _add() {
    final w = double.tryParse(_wgtCtrl.text.trim()) ?? 0;
    if (w <= 0) return;
    widget.onAdd(
      _DraftPkg(
        ref: _refCtrl.text.trim(),
        length: double.tryParse(_lenCtrl.text.trim()) ?? 0,
        width: double.tryParse(_widCtrl.text.trim()) ?? 0,
        height: double.tryParse(_hgtCtrl.text.trim()) ?? 0,
        weight: w,
      ),
    );
    _clear();
  }

  void _clear() {
    setState(() {
      _refCtrl.clear();
      _lenCtrl.clear();
      _widCtrl.clear();
      _hgtCtrl.clear();
      _wgtCtrl.clear();
      _selectedSize = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalWeight = widget.packages.fold<double>(0, (s, p) => s + p.weight);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // Summary
        if (widget.packages.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.12),
                  AppColors.primary.withValues(alpha: 0.04),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.25),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.inventory_2_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
                const SizedBox(width: 8),
                const Text(
                  '已添加',
                  style: TextStyle(
                    color: AppColors.ink600,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '${widget.packages.length} 件',
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.scale_rounded,
                  color: AppColors.primary,
                  size: 16,
                ),
                const SizedBox(width: 4),
                Text(
                  '${totalWeight.toStringAsFixed(1)} kg',
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3C7),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFF59E0B).withValues(alpha: 0.3),
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: Color(0xFFB45309),
                  size: 16,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '请填写包裹信息并点击「添加」至少加入 1 件',
                    style: TextStyle(
                      color: Color(0xFFB45309),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        // Add form
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.add_rounded,
                      color: AppColors.primary,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '添加包裹 #${widget.packages.length + 1}',
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(),
                  if (_refCtrl.text.isNotEmpty ||
                      _lenCtrl.text.isNotEmpty ||
                      _widCtrl.text.isNotEmpty ||
                      _hgtCtrl.text.isNotEmpty ||
                      _wgtCtrl.text.isNotEmpty)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        foregroundColor: AppColors.danger,
                      ),
                      onPressed: _clear,
                      icon: const Icon(Icons.refresh_rounded, size: 14),
                      label: const Text('清除', style: TextStyle(fontSize: 12)),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              _TextRow(
                label: '参考号（可选）',
                controller: _refCtrl,
                hint: 'PO-2026-001',
                icon: Icons.tag_rounded,
              ),
              const SizedBox(height: 12),
              // Use size dropdown
              _SavedSizeDropdown(
                selected: _selectedSize,
                onChanged: _applySize,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _NumberInput(
                      label: '长',
                      controller: _lenCtrl,
                      suffix: 'cm',
                      required: false,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _NumberInput(
                      label: '宽',
                      controller: _widCtrl,
                      suffix: 'cm',
                      required: false,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _NumberInput(
                      label: '高',
                      controller: _hgtCtrl,
                      suffix: 'cm',
                      required: false,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: _NumberInput(
                      label: '重量',
                      controller: _wgtCtrl,
                      suffix: 'kg',
                    ),
                  ),
                  const SizedBox(width: 10),
                  FilledButton.icon(
                    onPressed: _canAdd ? _add : null,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      disabledBackgroundColor: AppColors.primary.withValues(
                        alpha: 0.35,
                      ),
                      disabledForegroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.add_rounded, size: 17),
                    label: const Text('添加'),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (widget.packages.isNotEmpty) ...[
          const SizedBox(height: 16),
          const _WorkbenchSectionHeader(title: '包裹清单'),
          const SizedBox(height: 10),
          for (var i = 0; i < widget.packages.length; i++) ...[
            _AddedPackageCard(
              index: i + 1,
              package: widget.packages[i],
              onDuplicate: () => widget.onDuplicate(i),
              onDelete: () => widget.onRemove(i),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ],
    );
  }
}

class _SavedSizeDropdown extends StatelessWidget {
  const _SavedSizeDropdown({required this.selected, required this.onChanged});
  final PackageSize? selected;
  final ValueChanged<PackageSize?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.ink100,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          final picked = await showModalBottomSheet<PackageSize>(
            context: context,
            backgroundColor: Colors.white,
            showDragHandle: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            builder: (sheetCtx) => SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      '选择我的尺寸',
                      style: TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    for (final s in kSavedPackageSizes)
                      InkWell(
                        onTap: () => Navigator.pop(sheetCtx, s),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFF97316,
                                  ).withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.inventory_2_rounded,
                                  color: Color(0xFFF97316),
                                  size: 17,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.name,
                                      style: const TextStyle(
                                        color: AppColors.ink900,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${s.dimensions} · ${s.volumeLabel}',
                                      style: const TextStyle(
                                        color: AppColors.ink500,
                                        fontSize: 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (selected?.id == s.id)
                                const Icon(
                                  Icons.check_rounded,
                                  color: AppColors.primary,
                                  size: 18,
                                ),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
            ),
          );
          if (picked != null) onChanged(picked);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: const Color(0xFFF97316).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  '用尺寸',
                  style: TextStyle(
                    color: Color(0xFFF97316),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  selected == null
                      ? '从我的尺寸里选择'
                      : '${selected!.name} · ${selected!.dimensions}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected == null
                        ? AppColors.ink500
                        : AppColors.ink900,
                    fontSize: 12.5,
                    fontWeight: selected == null
                        ? FontWeight.w500
                        : FontWeight.w700,
                  ),
                ),
              ),
              const Icon(
                Icons.expand_more_rounded,
                size: 18,
                color: AppColors.ink400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddedPackageCard extends StatelessWidget {
  const _AddedPackageCard({
    required this.index,
    required this.package,
    required this.onDuplicate,
    required this.onDelete,
  });
  final int index;
  final OrderPackage package;
  final VoidCallback onDuplicate;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: '复制',
                onPressed: onDuplicate,
                icon: const Icon(Icons.copy_rounded, size: 16),
                color: AppColors.primary,
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: '删除',
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline_rounded, size: 17),
                color: AppColors.danger,
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '#$index',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text('📦', style: TextStyle(fontSize: 38)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          package.weight == package.weight.toInt()
                              ? package.weight.toInt().toString()
                              : package.weight.toString(),
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w900,
                            fontSize: 24,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Text(
                          'kg',
                          style: TextStyle(
                            color: AppColors.ink500,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.ink100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _AddedPkgKV(
                        label: '长',
                        value: package.length > 0
                            ? OrderPackage._fmtDim(package.length)
                            : '—',
                        unit: 'cm',
                      ),
                    ),
                    Expanded(
                      child: _AddedPkgKV(
                        label: '宽',
                        value: package.width > 0
                            ? OrderPackage._fmtDim(package.width)
                            : '—',
                        unit: 'cm',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _AddedPkgKV(
                        label: '高',
                        value: package.height > 0
                            ? OrderPackage._fmtDim(package.height)
                            : '—',
                        unit: 'cm',
                      ),
                    ),
                    Expanded(
                      child: _AddedPkgKV(
                        label: '体积',
                        value:
                            package.length > 0 &&
                                package.width > 0 &&
                                package.height > 0
                            ? ((package.length *
                                          package.width *
                                          package.height) /
                                      1000)
                                  .toStringAsFixed(2)
                            : '—',
                        unit: 'L',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddedPkgKV extends StatelessWidget {
  const _AddedPkgKV({
    required this.label,
    required this.value,
    required this.unit,
  });
  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: AppColors.ink500,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 3),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppColors.ink900,
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 2),
            Text(
              unit,
              style: const TextStyle(
                color: AppColors.ink500,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CarrierStep extends StatelessWidget {
  const _CarrierStep({
    required this.packages,
    required this.international,
    required this.selected,
    required this.onSelect,
  });
  final List<OrderPackage> packages;
  final bool international;
  final _Service? selected;
  final ValueChanged<_Service> onSelect;

  List<_QuoteResult> get _results {
    final w = packages.fold<double>(0, (s, p) => s + p.weight);
    final list = _allServices.map((s) {
      var base = s.basePrice;
      base += (w > 0.5 ? (w - 0.5) * 0.85 : 0);
      if (international) base += 4.5;
      final fuelTax = base * 0.06;
      final ht = base * packages.length;
      final ttc = (base + fuelTax) * packages.length * 1.2;
      return _QuoteResult(service: s, ht: ht, ttc: ttc, fuelTax: fuelTax);
    }).toList()..sort((a, b) => a.ttc.compareTo(b.ttc));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.15),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                color: AppColors.primary,
                size: 16,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${packages.length} 件包裹 · 总重 ${packages.fold<double>(0, (s, p) => s + p.weight).toStringAsFixed(1)} kg${international ? ' · 国际寄件' : ''}',
                  style: const TextStyle(
                    color: AppColors.ink700,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < results.length; i++) ...[
          _CarrierPickRow(
            result: results[i],
            cheapest: i == 0,
            selected: selected?.name == results[i].service.name,
            onTap: () => onSelect(results[i].service),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _CarrierPickRow extends StatelessWidget {
  const _CarrierPickRow({
    required this.result,
    required this.cheapest,
    required this.selected,
    required this.onTap,
  });
  final _QuoteResult result;
  final bool cheapest;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = result.service;
    return Material(
      color: selected
          ? AppColors.primary.withValues(alpha: 0.05)
          : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : cheapest
                  ? AppColors.success.withValues(alpha: 0.35)
                  : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
            boxShadow: AppShadows.soft,
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 30,
                padding: const EdgeInsets.all(3),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.ink200),
                ),
                child: BrandLogo(asset: s.carrier.asset, height: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            s.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        if (cheapest) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              '最便宜',
                              style: TextStyle(
                                color: AppColors.success,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 11,
                          color: AppColors.ink500,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          s.delivery,
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${result.ttc.toStringAsFixed(2)} €',
                style: TextStyle(
                  color: selected
                      ? AppColors.primary
                      : cheapest
                      ? AppColors.success
                      : AppColors.ink900,
                  fontWeight: FontWeight.w900,
                  fontSize: 14.5,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(width: 6),
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : Colors.transparent,
                  shape: BoxShape.circle,
                  border: selected
                      ? null
                      : Border.all(color: AppColors.ink300, width: 1.5),
                ),
                child: selected
                    ? const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 13,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomsStep extends StatelessWidget {
  const _CustomsStep({
    required this.descCtrl,
    required this.valueCtrl,
    required this.hsCtrl,
    required this.origin,
    required this.onOriginChange,
    required this.onScanInvoice,
  });
  final TextEditingController descCtrl;
  final TextEditingController valueCtrl;
  final TextEditingController hsCtrl;
  final String origin;
  final ValueChanged<String> onOriginChange;
  final VoidCallback onScanInvoice;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // Scan invoice CTA
        Material(
          color: const Color(0xFFEC4899),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onScanInvoice,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFEC4899), Color(0xFFDB2777)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFEC4899).withValues(alpha: 0.32),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.document_scanner_rounded,
                      color: Colors.white,
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '扫描发票自动填写',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'OCR 自动识别商品描述、价值和 HS 编码',
                          style: TextStyle(color: Colors.white, fontSize: 11.5),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(child: Container(height: 1, color: AppColors.ink200)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                '或手动填写',
                style: TextStyle(
                  color: AppColors.ink500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(child: Container(height: 1, color: AppColors.ink200)),
          ],
        ),
        const SizedBox(height: 14),
        _SectionCard(
          title: '商品申报',
          icon: Icons.inventory_2_outlined,
          children: [
            _TextRow(
              label: '商品描述',
              required: true,
              controller: descCtrl,
              hint: '如：服装 5 件 · 棉质',
              icon: Icons.description_outlined,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _TextRow(
                    label: '申报价值 (€)',
                    required: true,
                    controller: valueCtrl,
                    hint: '125.00',
                    icon: Icons.euro_rounded,
                    keyboard: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _TextRow(
                    label: 'HS 编码',
                    controller: hsCtrl,
                    hint: '6109.10',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.ink100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.flag_outlined,
                    size: 14,
                    color: AppColors.ink500,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    '原产地',
                    style: TextStyle(color: AppColors.ink500, fontSize: 12),
                  ),
                  const Spacer(),
                  DropdownButton<String>(
                    value: origin,
                    onChanged: (v) {
                      if (v != null) onOriginChange(v);
                    },
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: 'FR', child: Text('🇫🇷 FR')),
                      DropdownMenuItem(value: 'CN', child: Text('🇨🇳 CN')),
                      DropdownMenuItem(value: 'IT', child: Text('🇮🇹 IT')),
                      DropdownMenuItem(value: 'DE', child: Text('🇩🇪 DE')),
                      DropdownMenuItem(value: 'US', child: Text('🇺🇸 US')),
                    ],
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryStep extends StatelessWidget {
  const _SummaryStep({
    required this.sender,
    required this.recipient,
    required this.packages,
    required this.service,
    required this.isInternational,
    required this.basePriceTotal,
    required this.fuelTax,
    required this.customsFee,
    required this.ht,
    required this.tva,
    required this.ttc,
    required this.agreed,
    required this.onAgree,
  });

  final OrderAddress sender;
  final OrderAddress recipient;
  final List<OrderPackage> packages;
  final _Service service;
  final bool isInternational;
  final double basePriceTotal;
  final double fuelTax;
  final double customsFee;
  final double ht;
  final double tva;
  final double ttc;
  final bool agreed;
  final ValueChanged<bool> onAgree;

  @override
  Widget build(BuildContext context) {
    final totalWeight = packages.fold<double>(0, (s, p) => s + p.weight);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // Address summary
        _SectionCard(
          title: '收发件地址',
          icon: Icons.contacts_rounded,
          children: [
            _AddressBlock(
              label: '寄件',
              icon: Icons.outbox_rounded,
              tone: AppColors.primary,
              content: sender.formatted,
            ),
            const SizedBox(height: 10),
            _AddressBlock(
              label: '收件',
              icon: Icons.location_on_outlined,
              tone: const Color(0xFFEC4899),
              content: recipient.formatted,
            ),
          ],
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title:
              '包裹 · ${packages.length} 件 · 共 ${totalWeight.toStringAsFixed(1)} kg',
          icon: Icons.inventory_2_outlined,
          children: [
            for (var i = 0; i < packages.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w900,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${packages[i].weightLabel}${packages[i].dimensionsLabel != null ? ' · ${packages[i].dimensionsLabel}' : ''}',
                        style: const TextStyle(
                          color: AppColors.ink700,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: '服务商',
          icon: Icons.local_shipping_rounded,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.ink100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 30,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: AppColors.ink200),
                    ),
                    child: BrandLogo(asset: service.carrier.asset, height: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.name,
                          style: const TextStyle(
                            color: AppColors.ink900,
                            fontWeight: FontWeight.w800,
                            fontSize: 13.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${service.delivery} · ${sender.country} → ${recipient.country}',
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Pricing breakdown
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.06),
                AppColors.primary.withValues(alpha: 0.02),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.receipt_long_rounded,
                    color: AppColors.primary,
                    size: 17,
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    '价格明细',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _PriceLine(label: '运费 (Fret)', amount: basePriceTotal),
              _PriceLine(label: '燃油税 (Taxe fuel · 6%)', amount: fuelTax),
              if (customsFee > 0)
                _PriceLine(label: '海关申报费', amount: customsFee),
              const SizedBox(height: 4),
              Container(height: 1, color: AppColors.ink200),
              const SizedBox(height: 8),
              _PriceLine(label: 'HT 小计', amount: ht, bold: true),
              _PriceLine(label: 'TVA (20%)', amount: tva),
              const SizedBox(height: 4),
              Container(height: 1, color: AppColors.ink200),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Text(
                    'TTC 总计',
                    style: TextStyle(
                      color: AppColors.ink900,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${ttc.toStringAsFixed(2)} €',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Terms agreement
        Material(
          color: agreed
              ? AppColors.primary.withValues(alpha: 0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => onAgree(!agreed),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: agreed ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 22,
                    height: 22,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: agreed ? AppColors.primary : Colors.transparent,
                      shape: BoxShape.circle,
                      border: agreed
                          ? null
                          : Border.all(color: AppColors.ink300, width: 1.5),
                    ),
                    child: agreed
                        ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 14,
                          )
                        : null,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '我已阅读并同意 ',
                            style: TextStyle(
                              color: AppColors.ink700,
                              fontSize: 12.5,
                            ),
                          ),
                          TextSpan(
                            text: '《Smarty365 服务条款》',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                            text: ' 与承运商运输条款',
                            style: TextStyle(
                              color: AppColors.ink700,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PriceLine extends StatelessWidget {
  const _PriceLine({
    required this.label,
    required this.amount,
    this.bold = false,
  });
  final String label;
  final double amount;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: bold ? AppColors.ink800 : AppColors.ink600,
                fontSize: 12.5,
                fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
              ),
            ),
          ),
          Text(
            '${amount.toStringAsFixed(2)} €',
            style: TextStyle(
              color: bold ? AppColors.ink900 : AppColors.ink700,
              fontSize: 13,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Pickup Service ----------------

enum PickupSlot { morning, afternoon, allDay }

extension PickupSlotX on PickupSlot {
  String get label => switch (this) {
    PickupSlot.morning => '上午',
    PickupSlot.afternoon => '下午',
    PickupSlot.allDay => '全天',
  };
  String get range => switch (this) {
    PickupSlot.morning => '9:00 – 12:00',
    PickupSlot.afternoon => '14:00 – 17:00',
    PickupSlot.allDay => '9:00 – 17:00',
  };
  IconData get icon => switch (this) {
    PickupSlot.morning => Icons.wb_sunny_outlined,
    PickupSlot.afternoon => Icons.wb_twilight_rounded,
    PickupSlot.allDay => Icons.access_time_filled_rounded,
  };
}

class _PickupCarrierOption {
  const _PickupCarrierOption(
    this.carrier,
    this.basePrice,
    this.perPackage, {
    this.terms = '工作日上门取件',
  });
  final Carrier carrier;
  final double basePrice;
  final double perPackage;
  final String terms;
}

const _pickupCarriers = <_PickupCarrierOption>[
  _PickupCarrierOption(Carrier.chronopost, 5.0, 2.0, terms: '工作日 + 周六 · 全国上门'),
  _PickupCarrierOption(Carrier.mondialRelay, 3.0, 0.5, terms: '仅工作日 · 法国本土'),
  _PickupCarrierOption(Carrier.colissimo, 0.0, 0.0, terms: '工作日 · 商户协议免费'),
  _PickupCarrierOption(Carrier.dpd, 2.0, 1.0, terms: '工作日 · 上门 / 取件点'),
  _PickupCarrierOption(Carrier.gls, 4.0, 1.0, terms: '工作日 · 欧盟范围'),
  _PickupCarrierOption(Carrier.ups, 6.0, 1.5, terms: '工作日 · 全球'),
];

class PickupRequestScreen extends StatefulWidget {
  const PickupRequestScreen({super.key});

  @override
  State<PickupRequestScreen> createState() => _PickupRequestScreenState();
}

class _PickupRequestScreenState extends State<PickupRequestScreen> {
  AddressEntry? _address = DefaultAddresses.sender;
  _PickupCarrierOption _carrier = _pickupCarriers.first;
  int _packageCount = 1;
  final _weightCtrl = TextEditingController(text: '5');
  int _dateIndex = 0;
  PickupSlot _slot = PickupSlot.morning;
  final _noteCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _weightCtrl.addListener(() => setState(() {}));
    _noteCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  double get _weight => double.tryParse(_weightCtrl.text.trim()) ?? 0;

  double get _fee {
    final extra = _packageCount > 1
        ? (_packageCount - 1) * _carrier.perPackage
        : 0.0;
    return _carrier.basePrice + extra;
  }

  // mock 7 days from "今天"
  List<({String label, String date, String weekday, bool weekend})> get _dates {
    const weekdays = ['一', '二', '三', '四', '五', '六', '日'];
    // base date 2026-06-11 Thursday (index 3)
    const baseDay = 11;
    const baseWeekday = 3; // Thursday
    return List.generate(7, (i) {
      final day = baseDay + i;
      final wIdx = (baseWeekday + i) % 7;
      return (
        label: i == 0 ? '今天' : (i == 1 ? '明天' : '周${weekdays[wIdx]}'),
        date: '6/$day',
        weekday: '周${weekdays[wIdx]}',
        weekend: wIdx == 5 || wIdx == 6,
      );
    });
  }

  bool get _valid => _address != null && _weight > 0 && _packageCount > 0;

  Future<void> _pickAddress() async {
    final picked = await showModalBottomSheet<AddressEntry>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: const _AddressBookPickerSheet(),
      ),
    );
    if (!mounted || picked == null) return;
    setState(() => _address = picked);
  }

  Future<void> _pickCarrier() async {
    final picked = await showModalBottomSheet<_PickupCarrierOption>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '选择服务商',
                style: TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 14),
              for (final c in _pickupCarriers) ...[
                _PickupCarrierRow(
                  option: c,
                  packages: _packageCount,
                  selected: c.carrier == _carrier.carrier,
                  onTap: () => Navigator.pop(sheetCtx, c),
                ),
                const SizedBox(height: 8),
              ],
            ],
          ),
        ),
      ),
    );
    if (!mounted || picked == null) return;
    setState(() => _carrier = picked);
  }

  void _confirm() {
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.event_available_rounded,
                  color: AppColors.success,
                  size: 30,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                '取件请求已发送',
                style: TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${_carrier.carrier.label} 将于 ${_dates[_dateIndex].weekday} ${_dates[_dateIndex].date} ${_slot.range} 上门取件\n共 $_packageCount 件 · 总重 ${_weight.toStringAsFixed(1)} kg',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.ink600,
                  fontSize: 13,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '预约号 PU${DateTime(2026, 6, 11).microsecondsSinceEpoch.remainder(99999).toString().padLeft(5, '0')}',
                  style: const TextStyle(
                    color: AppColors.ink700,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () {
                  Navigator.pop(dialogCtx);
                  Navigator.pop(context);
                },
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                child: const Text('完成'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '取件服务',
      subtitle: '预约上门取件',
      leadingBack: true,
      brandTint: const Color(0xFFFEE9F1),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: [
                _SectionCard(
                  title: '取件地址',
                  icon: Icons.location_on_outlined,
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: _pickAddress,
                    child: Text(_address == null ? '选择' : '更换'),
                  ),
                  children: [
                    if (_address != null)
                      _PickupAddressPreview(address: _address!)
                    else
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.danger.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.danger.withValues(alpha: 0.3),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.error_outline_rounded,
                              color: AppColors.danger,
                              size: 16,
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '请先选择取件地址',
                                style: TextStyle(
                                  color: AppColors.danger,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: '服务商',
                  icon: Icons.local_shipping_outlined,
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: _pickCarrier,
                    child: const Text('更换'),
                  ),
                  children: [
                    _PickupCarrierRow(
                      option: _carrier,
                      packages: _packageCount,
                      selected: false,
                      compact: true,
                      onTap: _pickCarrier,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: '包裹信息',
                  icon: Icons.inventory_2_outlined,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            '包裹数量',
                            style: TextStyle(
                              color: AppColors.ink700,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        _CountStepper(
                          value: _packageCount,
                          min: 1,
                          max: 99,
                          onChanged: (v) => setState(() => _packageCount = v),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            '总重量',
                            style: TextStyle(
                              color: AppColors.ink700,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 130,
                          child: TextField(
                            controller: _weightCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            textAlign: TextAlign.right,
                            decoration: const InputDecoration(
                              hintText: '0',
                              suffixText: 'kg',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 14,
                              ),
                            ),
                            style: const TextStyle(
                              color: AppColors.ink900,
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: '取件时间',
                  icon: Icons.event_rounded,
                  children: [
                    const Text(
                      '日期',
                      style: TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 92,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _dates.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, i) {
                          final d = _dates[i];
                          return _DateChip(
                            label: d.label,
                            date: d.date,
                            weekend: d.weekend,
                            selected: i == _dateIndex,
                            onTap: () => setState(() => _dateIndex = i),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      '时间段',
                      style: TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (final s in PickupSlot.values) ...[
                          Expanded(
                            child: _SlotChip(
                              slot: s,
                              selected: _slot == s,
                              onTap: () => setState(() => _slot = s),
                            ),
                          ),
                          if (s != PickupSlot.values.last)
                            const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: '备注（可选）',
                  icon: Icons.edit_note_rounded,
                  children: [
                    TextField(
                      controller: _noteCtrl,
                      minLines: 2,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: '例如：取件电梯故障，请走楼梯；包裹在前台',
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 14,
                        ),
                        filled: true,
                        fillColor: AppColors.ink100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.primary,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.ink100)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '取件费用',
                            style: TextStyle(
                              color: AppColors.ink500,
                              fontSize: 11.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              if (_fee == 0)
                                const Text(
                                  '免费',
                                  style: TextStyle(
                                    color: AppColors.success,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.3,
                                  ),
                                )
                              else ...[
                                Text(
                                  _fee.toStringAsFixed(2),
                                  style: const TextStyle(
                                    color: AppColors.ink900,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const SizedBox(width: 3),
                                const Text(
                                  '€ HT',
                                  style: TextStyle(
                                    color: AppColors.ink500,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          if (_packageCount > 1 && _fee > 0)
                            Text(
                              '${_carrier.basePrice.toStringAsFixed(2)} € + ${(_packageCount - 1)} × ${_carrier.perPackage.toStringAsFixed(2)} €',
                              style: const TextStyle(
                                color: AppColors.ink400,
                                fontSize: 10.5,
                              ),
                            ),
                        ],
                      ),
                      const Spacer(),
                      FilledButton.icon(
                        onPressed: _valid ? _confirm : null,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 50),
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          backgroundColor: const Color(0xFFEC4899),
                          disabledBackgroundColor: const Color(
                            0xFFEC4899,
                          ).withValues(alpha: 0.35),
                          disabledForegroundColor: Colors.white,
                        ),
                        icon: const Icon(
                          Icons.event_available_rounded,
                          size: 17,
                        ),
                        label: const Text('确认取件请求'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PickupAddressPreview extends StatelessWidget {
  const _PickupAddressPreview({required this.address});
  final AddressEntry address;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  address.name,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  address.tag,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            address.address,
            style: const TextStyle(
              color: AppColors.ink700,
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
          if (address.phone.isNotEmpty) ...[
            const SizedBox(height: 3),
            Row(
              children: [
                const Icon(
                  Icons.phone_outlined,
                  size: 11,
                  color: AppColors.ink500,
                ),
                const SizedBox(width: 3),
                Text(
                  address.phone,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PickupCarrierRow extends StatelessWidget {
  const _PickupCarrierRow({
    required this.option,
    required this.packages,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });
  final _PickupCarrierOption option;
  final int packages;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  double get _price {
    final extra = packages > 1 ? (packages - 1) * option.perPackage : 0.0;
    return option.basePrice + extra;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? option.carrier.color.withValues(alpha: 0.06)
          : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: compact ? AppColors.ink100 : null,
            borderRadius: BorderRadius.circular(14),
            border: compact
                ? null
                : Border.all(
                    color: selected
                        ? option.carrier.color.withValues(alpha: 0.4)
                        : AppColors.border,
                    width: selected ? 1.5 : 1,
                  ),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 30,
                padding: const EdgeInsets.all(3),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.ink200),
                ),
                child: BrandLogo(asset: option.carrier.asset, height: 22),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.carrier.label,
                      style: const TextStyle(
                        color: AppColors.ink900,
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      option.terms,
                      style: const TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              if (_price == 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '免费',
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                )
              else
                Text(
                  '${_price.toStringAsFixed(2)} €',
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                    letterSpacing: -0.2,
                  ),
                ),
              if (compact) ...[
                const SizedBox(width: 6),
                const Icon(
                  Icons.swap_horiz_rounded,
                  color: AppColors.ink400,
                  size: 16,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CountStepper extends StatelessWidget {
  const _CountStepper({
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepBtn(
            icon: Icons.remove_rounded,
            onTap: value > min ? () => onChanged(value - 1) : null,
          ),
          SizedBox(
            width: 38,
            child: Center(
              child: Text(
                '$value',
                style: const TextStyle(
                  color: AppColors.ink900,
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          _StepBtn(
            icon: Icons.add_rounded,
            onTap: value < max ? () => onChanged(value + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  const _DateChip({
    required this.label,
    required this.date,
    required this.weekend,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final String date;
  final bool weekend;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = weekend ? const Color(0xFFEC4899) : AppColors.primary;
    return Material(
      color: selected ? accent : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          width: 64,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? accent : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.ink500,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                date,
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.ink900,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                weekend ? '周末' : '工作日',
                style: TextStyle(
                  color: selected
                      ? Colors.white.withValues(alpha: 0.85)
                      : weekend
                      ? const Color(0xFFEC4899)
                      : AppColors.ink400,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip({
    required this.slot,
    required this.selected,
    required this.onTap,
  });
  final PickupSlot slot;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.primary.withValues(alpha: 0.08)
          : Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : AppColors.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(
                slot.icon,
                color: selected ? AppColors.primary : AppColors.ink500,
                size: 17,
              ),
              const SizedBox(height: 4),
              Text(
                slot.label,
                style: TextStyle(
                  color: selected ? AppColors.primary : AppColors.ink900,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                slot.range,
                style: TextStyle(
                  color: selected
                      ? AppColors.primary.withValues(alpha: 0.75)
                      : AppColors.ink500,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Invoices ----------------

enum InvoiceStatus { validated, paid, pending }

extension InvoiceStatusX on InvoiceStatus {
  String get label => switch (this) {
    InvoiceStatus.validated => '已确认',
    InvoiceStatus.paid => '已支付',
    InvoiceStatus.pending => '待付款',
  };
  Color get color => switch (this) {
    InvoiceStatus.validated => const Color(0xFF8B5CF6),
    InvoiceStatus.paid => AppColors.success,
    InvoiceStatus.pending => const Color(0xFFF59E0B),
  };
  IconData get icon => switch (this) {
    InvoiceStatus.validated => Icons.task_alt_rounded,
    InvoiceStatus.paid => Icons.check_circle_rounded,
    InvoiceStatus.pending => Icons.schedule_rounded,
  };
}

enum InvoiceKind { colis, service }

extension InvoiceKindX on InvoiceKind {
  String get label => switch (this) {
    InvoiceKind.colis => '包裹发票',
    InvoiceKind.service => '服务发票',
  };
}

class CarrierBreakdown {
  const CarrierBreakdown(this.label, this.count);
  final String label;
  final int count;
}

class Invoice {
  const Invoice({
    required this.id,
    required this.number,
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    required this.kind,
    required this.totalColis,
    required this.breakdown,
    required this.billingAddress,
    this.supplier = 'SML',
  });

  final String id;
  final String number;
  final String title;
  final String date;
  final double amount;
  final InvoiceStatus status;
  final InvoiceKind kind;
  final int totalColis;
  final List<CarrierBreakdown> breakdown;
  final String billingAddress;
  final String supplier;
}

const _kInvoices = <Invoice>[
  Invoice(
    id: '44862',
    number: 'SML2026001111',
    title: 'HR FRANCE',
    date: '2026-06-11',
    amount: 12291.39,
    status: InvoiceStatus.validated,
    kind: InvoiceKind.colis,
    totalColis: 1958,
    breakdown: [
      CarrierBreakdown('GLS', 174),
      CarrierBreakdown('CHRONOPOST', 98),
      CarrierBreakdown('COLISSIMO', 317),
      CarrierBreakdown('MONDIAL_RELAY', 1369),
    ],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
  Invoice(
    id: '44823',
    number: 'SML2026001078',
    title: 'HR FRANCE',
    date: '2026-05-29',
    amount: 51.19,
    status: InvoiceStatus.validated,
    kind: InvoiceKind.colis,
    totalColis: 8,
    breakdown: [CarrierBreakdown('MONDIAL_RELAY', 8)],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
  Invoice(
    id: '44801',
    number: 'SML2026001045',
    title: 'HR FRANCE',
    date: '2026-05-25',
    amount: 8.93,
    status: InvoiceStatus.validated,
    kind: InvoiceKind.colis,
    totalColis: 2,
    breakdown: [CarrierBreakdown('CHRONOPOST', 2)],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
  Invoice(
    id: '44712',
    number: 'SML2026000980',
    title: 'HR FRANCE',
    date: '2026-05-06',
    amount: 12586.44,
    status: InvoiceStatus.paid,
    kind: InvoiceKind.colis,
    totalColis: 1820,
    breakdown: [
      CarrierBreakdown('GLS', 165),
      CarrierBreakdown('CHRONOPOST', 102),
      CarrierBreakdown('COLISSimo', 290),
      CarrierBreakdown('MONDIAL_RELAY', 1263),
    ],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
  Invoice(
    id: '44621',
    number: 'SML2026000893',
    title: 'HR FRANCE',
    date: '2026-04-27',
    amount: 65.22,
    status: InvoiceStatus.paid,
    kind: InvoiceKind.colis,
    totalColis: 12,
    breakdown: [CarrierBreakdown('MONDIAL_RELAY', 12)],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
  Invoice(
    id: '44530',
    number: 'SML2026000820',
    title: 'HR FRANCE',
    date: '2026-04-01',
    amount: 13304.31,
    status: InvoiceStatus.paid,
    kind: InvoiceKind.colis,
    totalColis: 1985,
    breakdown: [
      CarrierBreakdown('GLS', 180),
      CarrierBreakdown('CHRONOPOST', 108),
      CarrierBreakdown('COLISSIMO', 305),
      CarrierBreakdown('MONDIAL_RELAY', 1392),
    ],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
  Invoice(
    id: '44402',
    number: 'SML2026000680',
    title: 'HR FRANCE · Service',
    date: '2026-03-27',
    amount: 781.26,
    status: InvoiceStatus.paid,
    kind: InvoiceKind.service,
    totalColis: 0,
    breakdown: [],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
  Invoice(
    id: '44320',
    number: 'SML2026000540',
    title: 'HR FRANCE · Service',
    date: '2026-03-02',
    amount: 8808.77,
    status: InvoiceStatus.paid,
    kind: InvoiceKind.service,
    totalColis: 0,
    breakdown: [],
    billingAddress: 'HR FRANCE\n8 rue de la haie coq\n93300 Aubervilliers FR',
  ),
];

class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  InvoiceKind? _kind; // null = all
  InvoiceStatus? _statusFilter;
  String _month = '全部';

  static const _months = [
    '全部',
    '2026-06',
    '2026-05',
    '2026-04',
    '2026-03',
    '2026-02',
  ];

  List<Invoice> get _filtered {
    return _kInvoices.where((i) {
      if (_kind != null && i.kind != _kind) return false;
      if (_statusFilter != null && i.status != _statusFilter) return false;
      if (_month != '全部' && !i.date.startsWith(_month)) return false;
      return true;
    }).toList();
  }

  int _count(InvoiceStatus? s) {
    return _kInvoices
        .where((i) => _kind == null || i.kind == _kind)
        .where((i) => s == null || i.status == s)
        .where((i) => _month == '全部' || i.date.startsWith(_month))
        .length;
  }

  int _kindCount(InvoiceKind? k) {
    return _kInvoices
        .where((i) => k == null || i.kind == k)
        .where((i) => _statusFilter == null || i.status == _statusFilter)
        .where((i) => _month == '全部' || i.date.startsWith(_month))
        .length;
  }

  double get _totalAmount => _filtered.fold<double>(0, (s, i) => s + i.amount);

  @override
  Widget build(BuildContext context) {
    final tabs = <(InvoiceStatus?, String)>[
      (null, '全部'),
      (InvoiceStatus.validated, '已确认'),
      (InvoiceStatus.paid, '已支付'),
      (InvoiceStatus.pending, '待付款'),
    ];

    return AppPage(
      title: '发票',
      subtitle: '查询、预览、转发和打印',
      leadingBack: true,
      brandTint: const Color(0xFFE0F2FE),
      action: IconButton(
        tooltip: '导出',
        icon: const Icon(Icons.file_download_outlined),
        onPressed: () => showToast(context, '已导出 Excel（mock）'),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: _MonthSelector(
                    value: _month,
                    onTap: () async {
                      final picked = await showModalBottomSheet<String>(
                        context: context,
                        backgroundColor: Colors.white,
                        showDragHandle: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                        builder: (sheetCtx) => SafeArea(
                          top: false,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (final m in _months)
                                ListTile(
                                  leading: Icon(
                                    m == '全部'
                                        ? Icons.calendar_view_month_rounded
                                        : Icons.event_rounded,
                                    color: _month == m
                                        ? AppColors.primary
                                        : AppColors.ink500,
                                  ),
                                  title: Text(
                                    m,
                                    style: TextStyle(
                                      color: _month == m
                                          ? AppColors.primary
                                          : AppColors.ink800,
                                      fontWeight: _month == m
                                          ? FontWeight.w800
                                          : FontWeight.w600,
                                    ),
                                  ),
                                  trailing: _month == m
                                      ? const Icon(
                                          Icons.check_rounded,
                                          color: AppColors.primary,
                                        )
                                      : null,
                                  onTap: () => Navigator.pop(sheetCtx, m),
                                ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      );
                      if (!mounted || picked == null) return;
                      setState(() => _month = picked);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _AmountTotalChip(
                    amount: _totalAmount,
                    count: _filtered.length,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _TicketFilterChip(
                  label: '全部 · ${_kindCount(null)}',
                  active: _kind == null,
                  onTap: () => setState(() => _kind = null),
                ),
                const SizedBox(width: 8),
                _TicketFilterChip(
                  label: '包裹 · ${_kindCount(InvoiceKind.colis)}',
                  active: _kind == InvoiceKind.colis,
                  onTap: () => setState(() => _kind = InvoiceKind.colis),
                ),
                const SizedBox(width: 8),
                _TicketFilterChip(
                  label: '服务 · ${_kindCount(InvoiceKind.service)}',
                  active: _kind == InvoiceKind.service,
                  onTap: () => setState(() => _kind = InvoiceKind.service),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: tabs.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final (s, l) = tabs[i];
                return _TicketFilterChip(
                  label: '$l · ${_count(s)}',
                  active: _statusFilter == s,
                  onTap: () => setState(() => _statusFilter = s),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: _filtered.isEmpty
                ? const _TicketEmpty()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    itemCount: _filtered.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, i) => _InvoiceCard(
                      invoice: _filtered[i],
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              InvoiceDetailScreen(invoice: _filtered[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _MonthSelector extends StatelessWidget {
  const _MonthSelector({required this.value, required this.onTap});
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.event_rounded,
                size: 16,
                color: AppColors.ink500,
              ),
              const SizedBox(width: 6),
              const Text(
                '月份',
                style: TextStyle(
                  color: AppColors.ink500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Icon(
                Icons.expand_more_rounded,
                size: 18,
                color: AppColors.ink400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmountTotalChip extends StatelessWidget {
  const _AmountTotalChip({required this.amount, required this.count});
  final double amount;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF06B6D4).withValues(alpha: 0.16),
            const Color(0xFF06B6D4).withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF06B6D4).withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$count 张合计',
            style: const TextStyle(
              color: AppColors.ink500,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            '${amount.toStringAsFixed(2)} €',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF0E7490),
              fontSize: 15,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard({required this.invoice, required this.onTap});
  final Invoice invoice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = invoice.status.color;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppShadows.soft,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(invoice.status.icon, color: color, size: 18),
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
                                '#${invoice.id}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.ink900,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                invoice.status.label,
                                style: TextStyle(
                                  color: color,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          invoice.number,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.ink500,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${invoice.amount.toStringAsFixed(2)} €',
                    style: const TextStyle(
                      color: AppColors.ink900,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(height: 1, color: AppColors.ink100),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color:
                          (invoice.kind == InvoiceKind.colis
                                  ? const Color(0xFF06B6D4)
                                  : const Color(0xFFF97316))
                              .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          invoice.kind == InvoiceKind.colis
                              ? Icons.inventory_2_rounded
                              : Icons.miscellaneous_services_rounded,
                          size: 10,
                          color: invoice.kind == InvoiceKind.colis
                              ? const Color(0xFF06B6D4)
                              : const Color(0xFFF97316),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          invoice.kind == InvoiceKind.colis ? '包裹' : '服务',
                          style: TextStyle(
                            color: invoice.kind == InvoiceKind.colis
                                ? const Color(0xFF06B6D4)
                                : const Color(0xFFF97316),
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.event_outlined,
                    size: 13,
                    color: AppColors.ink400,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    invoice.date,
                    style: const TextStyle(
                      color: AppColors.ink600,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (invoice.kind == InvoiceKind.colis &&
                      invoice.totalColis > 0) ...[
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.inventory_2_outlined,
                      size: 13,
                      color: AppColors.ink400,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '${invoice.totalColis}',
                      style: const TextStyle(
                        color: AppColors.ink600,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const Spacer(),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.ink400,
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InvoiceDetailScreen extends StatelessWidget {
  const InvoiceDetailScreen({super.key, required this.invoice});
  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '#${invoice.id}',
      subtitle: '${invoice.title} · ${invoice.date}',
      leadingBack: true,
      brandTint: const Color(0xFFE0F2FE),
      action: IconButton(
        tooltip: '分享',
        icon: const Icon(Icons.ios_share_rounded),
        onPressed: () => showToast(context, '已分享发票链接'),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          // Status banner
          _InvoiceStatusBanner(invoice: invoice),
          const SizedBox(height: 14),
          // Amount hero
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF06B6D4), Color(0xFF0891B2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF06B6D4).withValues(alpha: 0.32),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  invoice.number,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      invoice.amount.toStringAsFixed(2),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.2,
                        height: 1,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 4),
                      child: Text(
                        '€ TTC',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.event_rounded,
                      color: Colors.white70,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      invoice.date,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.business_rounded,
                      color: Colors.white70,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      invoice.supplier,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Download actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => showToast(context, '正在下载 PDF…'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.danger,
                    side: BorderSide(
                      color: AppColors.danger.withValues(alpha: 0.3),
                    ),
                  ),
                  icon: const Icon(Icons.picture_as_pdf_rounded, size: 17),
                  label: const Text('PDF'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => showToast(context, '正在导出 Excel…'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.success,
                    side: BorderSide(
                      color: AppColors.success.withValues(alpha: 0.3),
                    ),
                  ),
                  icon: const Icon(Icons.table_chart_rounded, size: 17),
                  label: const Text('Excel'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () =>
                      showToast(context, '已发送到 finance@example.com'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                  ),
                  icon: const Icon(Icons.forward_to_inbox_rounded, size: 17),
                  label: const Text('转发'),
                ),
              ),
            ],
          ),
          if (invoice.breakdown.isNotEmpty) ...[
            const SizedBox(height: 14),
            _SectionCard(
              title: '服务和包裹',
              icon: Icons.inventory_2_outlined,
              trailing: Text(
                '${invoice.totalColis} 个',
                style: const TextStyle(
                  color: AppColors.ink500,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.ink100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      for (final b in invoice.breakdown)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Container(
                                width: 5,
                                height: 5,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF06B6D4),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  b.label,
                                  style: const TextStyle(
                                    color: AppColors.ink800,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ),
                              Text(
                                '${b.count} 个',
                                style: const TextStyle(
                                  color: AppColors.ink900,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: () => showToast(context, '展开详情列表（mock）'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                  ),
                  icon: const Icon(Icons.open_in_new_rounded, size: 14),
                  label: const Text('查看完整明细', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          _SectionCard(
            title: '账单地址',
            icon: Icons.contact_mail_outlined,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.ink100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  invoice.billingAddress,
                  style: const TextStyle(
                    color: AppColors.ink800,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    height: 1.6,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InvoiceStatusBanner extends StatelessWidget {
  const _InvoiceStatusBanner({required this.invoice});
  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final color = invoice.status.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.16),
            color.withValues(alpha: 0.06),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(invoice.status.icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  invoice.status.label,
                  style: TextStyle(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  invoice.kind.label,
                  style: const TextStyle(
                    color: AppColors.ink600,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- Default Addresses ----------------

class DefaultAddresses {
  static AddressEntry? sender = kAddressBook.firstWhere(
    (e) => e.name == 'ORAIJE',
    orElse: () => kAddressBook.first,
  );
  static AddressEntry? receiver;
  static bool billingSameAsSender = true;
  static AddressEntry? billing;

  static String get summary {
    if (sender == null && receiver == null) return '尚未设置';
    final parts = <String>[];
    if (sender != null) parts.add('寄件 ${sender!.name}');
    if (receiver != null) parts.add('收件 ${receiver!.name}');
    return parts.join(' · ');
  }
}

class DefaultAddressesScreen extends StatefulWidget {
  const DefaultAddressesScreen({super.key});

  @override
  State<DefaultAddressesScreen> createState() => _DefaultAddressesScreenState();
}

class _DefaultAddressesScreenState extends State<DefaultAddressesScreen> {
  Future<void> _pick(String slot) async {
    final picked = await showModalBottomSheet<AddressEntry>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
        ),
        child: const _AddressBookPickerSheet(),
      ),
    );
    if (!mounted || picked == null) return;
    setState(() {
      switch (slot) {
        case 'sender':
          DefaultAddresses.sender = picked;
          break;
        case 'receiver':
          DefaultAddresses.receiver = picked;
          break;
        case 'billing':
          DefaultAddresses.billing = picked;
          break;
      }
    });
    showToast(context, '已设为默认');
  }

  void _clear(String slot) {
    setState(() {
      switch (slot) {
        case 'sender':
          DefaultAddresses.sender = null;
          break;
        case 'receiver':
          DefaultAddresses.receiver = null;
          break;
        case 'billing':
          DefaultAddresses.billing = null;
          break;
      }
    });
  }

  void _gotoAddressBook() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const AddressBookScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '默认地址',
      subtitle: '下单时自动填入，可随时修改',
      leadingBack: true,
      brandTint: const Color(0xFFFEE9F1),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          _DefaultAddressCard(
            label: '默认寄件地址',
            icon: Icons.outbox_rounded,
            tone: AppColors.primary,
            address: DefaultAddresses.sender,
            onPick: () => _pick('sender'),
            onClear: () => _clear('sender'),
            onCreate: _gotoAddressBook,
          ),
          const SizedBox(height: 12),
          _DefaultAddressCard(
            label: '默认收件地址',
            icon: Icons.location_on_outlined,
            tone: const Color(0xFFEC4899),
            address: DefaultAddresses.receiver,
            onPick: () => _pick('receiver'),
            onClear: () => _clear('receiver'),
            onCreate: _gotoAddressBook,
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: '默认账单地址',
            icon: Icons.receipt_long_outlined,
            children: [
              _BillingRadio(
                selected: DefaultAddresses.billingSameAsSender,
                title: '与寄件地址相同',
                subtitle: DefaultAddresses.sender == null
                    ? '尚未设置寄件地址'
                    : DefaultAddresses.sender!.name,
                onTap: () =>
                    setState(() => DefaultAddresses.billingSameAsSender = true),
              ),
              const SizedBox(height: 10),
              _BillingRadio(
                selected: !DefaultAddresses.billingSameAsSender,
                title: '使用其他地址',
                subtitle: DefaultAddresses.billing == null
                    ? '点选择 →'
                    : DefaultAddresses.billing!.name,
                onTap: () => setState(
                  () => DefaultAddresses.billingSameAsSender = false,
                ),
              ),
              if (!DefaultAddresses.billingSameAsSender) ...[
                const SizedBox(height: 12),
                _DefaultAddressMini(
                  address: DefaultAddresses.billing,
                  onPick: () => _pick('billing'),
                  onClear: () => _clear('billing'),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.15),
              ),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lightbulb_outline_rounded,
                  size: 16,
                  color: AppColors.primary,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '新建寄件时，这里的默认地址会预先填入。下单后仍可单独修改单笔订单的地址。',
                    style: TextStyle(
                      color: AppColors.ink700,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DefaultAddressCard extends StatelessWidget {
  const _DefaultAddressCard({
    required this.label,
    required this.icon,
    required this.tone,
    required this.address,
    required this.onPick,
    required this.onClear,
    required this.onCreate,
  });
  final String label;
  final IconData icon;
  final Color tone;
  final AddressEntry? address;
  final VoidCallback onPick;
  final VoidCallback onClear;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadows.soft,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: tone, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                  ),
                ),
              ),
              if (address != null)
                IconButton(
                  tooltip: '清除',
                  onPressed: onClear,
                  icon: const Icon(Icons.close_rounded, size: 16),
                  color: AppColors.ink500,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          if (address != null)
            _AddressPreview(address: address!, tone: tone, onEdit: onPick)
          else
            _EmptySlot(tone: tone, onPick: onPick, onCreate: onCreate),
        ],
      ),
    );
  }
}

class _AddressPreview extends StatelessWidget {
  const _AddressPreview({
    required this.address,
    required this.tone,
    required this.onEdit,
  });
  final AddressEntry address;
  final Color tone;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  address.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              if (address.favorite) ...[
                const SizedBox(width: 4),
                const Icon(
                  Icons.star_rounded,
                  color: Color(0xFFF59E0B),
                  size: 13,
                ),
              ],
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  address.tag,
                  style: TextStyle(
                    color: tone,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            address.address,
            style: const TextStyle(
              color: AppColors.ink700,
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
          if (address.phone.isNotEmpty) ...[
            const SizedBox(height: 3),
            Row(
              children: [
                const Icon(
                  Icons.phone_outlined,
                  size: 11,
                  color: AppColors.ink500,
                ),
                const SizedBox(width: 3),
                Text(
                  address.phone,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: onEdit,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 32),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                backgroundColor: Colors.white,
              ),
              icon: const Icon(Icons.swap_horiz_rounded, size: 14),
              label: const Text('更换', style: TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySlot extends StatelessWidget {
  const _EmptySlot({
    required this.tone,
    required this.onPick,
    required this.onCreate,
  });
  final Color tone;
  final VoidCallback onPick;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tone.withValues(alpha: 0.25)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.add_location_alt_outlined,
            color: tone.withValues(alpha: 0.7),
            size: 28,
          ),
          const SizedBox(height: 8),
          Text('尚未设置', style: TextStyle(color: AppColors.ink500, fontSize: 12)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onPick,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    backgroundColor: tone,
                  ),
                  icon: const Icon(Icons.contacts_rounded, size: 14),
                  label: const Text('从地址簿选', style: TextStyle(fontSize: 12)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onCreate,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    backgroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add_rounded, size: 14),
                  label: const Text('新增地址', style: TextStyle(fontSize: 12)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DefaultAddressMini extends StatelessWidget {
  const _DefaultAddressMini({
    required this.address,
    required this.onPick,
    required this.onClear,
  });
  final AddressEntry? address;
  final VoidCallback onPick;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    if (address == null) {
      return Material(
        color: AppColors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPick,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.contacts_rounded,
                  color: AppColors.primary,
                  size: 16,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    '从地址簿选择账单地址',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.ink100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.receipt_long_rounded,
              color: AppColors.primary,
              size: 16,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  address!.name,
                  style: const TextStyle(
                    color: AppColors.ink900,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  address!.address,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.ink500,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onPick,
            child: const Text('更换'),
          ),
          IconButton(
            tooltip: '清除',
            onPressed: onClear,
            icon: const Icon(Icons.close_rounded, size: 16),
            color: AppColors.ink500,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          ),
        ],
      ),
    );
  }
}

class _BillingRadio extends StatelessWidget {
  const _BillingRadio({
    required this.selected,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final bool selected;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.06)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.border,
            width: selected ? 1.3 : 1,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.ink300,
                  width: 1.8,
                ),
              ),
              child: selected
                  ? Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: AppColors.ink900,
                      fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.ink500,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- User Profile ----------------

class UserProfile {
  UserProfile({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    this.companyLogoAsset,
  });

  String firstName;
  String lastName;
  String email;
  String phone;
  String? companyLogoAsset;

  String get displayName {
    final n = '$firstName $lastName'.trim();
    return n.isEmpty ? email.split('@').first : n;
  }

  String get initials {
    final f = firstName.isNotEmpty ? firstName[0] : '';
    final l = lastName.isNotEmpty ? lastName[0] : '';
    final i = '$f$l'.toUpperCase();
    return i.isEmpty ? (email.isNotEmpty ? email[0].toUpperCase() : 'U') : i;
  }

  UserProfile copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    Object? companyLogoAsset = _unset,
  }) {
    return UserProfile(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      companyLogoAsset: identical(companyLogoAsset, _unset)
          ? this.companyLogoAsset
          : companyLogoAsset as String?,
    );
  }
}

const _unset = Object();

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key, required this.initial});
  final UserProfile initial;

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late final _firstNameCtrl = TextEditingController(
    text: widget.initial.firstName,
  );
  late final _lastNameCtrl = TextEditingController(
    text: widget.initial.lastName,
  );
  late final _emailCtrl = TextEditingController(text: widget.initial.email);
  late final _phoneCtrl = TextEditingController(text: widget.initial.phone);
  final _currentPwdCtrl = TextEditingController();
  final _newPwdCtrl = TextEditingController();
  final _confirmPwdCtrl = TextEditingController();

  late String? _logoAsset = widget.initial.companyLogoAsset;
  bool _expandPwd = false;
  bool _obscure1 = true;
  bool _obscure2 = true;
  bool _obscure3 = true;

  @override
  void initState() {
    super.initState();
    for (final c in [
      _firstNameCtrl,
      _lastNameCtrl,
      _emailCtrl,
      _phoneCtrl,
      _currentPwdCtrl,
      _newPwdCtrl,
      _confirmPwdCtrl,
    ]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [
      _firstNameCtrl,
      _lastNameCtrl,
      _emailCtrl,
      _phoneCtrl,
      _currentPwdCtrl,
      _newPwdCtrl,
      _confirmPwdCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _basicValid =>
      _firstNameCtrl.text.trim().isNotEmpty ||
      _lastNameCtrl.text.trim().isNotEmpty;

  bool get _pwdAttempted =>
      _currentPwdCtrl.text.isNotEmpty ||
      _newPwdCtrl.text.isNotEmpty ||
      _confirmPwdCtrl.text.isNotEmpty;

  bool get _pwdValid {
    if (!_pwdAttempted) return true;
    if (_currentPwdCtrl.text.isEmpty) return false;
    if (_newPwdCtrl.text.length < 8) return false;
    if (_newPwdCtrl.text != _confirmPwdCtrl.text) return false;
    return true;
  }

  void _save() {
    final result = UserProfile(
      firstName: _firstNameCtrl.text.trim(),
      lastName: _lastNameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      companyLogoAsset: _logoAsset,
    );
    if (_pwdAttempted) {
      showToast(context, '密码已更新（mock）');
    }
    Navigator.pop(context, result);
  }

  String get _initialsPreview {
    final f = _firstNameCtrl.text.isNotEmpty ? _firstNameCtrl.text[0] : '';
    final l = _lastNameCtrl.text.isNotEmpty ? _lastNameCtrl.text[0] : '';
    return '$f$l'.toUpperCase().isEmpty ? 'U' : '$f$l'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: '个人资料',
      subtitle: '修改账号信息和密码',
      leadingBack: true,
      brandTint: const Color(0xFFEDE9FE),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              children: [
                // Avatar hero
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                    boxShadow: AppShadows.soft,
                  ),
                  child: Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 92,
                            height: 92,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(
                                    alpha: 0.32,
                                  ),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Text(
                              _initialsPreview,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 30,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          Positioned(
                            right: -2,
                            bottom: -2,
                            child: Material(
                              color: Colors.white,
                              shape: const CircleBorder(
                                side: BorderSide(
                                  color: AppColors.border,
                                  width: 2,
                                ),
                              ),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: () =>
                                    showToast(context, '从相册或拍照选择（mock）'),
                                child: const SizedBox(
                                  width: 32,
                                  height: 32,
                                  child: Icon(
                                    Icons.photo_camera_rounded,
                                    size: 17,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        '${_firstNameCtrl.text} ${_lastNameCtrl.text}'
                                .trim()
                                .isEmpty
                            ? '未命名用户'
                            : '${_firstNameCtrl.text} ${_lastNameCtrl.text}',
                        style: const TextStyle(
                          color: AppColors.ink900,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _emailCtrl.text,
                        style: const TextStyle(
                          color: AppColors.ink500,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        onPressed: () => showToast(context, '更换头像（mock）'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 36),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                        icon: const Icon(Icons.upload_rounded, size: 15),
                        label: const Text('更换头像'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: '基本信息',
                  icon: Icons.person_outline_rounded,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _TextRow(
                            label: '姓',
                            controller: _lastNameCtrl,
                            hint: 'User',
                            icon: Icons.badge_outlined,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _TextRow(
                            label: '名',
                            controller: _firstNameCtrl,
                            hint: 'Customer',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '邮箱',
                      controller: _emailCtrl,
                      icon: Icons.email_outlined,
                      keyboard: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 12),
                    _TextRow(
                      label: '电话（可选）',
                      controller: _phoneCtrl,
                      icon: Icons.phone_outlined,
                      keyboard: TextInputType.phone,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: '公司 Logo',
                  icon: Icons.image_outlined,
                  trailing: _logoAsset != null
                      ? TextButton.icon(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            foregroundColor: AppColors.danger,
                          ),
                          onPressed: () => setState(() => _logoAsset = null),
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 14,
                          ),
                          label: const Text('移除'),
                        )
                      : null,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.ink100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          if (_logoAsset != null)
                            Container(
                              height: 70,
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: BrandLogo(asset: _logoAsset!, height: 50),
                            )
                          else
                            Container(
                              width: 70,
                              height: 70,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: AppColors.ink300,
                                  style: BorderStyle.solid,
                                ),
                              ),
                              child: const Icon(
                                Icons.add_photo_alternate_outlined,
                                size: 26,
                                color: AppColors.ink400,
                              ),
                            ),
                          const SizedBox(height: 10),
                          Text(
                            _logoAsset != null ? '点击下方更换' : '尚未上传',
                            style: const TextStyle(
                              color: AppColors.ink500,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            onPressed: () {
                              // mock: cycle through assets
                              setState(() {
                                _logoAsset = _logoAsset == null
                                    ? 'assets/images/logo.png'
                                    : _logoAsset == 'assets/images/logo.png'
                                    ? 'assets/images/Shopify.png'
                                    : 'assets/images/logo.png';
                              });
                              showToast(context, '已切换示例 Logo（mock）');
                            },
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 36),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              backgroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.upload_rounded, size: 15),
                            label: Text(
                              _logoAsset != null ? '更换 Logo' : '上传 Logo',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '将用于面单、发票和分享给客户的链接。建议透明背景 PNG · 500×500 以上',
                      style: TextStyle(
                        color: AppColors.ink500,
                        fontSize: 11.5,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: '修改密码',
                  icon: Icons.lock_outline_rounded,
                  trailing: TextButton.icon(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => setState(() {
                      _expandPwd = !_expandPwd;
                      if (!_expandPwd) {
                        _currentPwdCtrl.clear();
                        _newPwdCtrl.clear();
                        _confirmPwdCtrl.clear();
                      }
                    }),
                    icon: Icon(
                      _expandPwd
                          ? Icons.expand_less_rounded
                          : Icons.expand_more_rounded,
                      size: 16,
                    ),
                    label: Text(_expandPwd ? '收起' : '展开'),
                  ),
                  children: [
                    if (_expandPwd) ...[
                      _TextRow(
                        label: '当前密码',
                        controller: _currentPwdCtrl,
                        obscure: _obscure1,
                        icon: Icons.lock_outline_rounded,
                        suffix: IconButton(
                          icon: Icon(
                            _obscure1
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 18,
                          ),
                          onPressed: () =>
                              setState(() => _obscure1 = !_obscure1),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _TextRow(
                        label: '新密码',
                        controller: _newPwdCtrl,
                        obscure: _obscure2,
                        hint: '至少 8 位',
                        icon: Icons.password_rounded,
                        suffix: IconButton(
                          icon: Icon(
                            _obscure2
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 18,
                          ),
                          onPressed: () =>
                              setState(() => _obscure2 = !_obscure2),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _TextRow(
                        label: '确认新密码',
                        controller: _confirmPwdCtrl,
                        obscure: _obscure3,
                        icon: Icons.password_rounded,
                        suffix: IconButton(
                          icon: Icon(
                            _obscure3
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 18,
                          ),
                          onPressed: () =>
                              setState(() => _obscure3 = !_obscure3),
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (_pwdAttempted) ...[
                        if (_newPwdCtrl.text.isNotEmpty &&
                            _newPwdCtrl.text.length < 8)
                          const _PwdHint(text: '新密码至少 8 位', error: true)
                        else if (_confirmPwdCtrl.text.isNotEmpty &&
                            _newPwdCtrl.text != _confirmPwdCtrl.text)
                          const _PwdHint(text: '两次输入的新密码不一致', error: true)
                        else if (_pwdValid)
                          const _PwdHint(text: '密码已就绪', error: false),
                      ],
                    ] else
                      Text(
                        '点击右上「展开」可修改密码。新密码至少 8 位，建议包含字母和数字。',
                        style: TextStyle(
                          color: AppColors.ink500,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                      ),
                      child: const Text('取消'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: (_basicValid && _pwdValid) ? _save : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        disabledBackgroundColor: AppColors.primary.withValues(
                          alpha: 0.35,
                        ),
                        disabledForegroundColor: Colors.white,
                      ),
                      child: const Text('保存修改'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PwdHint extends StatelessWidget {
  const _PwdHint({required this.text, required this.error});
  final String text;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final color = error ? AppColors.danger : AppColors.success;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(
            error ? Icons.error_outline_rounded : Icons.check_circle_rounded,
            color: color,
            size: 15,
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

void showToast(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: AppColors.success,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      ),
    );
}
