import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter_application_5/assets.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final verticalImages = List<Widget>.generate(
      3,
      (_) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: const SizedBox(
            width: 300,
            child: Image(image: AssetImage(kTurismoImage)),
          ),
        ),
      ),
    );

    final horizontalImages = List<Widget>.generate(
      6,
      (_) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: const SizedBox(
            width: 112,
            height: 200,
            child: Image(
              image: AssetImage(kTurismoImage),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(color: Color.fromARGB(255, 147, 4, 4)),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Welcome to the Home Screen!',
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 20),
              const Text(
                'This is a simple Flutter application.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.home, size: 40, color: Colors.blue),
                  SizedBox(width: 10),
                  Icon(Icons.settings, size: 40, color: Colors.green),
                  SizedBox(width: 10),
                  Icon(Icons.person, size: 40, color: Colors.orange),
                ],
              ),
              const SizedBox(height: 20),
              const ElevatedButton(
                onPressed: null,
                child: Text('Click Me'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/screen2');
                },
                child: const Text('Go to Second'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/screen2');
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Open /screen2'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/third');
                },
                child: const Text('Go to Third'),
              ),
              const SizedBox(height: 20),
              const Text('Horizontal', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 8),
              SizedBox(
                height: 200,
                child: ScrollConfiguration(
                  behavior: ScrollConfiguration.of(context).copyWith(
                    dragDevices: {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                    },
                  ),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: horizontalImages,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text('Vertical', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 8),
              Column(children: verticalImages),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
