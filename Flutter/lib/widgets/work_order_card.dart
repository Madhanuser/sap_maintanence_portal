import 'package:flutter/material.dart';
import '../models/work_order.dart';

class WorkOrderCard extends StatelessWidget {
  final WorkOrder workOrder;
  final VoidCallback onTap;

  const WorkOrderCard({
    super.key,
    required this.workOrder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: Colors.red.shade100, width: 1),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row: Work Order Type, Icon
                  Row(
                    children: [
                      _buildBadge(
                        icon: _getWorkOrderTypeIcon(workOrder.autyp),
                        label: workOrder.workOrderType,
                        color: Colors.red.shade50,
                        textColor: const Color(0xFFB71C1C),
                        borderColor: const Color(0xFFB71C1C),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.work,
                          color: Color(0xFFB71C1C),
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  // Work Order ID
                  Row(
                    children: [
                      Icon(Icons.tag, color: Colors.red.shade400, size: 18),
                      const SizedBox(width: 10),
                      Text(
                        'Work Order #${workOrder.aufnr}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: const Color(0xFFB71C1C),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Description
                  if (workOrder.qmtxt.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 4, bottom: 16),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red.shade100),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.description, color: Colors.red.shade300, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              workOrder.qmtxt,
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontSize: 14,
                                height: 1.4,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  // Details Grid
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.factory,
                          label: 'Plant',
                          value: workOrder.werks,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.business,
                          label: 'Company',
                          value: workOrder.bukrs,
                        ),
                      ),
                    ],
                  ),
                  if (workOrder.kostl.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _buildInfoCard(
                      icon: Icons.account_balance,
                      label: 'Cost Center',
                      value: workOrder.kostl,
                    ),
                  ],
                  if (workOrder.ltxa1.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _buildInfoCard(
                      icon: Icons.description,
                      label: 'Short Text',
                      value: workOrder.ltxa1,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBadge({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
    required Color borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: const Color(0xFFB71C1C)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFB71C1C),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  color: Colors.red.shade700,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getWorkOrderTypeColor(String autyp) {
    switch (autyp) {
      case 'PM01':
        return Colors.blue; // Preventive Maintenance
      case 'PM02':
        return Colors.orange; // Corrective Maintenance
      case 'PM03':
        return Colors.red; // Emergency Maintenance
      default:
        return Colors.grey; // Other
    }
  }

  IconData _getWorkOrderTypeIcon(String autyp) {
    switch (autyp) {
      case 'PM01':
        return Icons.schedule; // Preventive Maintenance
      case 'PM02':
        return Icons.build; // Corrective Maintenance
      case 'PM03':
        return Icons.warning; // Emergency Maintenance
      default:
        return Icons.help_outline; // Other
    }
  }
} 