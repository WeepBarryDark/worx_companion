import 'package:flutter/material.dart';
import 'package:worx_companion/core/constants/app_routes.dart';
import 'package:worx_companion/widgets/custome_card.dart';

class VisitorDashboard extends StatelessWidget {
  const VisitorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tt = theme.textTheme;
    final cs = theme.colorScheme;

     const double maxBodyWidth = 560;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: maxBodyWidth),
            child: CustomDashboardBody(
              siteTitle: '53121 - My first test site My Dude',
              supervisorName: 'Barry Wang',
              logo1Url: 'lib/assets/images/WorxSafety_Logo_NoShadow.svg',
              logo2Url: 'lib/assets/images/Worx_PoweredBy_Logo_Mono.svg',
              menuContent: Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch, 
                    children: [
                      _ActionButton(
                        text: 'Visitor Sign In',
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.visitorSignIn),
                      ),
                      const SizedBox(height: 12),
                      _ActionButton(
                        text: 'Visitor Sign Out',
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.visitorSignOut),
                      ),
                      const SizedBox(height: 12),
                      _ActionButton(
                        text: 'Delivery',
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.visitorDeliveries),
                      ),
                      const SizedBox(height: 12),
                      _ActionButton(
                        text: 'Admin Sign in',
                        onPressed: () async {
                          final success = await showDialog<bool>(
                            context: context,
                            builder: (context) => const _AdminPasswordDialog(),
                          );
                          if (!context.mounted) return;
                          if (success == true) {
                            Navigator.pushNamed(context, AppRoutes.dahsboard);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            )
          ),
        ),
      )
    );
  }
}

class _ActionButton extends StatelessWidget {
  
  const _ActionButton({required this.text, required this.onPressed});
  
  final String text;
  final VoidCallback  onPressed;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    
    return SizedBox(
      height: 56,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: cs.primary, width: 1.6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: onPressed, 
        child: Text(
          text,
          style: tt.titleMedium?.copyWith(color: cs.primary, fontWeight: FontWeight.w600),
        )
        ),
    );
  }
}



class _AdminPasswordDialog extends StatefulWidget {
  const _AdminPasswordDialog();

  @override
  State<_AdminPasswordDialog> createState() => _AdminPasswordDialogState();
}

class _AdminPasswordDialogState extends State<_AdminPasswordDialog> {
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;
  String? _errorText;

  static const String _adminPassword = '1234'; // ✅ 这里设定密码（可改）

  @override
  void dispose() {
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _validate() {
    if (_passwordCtrl.text.trim() == _adminPassword) {
      Navigator.of(context).pop(true); // 返回 true 表示成功
    } else {
      setState(() => _errorText = 'Incorrect password');
    }
  }

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return AlertDialog(
      title: const Text('Admin Sign In'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Please enter admin password to continue.', style: tt.bodyMedium),
          const SizedBox(height: 12),
          TextField(
            controller: _passwordCtrl,
            obscureText: _obscure,
            decoration: InputDecoration(
              labelText: 'Password',
              errorText: _errorText,
              suffixIcon: IconButton(
                icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (_) => _validate(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _validate,
          child: const Text('Confirm'),
        ),
      ],
    );
  }
}
