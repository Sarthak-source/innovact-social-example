import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SharePopup extends StatefulWidget {
  @override
  _SharePopupState createState() => _SharePopupState();
}

class _SharePopupState extends State<SharePopup> {
  void _showInviteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                Image.network(
                  'https://example.com/coin-chest-image.png', // Replace with the actual image URL
                  height: 120,
                ),
                SizedBox(height: 16),
                Text(
                  'Invite friends,\nEarn +500 coins',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Refer your friends using a unique invite link and earn points on every successful invitation!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          'https://api.inovact.in/referral?e=...',
                          style: TextStyle(fontSize: 14, color: Colors.blue),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: 'https://api.inovact.in/referral?e=...'));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Link copied to clipboard")),
                          );
                        },
                        child: Text(
                          'Copy',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Invite Friends"),
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () => _showInviteDialog(context),
          ),
        ],
      ),
      body: Center(
        child: Text("Press the share icon to invite friends"),
      ),
    );
  }
}
