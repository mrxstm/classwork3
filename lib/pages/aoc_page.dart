import 'package:material_ui/material_ui.dart';

class AocPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AocPage> createState() => _AreaOfCircleState();
}

class _AreaOfCircleState extends State<AocPage> {
  
  final TextEditingController radiusController = TextEditingController();

  double result = 0;
  double pi = 3.14;

  final _gap = SizedBox(
    height: 8,
  );

  final _globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: radiusController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter radius",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter radius ";
                    }
                    return null;
                  },
                ),
                _gap,
               
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if(_globalKey.currentState!.validate()) {
                        final radius = double.parse(radiusController.text);
                            
                        setState(() {
                          result = pi * radius * radius;
                        });
                      }
                    },
                    child: Text("calculate area of clircle"),
                  ),
                ),
                Text(
                  "Result : $result",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}