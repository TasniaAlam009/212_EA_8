import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const Text('Digital ID Card'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Card(
              elevation: 3,
              color: Colors.purple.shade50, // soft tint like the screenshot
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header section: avatar + name + dept
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                    child: Column(
                      children: [
                        // Double-ring CircleAvatar (with safe fallback to icon)
                        CircleAvatar(
                          radius: 48,
                          backgroundColor: Colors.white, // outer ring
                          child: CircleAvatar(
                            radius: 42,
                            backgroundColor: Colors.deepOrangeAccent, // inner bg
                            child: ClipOval(
                              child: Image.asset(
                                'assets/Avatar.png',
                                width: 84,
                                height: 84,
                                fit: BoxFit.cover,
                                // If asset not found, show icon instead
                                errorBuilder: (context, _, __) => const Icon(
                                  Icons.person,
                                  size: 48,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Tasnia Alam',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Batch: 61st, Department of CSE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Divider(height: 1, thickness: 1),

                  // Details section: ID / Email / Phone
                  const ListTile(
                    leading: Icon(Icons.badge_outlined, color: Colors.black54),
                    title: Text('ID: 0182310012101212'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.email_outlined, color: Colors.black54),
                    title: Text('Email: tasniaalam009@gmail.com'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.phone_outlined, color: Colors.black54),
                    title: Text('Phone: +8801700000000'),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}