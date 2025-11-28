import 'package:flutter/material.dart';
import 'package:keranjang/model_keranjang.dart';
import 'package:provider/provider.dart';

class Halamankeranjang extends StatelessWidget {
  const Halamankeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang Anda"),
        backgroundColor: const Color.fromARGB(255, 107, 33, 100),
      ),

      body: Consumer<ModelKeranjang>(
        builder: (context, keranjang, child) {
          if (keranjang.items.isEmpty) {
            return Center(
              child: Text(
                "Keranjang masih kosong",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: keranjang.items.length,
            itemBuilder: (context, index) {
              final item = keranjang.items[index];

              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  title: Text(
                    item.nama,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),

                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      Provider.of<ModelKeranjang>(
                        context,
                        listen: false,
                      ).remove(item);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
