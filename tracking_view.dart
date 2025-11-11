import 'package:flutter/material.dart';

class TrackingView extends StatelessWidget {
  final String orderId;
  const TrackingView({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تتبع الطلب #$orderId')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(leading: Icon(Icons.check_circle), title: Text('تم استلام الطلب')),
          ListTile(leading: Icon(Icons.local_cafe), title: Text('جاري التحضير')),
          ListTile(leading: Icon(Icons.delivery_dining), title: Text('في الطريق')),
        ],
      ),
    );
  }
}