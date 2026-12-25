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
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const RadialGradient(
          center: Alignment(-0.85, 0.2),
          radius: 1.8,
          colors: [Color(0xFF3E3D52), Color(0xFF21222E), Color(0xFF1D1E28)],
          stops: [0.0, 0.35, 1.0],
        ),
      ),
      child: TextField(
        controller: searchcontroller,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.white, fontSize: 17),
        cursorColor: Colors.white70,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: 16, right: 10),
            child: Icon(Icons.search, color: Color(0xFFD8D9E2), size: 26),
          ),
          prefixIconConstraints: BoxConstraints(minWidth: 48, minHeight: 48),
          hintText: 'Search for products...',
          hintStyle: TextStyle(
            color: Color(0xFFA0A1AD),
            fontSize: 17,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
