import 'package:anime_watcher/features/supscrition/presentation/widgets/header.dart';
import 'package:anime_watcher/features/supscrition/presentation/widgets/plan_card.dart';
import 'package:anime_watcher/features/supscrition/presentation/widgets/title_section.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/colors_constants.dart';
import '../../../../core/constants/images_constants.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});
  static const routeName = '/subscription';
  @override
  State<SubscriptionScreen> createState() =>
      _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  PlanType _selectedPlan = PlanType.monthly;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xffD3D6FF), Colors.white],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -80,
              left: -140,
              child: Image.asset(
                height: 388,
                width: 388,
                ImagesConstants.starTwo,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 200,
              right: -140,
              child: Image.asset(
                height: 288,
                width: 288,
                ImagesConstants.starOne,
                fit: BoxFit.cover,
              ),
            ),
            Column(
              children: [
                SizedBox(height: 80),
                const Header(),
                const SizedBox(height: 16),
                Image.asset(ImagesConstants.rockettIcon),
                const SizedBox(height: 16),
                const TitleSection(),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Column(
                    children: [
                      PlanCard(
                        title: 'Monthly',
                        price: '5 USD',
                        cadence: '/Month',
                        description: 'Include Family Sharing',
                        selected: _selectedPlan == PlanType.monthly,
                        isLight: _selectedPlan != PlanType.monthly,
                        onTap: () => setState(
                          () => _selectedPlan = PlanType.monthly,
                        ),
                      ),
                      const SizedBox(height: 16),
                      PlanCard(
                        title: 'Annually',
                        price: '50 USD',
                        cadence: '/Year',
                        description: 'Include Family Sharing',
                        selected: _selectedPlan == PlanType.annually,
                        onTap: () => setState(
                          () => _selectedPlan = PlanType.annually,
                        ),
                        isLight: _selectedPlan != PlanType.annually,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsConstants.primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        color: ColorsConstants.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum PlanType { monthly, annually }
