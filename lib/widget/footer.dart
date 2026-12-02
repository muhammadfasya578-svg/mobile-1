import 'package:material_ui/material_ui.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  // ignore: non_constant_identifier_names
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const FlutterLogo(),
          SizedBox(width: 10),
          const Text('hello world',
            style: TextStyle(
              fontSize: 30,
              color: Colors.black,
            ),
          ),
          SizedBox(width: 20,),
          const Text('Flutter mengandung hak cipta 2026',
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey,
          ),
          )
        ],
      )
    );
  }
}
