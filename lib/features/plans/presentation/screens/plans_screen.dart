import 'package:flutter/material.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/app_section_title.dart';
import '../widgets/plan_option_card.dart';

class PlansScreen extends StatefulWidget {
  const PlansScreen({super.key});

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  String _selected = 'monthly';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upgrade Plan')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Text('Seamless Anime\nExperience, Ad-Free.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(
                'Enjoy unlimited anime streaming without interruptions.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              const AppSectionTitle(title: 'Plans'),
              PlanOptionCard(
                title: 'Monthly',
                priceLabel: r'$5 USD',
                cadenceLabel: '/Month',
                footnote: 'Include Family Sharing',
                selected: _selected == 'monthly',
                onTap: () => setState(() => _selected = 'monthly'),
              ),
              const SizedBox(height: 8),
              PlanOptionCard(
                title: 'Annually',
                priceLabel: r'$50 USD',
                cadenceLabel: '/Year',
                footnote: 'Include Family Sharing',
                selected: _selected == 'annually',
                onTap: () => setState(() => _selected = 'annually'),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: AppButton(label: 'Continue', onPressed: () {}),
              )
            ],
          ),
        ),
      ),
    );
  }
}
