import 'package:flutter/material.dart';
import 'package:worx_companion/features/dashboard/models/site_item.dart';

import '../models/printer_model.dart';
import '../controllers/visitor_setting_controller.dart';

class VisitorSettingPage extends StatefulWidget {
  const VisitorSettingPage({
    super.key,
    required this.controller,
  });

  final VisitorSettingController controller;

  @override
  State<VisitorSettingPage> createState() => _VisitorSettingPage();
}

class _VisitorSettingPage extends State<VisitorSettingPage> {
  final double maxBodyWidth = 720;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Visitor Sign-in Settings'),
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: widget.controller,
        builder: (context, _) {
          final c = widget.controller;

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxBodyWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    //=== top card
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text('Current Site', style: tt.titleMedium),
                            const SizedBox(height: 12),
                            DropdownButtonFormField<SiteItem>(
                              value: c.currentSite,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: 'Select site',
                                border: OutlineInputBorder(),
                              ),
                              items: c.sites
                                  .map((s) => DropdownMenuItem(
                                        value: s,
                                        child: Text(s.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                                      ))
                                  .toList(),
                              onChanged: c.selectSite,
                            ),
                            const SizedBox(height: 16),
                            _SiteInfoRow(label: 'Address', value: c.currentSite?.address ?? '-'),
                            const SizedBox(height: 8),
                            // 你的时区字段在 SiteItem 里没有，我先展示示例（可换成真实 timezone）
                            _SiteInfoRow(label: 'Timezone', value: 'Australia/Sydney (GMT+11)'),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ===== 打印状态（保留第一个 box，并加两个下拉）=====
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(child: Text('Printer Status', style: tt.titleMedium)),
                                FilledButton.icon(
                                  onPressed: c.initializePrinter,
                                  icon: const Icon(Icons.power_settings_new),
                                  label: const Text('Initialize Printer'),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  onPressed: () => _toast(context, 'Open printer settings'),
                                  icon: const Icon(Icons.settings),
                                  tooltip: 'Settings',
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _KeyValue('Initialized', c.initialized ? 'Yes' : 'No'),
                            _KeyValue('Printer', c.printerName),
                            _KeyValue('IP Address', c.printerIp),

                            const Divider(height: 24),

                            DropdownButtonFormField<PrintOption>(
                              value: c.printOption,
                              decoration: const InputDecoration(
                                labelText: 'Print option',
                                border: OutlineInputBorder(),
                              ),
                              items: PrintOption.values
                                  .map((o) => DropdownMenuItem(
                                        value: o,
                                        child: Text(o.label),
                                      ))
                                  .toList(),
                              onChanged: (v) => c.setPrintOption(v ?? c.printOption),
                            ),
                            const SizedBox(height: 12),

                            DropdownButtonFormField<PaperSize>(
                              value: c.paperSize,
                              decoration: const InputDecoration(
                                labelText: 'Printer paper size',
                                border: OutlineInputBorder(),
                              ),
                              items: PaperSize.values
                                  .map((p) => DropdownMenuItem(
                                        value: p,
                                        child: Text(p.label),
                                      ))
                                  .toList(),
                              onChanged: (v) => c.setPaperSize(v ?? c.paperSize),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ===== 第二个 box：访客信息勾选 + Confirm 按钮 =====
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text('Visitor required information', style: tt.titleMedium),
                            const SizedBox(height: 8),

                            CheckboxListTile(
                              value: c.reqFullName,
                              onChanged: (v) => c.setReqFullName(v ?? false),
                              title: const Text('Full name'),
                              controlAffinity: ListTileControlAffinity.leading,
                              contentPadding: EdgeInsets.zero,
                            ),
                            CheckboxListTile(
                              value: c.reqPhone,
                              onChanged: (v) => c.setReqPhone(v ?? false),
                              title: const Text('Phone'),
                              controlAffinity: ListTileControlAffinity.leading,
                              contentPadding: EdgeInsets.zero,
                            ),
                            CheckboxListTile(
                              value: c.reqEmail,
                              onChanged: (v) => c.setReqEmail(v ?? false),
                              title: const Text('Email'),
                              controlAffinity: ListTileControlAffinity.leading,
                              contentPadding: EdgeInsets.zero,
                            ),
                            CheckboxListTile(
                              value: c.reqWorkType,
                              onChanged: (v) => c.setReqWorkType(v ?? false),
                              title: const Text('Work type'),
                              controlAffinity: ListTileControlAffinity.leading,
                              contentPadding: EdgeInsets.zero,
                            ),
                            CheckboxListTile(
                              value: c.reqCompany,
                              onChanged: (v) => c.setReqCompany(v ?? false),
                              title: const Text('Company name'),
                              controlAffinity: ListTileControlAffinity.leading,
                              contentPadding: EdgeInsets.zero,
                            ),

                            const SizedBox(height: 12),
                            FilledButton(
                              onPressed: () {
                                final payload = c.buildPayload();
                                // TODO: 调你的接口保存
                                _toast(context, 'Saved: $payload');
                              },
                              child: const Text('Confirm'),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ===== 预览（保留 “Preview with an image”）=====
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text('Preview with an image', style: tt.titleMedium),
                            const SizedBox(height: 12),
                            AspectRatio(
                              aspectRatio: 16 / 9,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: cs.surfaceVariant.withOpacity(.4),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: cs.outlineVariant),
                                ),
                                child: const Center(
                                  child: Text('No preview available'),
                                ),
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
          );
        },
      ),
    );
  }

  void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}

// === 小部件 ===
class _KeyValue extends StatelessWidget {
  const _KeyValue(this.k, this.v);
  final String k;
  final String v;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(k, style: tt.bodyMedium)),
          Expanded(child: Text(v, style: tt.bodyMedium)),
        ],
      ),
    );
  }
}

class _SiteInfoRow extends StatelessWidget {
  const _SiteInfoRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(label, style: tt.bodyMedium)),
          Expanded(child: Text(value, style: tt.bodyMedium)),
        ],
      ),
    );
  }
}