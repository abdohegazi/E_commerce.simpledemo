import 'package:e_commerce_ui_demo/models/productsModel.dart';
import 'package:e_commerce_ui_demo/services/apiservice.dart';
import 'package:e_commerce_ui_demo/wedgits/list_scroll_products.dart';
import 'package:e_commerce_ui_demo/wedgits/search_product.dart';
import 'package:material_ui/material_ui.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  final searchcontroller = TextEditingController();
  late Future<List<ProductModel>> productslist;

  @override
  void initState() {
    super.initState();
    productslist = ApiService().fetchproducts();
  }

  void retryfech() {
    setState(() {
      productslist = ApiService().fetchproducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.shopping_bag, size: 50, color: Colors.purple[900]),
                  Expanded(
                    child: Text(
                      ' shoply',
                      style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple[900],
                      ),
                    ),
                  ),
                  IconButton(
                    color: Colors.purple[900],
                    onPressed: () {},
                    icon: Icon(Icons.search, color: Colors.white, size: 50),
                  ),
                ],
              ),
              SearchProduct(
                searchcontroller: searchcontroller,
                onChanged: (search) {
                  String query = search.trim().toLowerCase();
                  setState(() {
                    productslist = ApiService().searchproducts(query);
                  });
                },
              ),
              Expanded(
                child: ListScrollProducts(
                  productslist: productslist,
                  onrefresh: retryfech,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
