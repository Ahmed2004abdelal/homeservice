import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homeservice/core/helper/extensions.dart';
import 'package:homeservice/core/helper/responsive.dart';
import 'package:homeservice/core/routing/routs.dart';
import 'package:homeservice/core/theme/app_colors.dart';
import 'package:homeservice/core/theme/app_text_style.dart';
import 'package:homeservice/features/home/logic/home_cubit.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String _name = 'Alex Morgan';
  static const String _email = 'alex.morgan@email.com';
  static const String _phone = '+1 234 567 8900';
  static const String _avatarPath = 'assets/images/home/avatar_ronald.png';

  static const List<({IconData icon, String label, _ProfileStat? stat})>
  _actions = [
    (icon: Icons.person_outline_rounded, label: 'Edit Profile', stat: null),
    (
      icon: Icons.assignment_outlined,
      label: 'My Bookings',
      stat: _ProfileStat.bookings,
    ),
    (icon: Icons.location_on_outlined, label: 'My Addresses', stat: null),
    (
      icon: Icons.notifications_outlined,
      label: 'Notifications',
      stat: _ProfileStat.notifications,
    ),
    (icon: Icons.payment_outlined, label: 'Payment Methods', stat: null),
    (icon: Icons.help_outline_rounded, label: 'Help & Support', stat: null),
  ];

  void _onActionTap(BuildContext context, String label) {
    if (label == 'My Bookings') {
      try {
        context.read<HomeCubit>().selectTab(2);
        return;
      } catch (_) {
        // Profile opened outside the home shell: fall through to message.
      }
    } else if (label == 'Log Out') {
      context.pushNamedAndRemoveUntil(
        Routes.login,
        predicate: (route) => false,
      );
      return;
    }
    _showMessage(context, '$label is coming soon.');
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          context.sc(20),
          context.sc(21),
          context.sc(20),
          context.sc(30),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Profile',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.font24TextPrimaryBold.scaled(context),
                  ),
                ),
                SizedBox(width: context.sc(8)),
                _IconButton(
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  onTap: () =>
                      _showMessage(context, 'Settings are coming soon.'),
                ),
              ],
            ),
            SizedBox(height: context.sc(24)),
            _UserCard(
              name: _name,
              email: _email,
              phone: _phone,
              avatarPath: _avatarPath,
              onEditTap: () =>
                  _showMessage(context, 'Edit Profile is coming soon.'),
            ),
            SizedBox(height: context.sc(16)),
            const _StatsRow(),
            SizedBox(height: context.sc(24)),
            _MenuCard(onActionTap: (label) => _onActionTap(context, label)),
            SizedBox(height: context.sc(16)),
            _MenuCard(
              actions: const [
                (
                  icon: Icons.logout_rounded,
                  label: 'Log Out',
                  stat: _ProfileStat.logout,
                ),
              ],
              onActionTap: (label) => _onActionTap(context, label),
            ),
            SizedBox(height: context.sc(24)),
            Text(
              'Version 1.0.0',
              textAlign: TextAlign.center,
              style: AppTextStyle.font11TextSubtleRegular.scaled(context),
            ),
          ],
        ),
      ),
    );
  }
}

enum _ProfileStat { bookings, notifications, logout }

class _UserCard extends StatelessWidget {
  const _UserCard({
    required this.name,
    required this.email,
    required this.phone,
    required this.avatarPath,
    required this.onEditTap,
  });

  final String name;
  final String email;
  final String phone;
  final String avatarPath;
  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(context.sc(16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.sc(16)),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              avatarPath,
              width: context.sc(64),
              height: context.sc(64),
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
            ),
          ),
          SizedBox(width: context.sc(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font16TextPrimarySemiBold.scaled(context),
                ),
                SizedBox(height: context.sc(4)),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font14TextSecondaryRegular.scaled(
                    context,
                  ),
                ),
                SizedBox(height: context.sc(4)),
                Text(
                  phone,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font11TextSubtleRegular.scaled(context),
                ),
              ],
            ),
          ),
          SizedBox(width: context.sc(8)),
          _IconButton(
            icon: Icons.edit_rounded,
            label: 'Edit Profile',
            onTap: onEditTap,
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  static const List<(String, String)> _stats = [
    ('12', 'Bookings'),
    ('8', 'Completed'),
    ('4.9', 'Rating'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < _stats.length; index++) ...[
          if (index > 0) SizedBox(width: context.sc(12)),
          Expanded(
            child: _StatCard(value: _stats[index].$1, label: _stats[index].$2),
          ),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: context.sc(12)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.sc(12)),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text(
            value,
            maxLines: 1,
            style: AppTextStyle.font16TextPrimarySemiBold.scaled(context),
          ),
          SizedBox(height: context.sc(4)),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.font11TextSubtleRegular.scaled(context),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.onActionTap, this.actions});

  final List<({IconData icon, String label, _ProfileStat? stat})>? actions;
  final ValueChanged<String> onActionTap;

  @override
  Widget build(BuildContext context) {
    final items = actions ?? ProfileScreen._actions;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(context.sc(16)),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            if (index > 0)
              Container(
                height: context.sc(1),
                margin: EdgeInsets.symmetric(horizontal: context.sc(16)),
                color: AppColors.inactive,
              ),
            _MenuRow(
              action: items[index],
              onTap: () => onActionTap(items[index].label),
            ),
          ],
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.action, required this.onTap});

  final ({IconData icon, String label, _ProfileStat? stat}) action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isLogout = action.stat == _ProfileStat.logout;
    final iconColor = isLogout ? AppColors.error : AppColors.primary;
    final iconBackground = isLogout
        ? AppColors.error.withValues(alpha: 0.08)
        : AppColors.primaryLight;

    return Semantics(
      button: true,
      label: action.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(context.sc(16)),
          child: Row(
            children: [
              Container(
                width: context.sc(40),
                height: context.sc(40),
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(context.sc(10)),
                ),
                child: Icon(
                  action.icon,
                  size: context.sc(22),
                  color: iconColor,
                ),
              ),
              SizedBox(width: context.sc(12)),
              Expanded(
                child: Text(
                  action.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.font14TextPrimaryMedium
                      .scaled(context)
                      .copyWith(color: isLogout ? AppColors.error : null),
                ),
              ),
              if (action.stat != null &&
                  action.stat != _ProfileStat.logout) ...[
                Container(
                  width: context.sc(20),
                  height: context.sc(20),
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.notification,
                    shape: BoxShape.circle,
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      action.stat == _ProfileStat.bookings ? '12' : '3',
                      style: AppTextStyle.font9TextOnPrimaryBold.scaled(
                        context,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: context.sc(8)),
              ],
              Icon(
                Icons.chevron_right_rounded,
                size: context.sc(20),
                color: AppColors.textSubtle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          width: context.sc(40),
          height: context.sc(40),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(context.sc(10)),
          ),
          child: Icon(icon, size: context.sc(22), color: AppColors.primary),
        ),
      ),
    );
  }
}
