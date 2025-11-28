import 'package:flutter/material.dart';
import 'package:keranjang/halamanKeranjang.dart';
import 'package:keranjang/model_keranjang.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ModelKeranjang(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Demo Provider",
      debugShowCheckedModeBanner: false,
      home: HalamanProduk(),
    );
  }
}

class HalamanProduk extends StatelessWidget {
  const HalamanProduk({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Produk> products = [
      Produk("HP"),
      Produk("Mouse"),
      Produk("Keyboard"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk"),
        backgroundColor: Colors.amberAccent,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 30),
            child: Consumer<ModelKeranjang>(
              builder: (context, value, child) {
                return Badge(
                  label: Text('${value.totalItems}'),
                  isLabelVisible: value.totalItems > 0,
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Halamankeranjang(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final produk = products[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                produk.nama,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              trailing: IconButton(
                icon: Icon(Icons.add_shopping_cart),   // ← WAJIB ADA
                onPressed: () {
                  Provider.of<ModelKeranjang>(
                    context,
                    listen: false,
                  ).add(produk);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${produk.nama} ditambahkan!"),
                      duration: Duration(milliseconds: 800),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
