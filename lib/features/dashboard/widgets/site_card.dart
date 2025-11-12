import 'package:flutter/material.dart';
import '../models/site_item.dart';

import 'package:worx_companion/core/theme/app_theme.dart';
import 'package:worx_companion/core/constants/app_routes.dart';

class SiteCard extends StatelessWidget {
  const SiteCard({super.key, required this.site, required this.wide});
  final SiteItem site;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    // 左侧占位缩略图
    final thumb = Container(
      width: 120, height: 90,
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outline),
      ),
      alignment: Alignment.center,
      child: const Icon(Icons.domain, size: 36),
    );

    // 状态标签
    final statusPill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.success.withOpacity(0.15),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppTheme.success.withOpacity(0.3)),
      ),
      child: Text(site.active ? 'ACTIVE' : 'INACTIVE',
          style: tt.labelLarge?.copyWith(color: AppTheme.success)),
    );

    // 标题 + 地址 + 管理信息
    final mainInfo = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            statusPill,
            Text(site.title, style: tt.titleLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
        const SizedBox(height: 6),
        Text(site.address, style: tt.bodyMedium),
        const SizedBox(height: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Site Manager (bold label + normal name)
            Text.rich(
              TextSpan(
                style: tt.bodyMedium,
                children: [
                  TextSpan(
                    text: 'Site Manager: ',
                    style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: site.siteManager),
                ],
              ),
              softWrap: true,
            ),
            const SizedBox(height: 4),
            // 🔹 Site Supervisor (bold label + normal name)
            Text.rich(
              TextSpan(
                style: tt.bodyMedium,
                children: [
                  TextSpan(
                    text: 'Site Supervisor: ',
                    style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: site.siteSupervisor),
                ],
              ),
              softWrap: true,
            ),
          ],
        )
      ],
    );

    //  meta
    final meta = SizedBox(
      width: wide ? 220 : 180,
      child: DefaultTextStyle(
        style: tt.bodyMedium!,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(onPressed: () { Navigator.pushNamed(context, AppRoutes.visitorKiosk, arguments: site.id);}, icon: const Icon(Icons.assignment_ind)),
                IconButton(onPressed: () { Navigator.pushNamed(context, AppRoutes.visitorSetting);}, icon: const Icon(Icons.settings_outlined)),
              ],
            ),
            const SizedBox(height: 6),
            _kv('DATE CREATED', _fmt(site.createdAt), tt),
            const SizedBox(height: 4),
            _kv('LAST UPDATED', _fmt(site.updatedAt), tt),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );

    // 过期文档条
    final expired = site.expiredDocs.isEmpty
        ? const SizedBox.shrink()
        : Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.danger.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.danger.withOpacity(0.25)),
            ),
            child: Text('Expired Documents  •  ${site.expiredDocs.join(', ')}',
                style: tt.bodyMedium?.copyWith(color: AppTheme.danger)),
          );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                thumb,
                const SizedBox(width: 14),
                Expanded(child: mainInfo),
                const SizedBox(width: 10),
                meta,
              ],
            ),
            expired,
          ],
        ),
      ),
    );
  }

  String _fmt(DateTime d) {
    // 简单格式化：10th Aug 2021 类似效果（可以换 intl）
    const month = [
      'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'
    ];
    final day = d.day;
    final suffix = (day >= 11 && day <= 13)
        ? 'th'
        : {1:'st',2:'nd',3:'rd'}[day % 10] ?? 'th';
    return '$day$suffix ${month[d.month-1]} ${d.year}';
  }

  Widget _kv(String k, String v, TextTheme tt) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(k, style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
        Text(v, style: tt.bodyMedium),
      ],
    );
  }
}
