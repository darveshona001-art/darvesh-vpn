import 'package:flutter/material.dart';

void main() {
  runApp(const DarveshVPN());
}

class DarveshVPN extends StatelessWidget {
  const DarveshVPN({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const VPNHome(),
    );
  }
}

class VPNHome extends StatefulWidget {
  const VPNHome({super.key});

  @override
  State<VPNHome> createState() => _VPNHomeState();
}

class _VPNHomeState extends State<VPNHome> {
  bool connected = false;

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFFFC928);

    return Scaffold(
      backgroundColor: const Color(0xFF080808),
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          'DARVESH VPN',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shield,
              color: gold,
              size: 90,
            ),
            const SizedBox(height: 25),
            const Text(
              'YOUR PRIVACY. YOUR FREEDOM.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 45),
            GestureDetector(
              onTap: () {
                setState(() {
                  connected = !connected;
                });
              },
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: gold, width: 4),
                ),
                child: Center(
                  child: Text(
                    connected ? 'CONNECTED' : 'CONNECT',
                    style: const TextStyle(
                      color: gold,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              connected ? 'Demo mode' : 'Disconnected',
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 45),
            const Text(
              'DARVESH PREMIUM',
              style: TextStyle(
                color: gold,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
