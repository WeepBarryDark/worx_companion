import 'package:flutter/material.dart';
import 'package:worx_companion/widgets/custom_text_input.dart';
import 'package:worx_companion/core/constants/app_routes.dart';
import 'package:worx_companion/widgets/custome_card.dart';

class VisitorDeliveriesPage extends StatefulWidget {
  const VisitorDeliveriesPage({super.key});

  @override
  State<VisitorDeliveriesPage> createState() => _VisitorDeliveriesPage();
}

class _VisitorDeliveriesPage extends State<VisitorDeliveriesPage> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    
    final _orgCtrl = TextEditingController();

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
          padding: const EdgeInsets.fromLTRB(16, 50, 16, 50),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth:maxBodyWidth),
             child: CustomDashboardBody(
              siteTitle: '53121 - My first test site My Dude',
              supervisorName: 'Barry Wang',
              logo1Url: 'lib/assets/images/WorxSafety_Logo_NoShadow.svg',
              logo2Url: 'lib/assets/images/Worx_PoweredBy_Logo_Mono.svg',
              menuContent: Padding(
                padding: const EdgeInsets.fromLTRB(20, 5, 20, 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FieldBlock(controller: _orgCtrl, title: 'Company', helpText: 'Enter the company name that is making the delivery; this will be used in the message sent to the supervisor.',),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          OutlinedButton(onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.visitorKiosk), child: const Text('BACK')),
                          const Spacer(),
                          FilledButton(onPressed: () => print("test"), child: const Text('Submit')),
                        ],
                      )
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