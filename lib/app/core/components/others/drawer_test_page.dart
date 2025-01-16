import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/overlay_drawer.dart';


class DrawerTestPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notification Page'),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                barrierColor: Colors.black.withOpacity(0.5), // Dimming effect
                barrierDismissible: true, // Close on background tap
                builder: (context) =>  OverlayDrawer(),
              );
            },
            icon: Icon(Icons.menu),
          ),
        ],
      ),
      body: Center(
        child: Text(
          'Notification Content',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
