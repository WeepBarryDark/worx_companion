import 'package:flutter/material.dart';
import 'package:worx_companion/features/dashboard/models/site_item.dart';

import 'package:worx_companion/widgets/custom_text_input.dart';
import 'package:worx_companion/core/constants/app_routes.dart';
import 'package:worx_companion/widgets/custome_card.dart';

class VisitorSignInPage  extends StatefulWidget {
  const VisitorSignInPage ({super.key});

  @override
  State<VisitorSignInPage > createState() => _MyWidgetState();
}

class _MyWidgetState extends State<VisitorSignInPage > {

  final _formKey = GlobalKey<FormState>();
  final _fullNameCtrl = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _phoneCtrl    = TextEditingController();
  final _orgCtrl      = TextEditingController();

  bool _submitting = false;
  
  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _orgCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
  if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    try {
      // TODO: call your API here
      await Future.delayed(const Duration(milliseconds: 800));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Submitted — welcome!')),
      );
      Navigator.pop(context); // back to previous page after success
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    String? siteTitle;
    if (args is SiteItem) siteTitle = args.title;
    if (args is String) siteTitle = args;
    
    final theme = Theme.of(context);
    final tt = theme.textTheme;

    const double maxBodyWidth = 620;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: maxBodyWidth),
            child: CustomDashboardBody(
              siteTitle: '53121 - My first test site My Dude',
              supervisorName: 'Barry Wang',
              logo1Url: 'lib/assets/images/WorxSafety_Logo_NoShadow.svg',
              logo2Url: 'lib/assets/images/Worx_PoweredBy_Logo_Mono.svg',
              menuContent: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FieldBlock(
                          controller: _fullNameCtrl,
                          autofill: const [AutofillHints.name],
                          title: 'Full Name',
                        ),
                        const SizedBox(height: 16),
                        FieldBlock(
                          controller: _emailCtrl,
                          title: 'Email Address',
                          autofill: const [AutofillHints.name],
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),
                        FieldBlock(
                          controller: _phoneCtrl,
                          title: 'phone Number',
                          keyboardType: TextInputType.phone,
                          autofill: const [AutofillHints.telephoneNumber],
                        ),
                        const SizedBox(height: 16),
                        FieldBlock(
                          controller: _orgCtrl,
                          title: 'Organisation'
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            OutlinedButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.visitorKiosk), child: const Text('BACK')),
                            const Spacer(),
                            FilledButton(onPressed: () => print("test"), child: _submitting ? const SizedBox(height: 18, width: 19, child: CircularProgressIndicator(strokeWidth: 2,)) : Text('Submit')
                            ),
                          ],
                        )
                      ],
                    )
                  ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}