import 'package:material_ui/material_ui.dart';

class SearchProduct extends StatelessWidget {
  const SearchProduct({
    super.key,
    required this.searchcontroller,
    required this.onChanged,
  });

  final TextEditingController searchcontroller;
  final void Function(String) onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        fillColor: Colors.black,
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        hint: Text(
          'search name of product...',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      controller: searchcontroller,
      onChanged: onChanged,
    );
  }
}
