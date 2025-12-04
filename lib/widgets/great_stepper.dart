import 'package:flutter/material.dart';

class GreatStepper extends StatefulWidget {
  const GreatStepper({Key? key}) : super(key: key);

  @override
  State<GreatStepper> createState() => _GreatStepperState();
}

class _GreatStepperState extends State<GreatStepper> {
  int _activeStep = 0;

  final steps = [
    'Order',
    'Delivery',
    'Completed',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: List.generate(
              steps.length,
              (index) => Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        if (index > 0) ...[
                          Expanded(
                            child: Container(
                              height: 2,
                              color: index <= _activeStep ? Colors.blue : Colors.grey[300],
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: index <= _activeStep ? Colors.blue : Colors.grey[300],
                          ),
                          child: Center(
                            child: index < _activeStep
                              ? const Icon(Icons.check, color: Colors.white, size: 20)
                              : Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    color: index <= _activeStep ? Colors.white : Colors.grey[600],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                          ),
                        ),
                        if (index < steps.length - 1) ...[
                          const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              height: 2,
                              color: index < _activeStep ? Colors.blue : Colors.grey[300],
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      steps[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: index <= _activeStep ? Colors.blue : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Next Step'),
            onPressed: () {
              if (_activeStep < steps.length - 1) {
                setState(() => _activeStep++);
              }
            },
          ),
        ],
      ),
    );
  }
}

class GreatStepperDemo extends StatelessWidget {
  const GreatStepperDemo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreatStepper'),
        elevation: 0,
      ),
      body: const GreatStepper(),
    );
  }
}
