import 'package:flutter/material.dart';
import 'package:fluttercrudsf/screens/add_page.dart';
import 'package:fluttercrudsf/services/api_service.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Produk"),
        centerTitle: true,
      ),
      body:RefreshIndicator(
        onRefresh: ()async{
          
        },
        child:
      FutureBuilder<List<Product>>(
        future: api.getProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text("Data Kosong"),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return ProductCard(
                product: snapshot.data![index],
              );
            },
          );
        },
      ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:()async{
          final hasil=await Navigator.push(
            context,MaterialPageRoute(
              builder:(_)=>const AddPage(),
            ),
          );
          if (hasil==true){
            setState(() {
              
            });
          }
        },
        child: const Icon(Icons.add),
      )
    );
  }
}