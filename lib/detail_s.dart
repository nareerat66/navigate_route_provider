import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data_provider.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  static String routeName = '/detail';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DataProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Item id: ${provider.itemId}"),
            Text("Detail: ${provider.message}"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // ✅ อัปเดตค่าก่อนกลับ
                context.read<DataProvider>().setData(
                      provider.itemId,
                      "this is data from detail page",
                    );
                Navigator.pop(context);
              },
              child: const Text("Go back"),
            ),
          ],
        ),
      ),
    );
  }
}
