import 'package:e_commerce_ui_demo/models/productsModel.dart';
import 'package:e_commerce_ui_demo/veiws/productdetails_veiw.dart';
import 'package:e_commerce_ui_demo/wedgits/product_card.dart';
import 'package:material_ui/material_ui.dart';

class ListScrollProducts extends StatelessWidget {
  const ListScrollProducts({
    super.key,
    required this.productslist,
    required this.onrefresh,
  });

  final Future<List<ProductModel>> productslist;
  final void Function() onrefresh;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: productslist,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: Colors.purple[900]),
          );
        }
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${snapshot.error}',
                  style: TextStyle(color: Colors.red),
                ),
                SizedBox(height: 10),
                ElevatedButton(onPressed: onrefresh, child: Text('Retry')),
              ],
            ),
          );
        }
        final products = snapshot.data ?? [];
        if (products.isEmpty) {
          return Center(
            child: Text(
              'No products available',
              style: TextStyle(color: Colors.grey),
            ),
          );
        }
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 320,
            crossAxisSpacing: 0,
            mainAxisSpacing: 0,
          ),
          padding: EdgeInsets.all(8.0),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return InkWell(
              child: ProductCard(oneProduct: product),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailsView(
                      oneproduct: product,
                      onfavorite: () => {},
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
