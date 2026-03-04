import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

import 'package:paintone/core/constants/app_constants.dart';
import 'package:paintone/core/providers.dart';
import 'package:paintone/core/theme/app_colors.dart';
import 'package:paintone/core/theme/app_typography.dart';

/// Settings screen — SPEC.md §6.6.
///
/// Sound toggle, haptics toggle, account info, sign out, storage info.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final soundsEnabled = ref.watch(soundsEnabledProvider);
    final hapticsEnabled = ref.watch(hapticsEnabledProvider);
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          iconSize: AppConstants.undoRedoIconSize,
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Ajustes', style: AppTypography.screenTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.screenPadding),
        children: [
          // ── Preferences ──
          _SectionHeader(title: 'Preferencias'),
          _SettingsTile(
            icon: Icons.volume_up_rounded,
            title: 'Sonidos',
            trailing: Switch.adaptive(
              value: soundsEnabled,
              activeColor: AppColors.brandPrimary,
              onChanged: (v) {
                ref.read(soundsEnabledProvider.notifier).state = v;
                ref.read(audioServiceProvider).setEnabled(v);
              },
            ),
          ),
          _SettingsTile(
            icon: Icons.vibration_rounded,
            title: 'Vibración',
            trailing: Switch.adaptive(
              value: hapticsEnabled,
              activeColor: AppColors.brandPrimary,
              onChanged: (v) {
                ref.read(hapticsEnabledProvider.notifier).state = v;
              },
            ),
          ),

          const SizedBox(height: 24),

          // ── Account ──
          _SectionHeader(title: 'Cuenta'),
          _SettingsTile(
            icon: Icons.email_outlined,
            title: user?.email ?? 'Sin correo',
          ),
          _SettingsTile(
            icon: Icons.logout_rounded,
            title: 'Cerrar Sesión',
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) context.go('/auth');
            },
          ),

          const SizedBox(height: 24),

          // ── Storage ──
          _SectionHeader(title: 'Almacenamiento'),
          _SettingsTile(
            icon: Icons.folder_outlined,
            title: 'Datos descargados: 0 MB',
          ),
          _SettingsTile(
            icon: Icons.delete_outline_rounded,
            title: 'Borrar datos locales',
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AppConstants.borderRadius,
                    ),
                  ),
                  title: const Text('¿Borrar datos?'),
                  content: const Text(
                    'Se eliminarán los dibujos descargados y tu progreso.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cancelar'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Clear Isar data
                        Navigator.pop(ctx);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brandSecondary,
                      ),
                      child: const Text('Borrar'),
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          // ── About ──
          _SectionHeader(title: 'Acerca de'),
          _SettingsTile(
            icon: Icons.info_outline_rounded,
            title: 'Versión 1.0.0',
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: AppTypography.caption.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.textLight,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.bgMain,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.brandPrimary, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(title, style: AppTypography.body),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}
