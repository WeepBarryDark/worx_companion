import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


// return card = Text
class CustomDashboardBody extends StatelessWidget {
  const CustomDashboardBody({
    super.key,
    required this.siteTitle,
    this.helpText,
    required this.supervisorName,
    required this.menuContent,
    this.logo1Url,
    this.logo2Url,
  });

  final String siteTitle;
  final String? helpText;
  //final String? hintText;    
  final String supervisorName;
  final Widget menuContent;
  final String? logo1Url;
  final String? logo2Url;
  
  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    
    final topLogo = _buildLogo(logo1Url, 56);
    final bottomLogo = _buildLogo(logo2Url, 36);

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (topLogo != null)
              Center(child: topLogo),
            const SizedBox(height: 14),

            Center(child: Text('Site Name : ', style: tt.headlineSmall?.copyWith(color: cs.tertiary))),
            const SizedBox(height: 6),

            Text(
                siteTitle,
                textAlign: TextAlign.center,
                style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            if (helpText != null && helpText!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  helpText!,
                  style: tt.bodyMedium?.copyWith(color: cs.tertiary),
                ),
              ),
            const SizedBox(height: 24),

            // main content
            menuContent,

            const SizedBox(height: 24),
            const Divider(),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: cs.outline),
                    ),
                    child: Text(
                      'Supervisor: $supervisorName',
                      style: tt.bodyMedium?.copyWith(color: cs.tertiary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                const Spacer(),
                if (bottomLogo != null)
                  SizedBox(
                    width: 120,
                    height: 36,
                    child: FittedBox(fit: BoxFit.contain, child: bottomLogo),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


Widget? _buildLogo(String? url, double height) {
  if (url == null || url.isEmpty) return null;

  //internet image
  final isNetwork = url.startsWith('http://') || url.startsWith('https://');
  final isSvg = url.toLowerCase().endsWith('.svg');

  if (isSvg) {
    return isNetwork
        ? SvgPicture.network(url, height: height, fit: BoxFit.contain)
        : SvgPicture.asset(url, height: height, fit: BoxFit.contain);
  } else {
    return isNetwork
        ? Image.network(url, height: height, fit: BoxFit.contain)
        : Image.asset(url, height: height, fit: BoxFit.contain);
  }
}
