import 'package:flutter/material.dart';
import 'package:geeksynergy_test/view/widgets/investment_option_tile.dart';
import 'package:geeksynergy_test/view/widgets/step_indicator.dart';

class Investmentscreen extends StatefulWidget {
  const Investmentscreen({super.key});

  @override
  _InvestmentscreenState createState() => _InvestmentscreenState();
}

class _InvestmentscreenState extends State<Investmentscreen> {
  Map<String, bool> investmentOptions = {
    'Mutual Funds': true,
    'Stocks': true,
    'Real Estate': true,
    'Bonds': true,
    'Not invested yet': true,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Text(
                'Investor Profiling',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tell us about your investment preferences to\npersonalize your experience.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),

              const StepIndicator(currentStep: 1),
              const SizedBox(height: 32),

              const Text(
                'Where have you already invested?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 24),

              Expanded(
                child: ListView(
                  children: investmentOptions.keys.map((option) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: InvestmentOptionTile(
                        title: option,
                        isSelected: investmentOptions[option]!,
                        onChanged: (value) {
                          setState(() {
                            investmentOptions[option] = value;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4285F4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
