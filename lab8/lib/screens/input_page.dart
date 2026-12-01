import 'package:material_ui/material_ui.dart';

import '../calculator_brain.dart';
import '../components/bottom_button.dart';
import '../components/icon_content.dart';
import '../components/reusable_card.dart';
import '../components/round_icon_button.dart';
import '../constants/constants.dart';
import 'results_page.dart';

enum Gender { male, female }

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Gender selectedGender = Gender.male;
  int height = 180;
  int weight = 74;
  int age = 19;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BMI CALCULATOR',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double contentHeight = constraints.maxHeight < 620
                ? 620
                : constraints.maxHeight;

            return SingleChildScrollView(
              child: SizedBox(
                height: contentHeight,
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: ReusableCard(
                              onPress: () {
                                setState(() {
                                  selectedGender = Gender.male;
                                });
                              },
                              colour: selectedGender == Gender.male
                                  ? kActiveCardColor
                                  : kInactiveCardColor,
                              cardChild: const IconContent(
                                icon: Icons.male,
                                label: 'MALE',
                              ),
                            ),
                          ),
                          Expanded(
                            child: ReusableCard(
                              onPress: () {
                                setState(() {
                                  selectedGender = Gender.female;
                                });
                              },
                              colour: selectedGender == Gender.female
                                  ? kActiveCardColor
                                  : kInactiveCardColor,
                              cardChild: const IconContent(
                                icon: Icons.female,
                                label: 'FEMALE',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ReusableCard(
                        colour: kActiveCardColor,
                        cardChild: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('HEIGHT', style: kLabelTextStyle),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  height.toString(),
                                  style: kNumberTextStyle,
                                ),
                                const Text('cm', style: kLabelTextStyle),
                              ],
                            ),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: kSliderActiveColor,
                                inactiveTrackColor: kSliderInactiveColor,
                                thumbColor: kSliderActiveColor,
                                overlayColor: kSliderActiveColor.withValues(
                                  alpha: 0.16,
                                ),
                                thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 15,
                                ),
                                overlayShape: const RoundSliderOverlayShape(
                                  overlayRadius: 28,
                                ),
                              ),
                              child: Slider(
                                value: height.toDouble(),
                                min: 120,
                                max: 220,
                                divisions: 100,
                                onChanged: (double value) {
                                  setState(() {
                                    height = value.round();
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: ReusableCard(
                              colour: kActiveCardColor,
                              cardChild: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text('WEIGHT', style: kLabelTextStyle),
                                  Text(
                                    weight.toString(),
                                    style: kNumberTextStyle,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      RoundIconButton(
                                        icon: Icons.remove,
                                        onPressed: () {
                                          setState(() {
                                            if (weight > 1) weight--;
                                          });
                                        },
                                      ),
                                      const SizedBox(width: 12),
                                      RoundIconButton(
                                        icon: Icons.add,
                                        onPressed: () {
                                          setState(() {
                                            weight++;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: ReusableCard(
                              colour: kActiveCardColor,
                              cardChild: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text('AGE', style: kLabelTextStyle),
                                  Text(age.toString(), style: kNumberTextStyle),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      RoundIconButton(
                                        icon: Icons.remove,
                                        onPressed: () {
                                          setState(() {
                                            if (age > 1) age--;
                                          });
                                        },
                                      ),
                                      const SizedBox(width: 12),
                                      RoundIconButton(
                                        icon: Icons.add,
                                        onPressed: () {
                                          setState(() {
                                            age++;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    BottomButton(
                      buttonTitle: 'CALCULATE',
                      onTap: () {
                        if (height < 120 ||
                            height > 220 ||
                            weight <= 0 ||
                            age <= 0) {
                          return;
                        }

                        final CalculatorBrain calculator = CalculatorBrain(
                          height: height,
                          weight: weight,
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ResultsPage(
                              bmiResult: calculator
                                  .calculateBMI()
                                  .toStringAsFixed(1),
                              resultText: calculator.getResult(),
                              interpretation: calculator.getInterpretation(),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
