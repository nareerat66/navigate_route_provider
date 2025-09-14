import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'detail_s.dart';
import 'data_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static String routeName = '/';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DataProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Home Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(provider.itemId.isEmpty
                ? "ยังไม่มีข้อมูล"
                : "Item id: ${provider.itemId}"),
            Text(provider.message.isEmpty
                ? "ยังไม่มีข้อความ"
                : "Detail: ${provider.message}"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // ✅ set ค่าไปที่ provider ก่อนเปลี่ยนหน้า
                context.read<DataProvider>().setData(
                      "item1",
                      "this is data from home page",
                    );
                Navigator.pushNamed(context, DetailScreen.routeName);
              },
              child: const Text("Go to Detail"),
            ),
          ],
        ),
      ),
    );
  }
}
