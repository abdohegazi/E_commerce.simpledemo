// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:e_commerce_ui_demo/models/productsModel.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({
    super.key,
    required this.oneproduct,
    required this.onfavorite,
  });
  final ProductModel oneproduct;
  final void Function() onfavorite;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  oneproduct.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(150),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            iconSize: 35,
                            icon: Icon(Icons.arrow_back),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(150),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            iconSize: 35,
                            icon: Icon(Icons.favorite),
                            color: Colors.red,
                            onPressed: onfavorite,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Text(
              ' ${oneproduct.title}',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 25),
                  SizedBox(width: 8),
                  Text(
                    oneproduct.rating.toString(),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    '(${oneproduct.reviews.length} reviews)',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              " \$${oneproduct.price} ",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),
            Divider(
              color: Colors.grey,
              thickness: 1,
              endIndent: 20,
              indent: 20,
            ),

            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: Row(
                children: [
                  Icon(Icons.local_offer, color: Colors.white, size: 25),
                  const SizedBox(width: 40),
                  Text(
                    " Brand:      ${oneproduct.brand}",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 7),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: Row(
                children: [
                  Icon(
                    CupertinoIcons.cube_box_fill,
                    color: Colors.white,
                    size: 25,
                  ),
                  const SizedBox(width: 40),
                  Text(
                    (oneproduct.stock > 0)
                        ? " Stock:       In Stock"
                        : " Stock:       Out of Stock",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),
            Text(
              ' Description',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  oneproduct.description,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
