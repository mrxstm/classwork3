import 'package:classwork3/pages/output_page.dart';
import 'package:material_ui/material_ui.dart';

class StdDetailsPage extends StatefulWidget {
  const new({super.key});

  @override
  State<StdDetailsPage> createState() => _StdDetailsPageState();
}

class _StdDetailsPageState extends State<StdDetailsPage> {
  final TextEditingController firstNameController = TextEditingController();

  final TextEditingController lastNameController = TextEditingController();

  String? gender;
  String? department;

  final _gap = SizedBox(height: 10);

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    super.dispose();
  }

  String selectedGender = 'Male';
  String? selectedDepartment;
  List<String> departments = ['Computing', 'AI', 'Cyber Security'];

  void displayDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OutputPage(
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
          gender: selectedGender,
          department: selectedDepartment ?? 'Not Selected',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Form(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              TextFormField(
                controller: firstNameController,
                decoration: InputDecoration(
                  labelText: "Enter first name",
                  border: OutlineInputBorder(),
                ),
              ),

              _gap,

              TextFormField(
                controller: lastNameController,
                decoration: InputDecoration(
                  labelText: "Enter last name",
                  border: OutlineInputBorder(),
                ),
              ),

              _gap,

              Column(
                children: [
                  RadioListTile<String>(
                    title: const Text("Male"),
                    value: 'Male',
                    groupValue: selectedGender,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value!;
                      });
                    },
                  ),

                  RadioListTile(
                    title: const Text('Female'),
                    value: 'Female',
                    groupValue: selectedGender,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value!;
                      });
                    },
                  ),

                  RadioListTile(
                    title: const Text('Other'),
                    value: 'Other',
                    groupValue: selectedGender,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value!;
                      });
                    },
                  ),
                ],
              ),

              _gap,

              DropdownButton<String>(
                hint: const Text('Select Department'),
                value: selectedDepartment,
                items: departments.map((department) {
                  return DropdownMenuItem<String>(
                    value: department,
                    child: Text(department),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedDepartment = value;
                  });
                },
              ),

              Text('Selected Department : ${selectedDepartment ?? "None"}'),

              _gap,
              _gap,
              _gap,
              _gap,

              ElevatedButton(
                onPressed: displayDetails,
                child: Text("Display Details"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
