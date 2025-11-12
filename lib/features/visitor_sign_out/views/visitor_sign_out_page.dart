import 'package:flutter/material.dart';
import 'package:worx_companion/widgets/custom_text_input.dart';
import 'package:worx_companion/core/constants/app_routes.dart';
import 'package:worx_companion/widgets/custome_card.dart';

class VisitorSignOutPage extends StatefulWidget {
  const VisitorSignOutPage({super.key});

  @override
  State<VisitorSignOutPage> createState() => _VisitorSignOutPage();
}

class _VisitorSignOutPage extends State<VisitorSignOutPage> {
  
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tt = theme.textTheme;

    const double maxBodyWidth = 620;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('Site - My First Test Site'),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth:maxBodyWidth),
            child: CustomDashboardBody(
              siteTitle: '53121 - My first test site My Dude',
              supervisorName: 'Barry Wang',
              logo1Url: 'lib/assets/images/WorxSafety_Logo_NoShadow.svg',
              logo2Url: 'lib/assets/images/Worx_PoweredBy_Logo_Mono.svg',
              menuContent: Padding(
                padding: const EdgeInsets.fromLTRB(16, 5, 16, 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FieldBlock(controller: _emailCtrl, title: 'Email address', helpText: 'Enter the email you used to sign in.',),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          OutlinedButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.visitorKiosk), child: const Text('BACK')),
                          const Spacer(),
                          FilledButton(onPressed: () => print("test"), child: const Text('Submit')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ),
    );
  }
}