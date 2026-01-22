import 'package:flutter/material.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:vitasafe/splashscreen.dart';

class IPAddressPage extends StatefulWidget {
  const IPAddressPage({super.key});

  @override
  _IPAddressPageState createState() => _IPAddressPageState();
}

class _IPAddressPageState extends State<IPAddressPage> {
  TextEditingController ipController = TextEditingController();
  // String baseurl = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter IP Address'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Server IP Address',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: ipController,
              decoration: InputDecoration(
                hintText: 'Example: 192.168.1.100',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: const Icon(Icons.computer),
                filled: true,
                fillColor: Colors.grey[50],
              ),
              // keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  baseurl = 'http://$value';
                });
              },
            ),
            const SizedBox(height: 15),
            Text(
              'Current Base URL: ${baseurl.isEmpty ? 'Not set' : baseurl}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Handle IP address submission
                  _showConfirmationDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Save IP Address',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  // Clear the IP address
                  _clearIPAddress();
                },
                child: const Text(
                  'Clear',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm IP Address'),
        content: Text('Set IP address to: $baseurl'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _saveIPAddress();
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _saveIPAddress() {
    // Here you would typically save the IP address to shared preferences or make an API call
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('IP Address saved: $baseurl'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
     
    );
     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SplashScreen(),));
    
    // Optional: Navigate back or to another screen
    // Navigator.pop(context);
  }

  void _clearIPAddress() {
    setState(() {
      ipController.clear();
      baseurl = '';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('IP Address cleared'),
        backgroundColor: Colors.orange,
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  void dispose() {
    ipController.dispose();
    super.dispose();
  }
}