


import 'package:classwork3/models/arithemetic_model.dart';
import 'package:classwork3/widget/my_button_widget.dart';
import 'package:classwork3/widget/my_textformfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class ArPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ArPage> createState() => _ArPageState();
}

class _ArPageState extends State<ArPage> {
  //variables declare
  //controller
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? result;

  final _gap = SizedBox(height: 8);

  //Operation calculation, + -
  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;

    final first = double.parse(firstController.text.trim());
    final second = double.parse(secondController.text.trim());

    //business logic lai chutaune
    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );

    final answer = arithmeticModel.calculate(operator);
    setState(() {
      if (answer == null) {
        result = operator == "/" ? "Cannot divide by 0 " : "Unknown Operator";
      } else {
        result = "$answer";
      }
    });
  }

  //key
  final _globalKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
          key: _globalKey,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //Designing the UI - component
                  //Reusable widgets
                  MyTextFormFieldWidget(
                    controller: firstController,
                    labelText: "Enter first number",
                    errorText: "Please enter first number",
                  ),
                  _gap,
                  MyTextFormFieldWidget(
                    controller: secondController,
                    labelText: "Enter second number",
                    errorText: "Please enter second number",
                  ),
                  _gap,
                  // MyTextFormFieldWidget(
                  //   controller: secondController,
                  //   labelText: "Enter password number",
                  //   errorText: "Please enter second number",
                  //   isObscure: true,
                  // ),
                  // _gap,
                  MyButtonWidget(text: "Add", onPressed: () => calculate('+')),
                  _gap,
                  MyButtonWidget(
                    text: "Subtract",
                    onPressed: () => calculate('-'),
                  ),
                  _gap,
                  MyButtonWidget(
                    text: "Multiply",
                    onPressed: () => calculate('*'),
                  ),
                  _gap,
                  MyButtonWidget(text: "Divide", onPressed: () => calculate('/')),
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