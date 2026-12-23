import 'package:material_ui/material_ui.dart';

class SiPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SiPage> createState() => _SiPageState();
}

class _SiPageState extends State<SiPage> {
  //Controller
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  double result = 0;

  final _gap = SizedBox(height: 8);

  //Key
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
                  controller: principalController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter principal",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter principal";
                    }
                    return null;
                  },
                ),
                _gap,
                TextFormField(
                  controller: rateController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter rate",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter rate";
                    }
                    return null;
                  },
                ),
                _gap,
                TextFormField(
                  controller: timeController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter time.",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter time";
                    }
                    return null;
                  },
                ),
                _gap,
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_globalKey.currentState!.validate()) {
                        final principal = double.parse(
                          principalController.text,
                        );
                        final rate = double.parse(rateController.text);
                        final time = double.parse(timeController.text);

                        setState(() {
                          result = (principal * time * rate) / 100;
                        });
                      }
                    },
                    child: Text("Calculate Simple Interest"),
                  ),
                ),
                _gap,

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
