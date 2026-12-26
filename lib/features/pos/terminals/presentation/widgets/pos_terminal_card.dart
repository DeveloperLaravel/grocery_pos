part of '../pages/pos_terminals_pages.dart';

extension _TerminalCardSection on _PosTerminalsPageState {
  Widget _buildTerminalCard(
    BuildContext context,
    PosTerminal terminal,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    Icons.desktop_windows_rounded,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        terminal.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        terminal.terminalCode,
                        style: TextStyle(
                          color: colors.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    switch (value) {
                      case 'details':
                        _showDetails(terminal);
                        break;
                      case 'edit':
                        _openEditDialog(terminal);
                        break;
                      case 'default':
                        _setDefault(terminal);
                        break;
                      case 'delete':
                        _confirmDelete(terminal);
                        break;
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'details',
                      child: Text('التفاصيل'),
                    ),
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text('تعديل'),
                    ),
                    if (!terminal.isDefault)
                      const PopupMenuItem(
                        value: 'default',
                        child: Text('تعيين افتراضية'),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('حذف'),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            _infoRow(
              context,
              Icons.devices_rounded,
              terminal.deviceName ?? 'غير محدد',
            ),
            const SizedBox(height: 7),
            _infoRow(
              context,
              Icons.memory_rounded,
              terminal.operatingSystem ?? 'نظام التشغيل غير محدد',
            ),
            const Spacer(),
            const Divider(height: 20),
            Row(
              children: [
                _statusBadge(
                  context,
                  terminal.isActive,
                ),
                const SizedBox(width: 6),
                if (terminal.isDefault)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: colors.tertiaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'افتراضية',
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                const Spacer(),
                Switch(
                  value: terminal.isActive,
                  onChanged: (value) => _setActive(terminal, value),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(
    BuildContext context,
    IconData icon,
    String text,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(
    BuildContext context,
    bool active,
  ) {
    final color = active ? Colors.green : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        active ? 'نشطة' : 'غير نشطة',
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
