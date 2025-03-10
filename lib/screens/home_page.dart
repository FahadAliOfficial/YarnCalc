import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String systemType = 'Direct';
  String yarnCountSystem = 'Tex';
  String fiberType = 'Cotton';
  double weight = 0.0;
  double length = 0.0;
  double result = 0.0;

  final TextEditingController weightController = TextEditingController();
  final TextEditingController lengthController = TextEditingController();
  final TextEditingController reverseController = TextEditingController();

  void calculateYarnCount() {
    setState(() {
      if (systemType == 'Direct') {
        result = (weight / length) * 1000; // Example formula
      } else {
        result = (length / weight) * 1000; // Example formula
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Yarn Count System')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // System Toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('System Type:'),
                DropdownButton<String>(
                  value: systemType,
                  items:
                      ['Direct', 'Indirect'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      systemType = newValue!;
                    });
                  },
                ),
              ],
            ),

            // Yarn Count System
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Yarn Count System:'),
                DropdownButton<String>(
                  value: yarnCountSystem,
                  items:
                      ['Tex', 'Denier', 'Nm', 'Ne'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      yarnCountSystem = newValue!;
                    });
                  },
                ),
              ],
            ),

            // Fiber Type
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Fiber Type:'),
                DropdownButton<String>(
                  value: fiberType,
                  items:
                      ['Cotton', 'Wool', 'Silk', 'Polyester'].map((
                        String value,
                      ) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      fiberType = newValue!;
                    });
                  },
                ),
              ],
            ),

            // Input Fields
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Enter Weight'),
            ),
            TextField(
              controller: lengthController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Enter Length'),
            ),

            SizedBox(height: 20),

            // Calculate Button
            ElevatedButton(
              onPressed: calculateYarnCount,
              child: Text('Calculate'),
            ),

            SizedBox(height: 20),

            // Result Display
            Text(
              'Yarn Count: $result',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            // Reverse Calculation Mode
            TextField(
              controller: reverseController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Enter Desired Count'),
            ),

            ElevatedButton(
              onPressed: () {
                // Logic for reverse calculation
              },
              child: Text('Reverse Calculate'),
            ),

            SizedBox(height: 20),

            // Formula Reference Section
            ExpansionTile(
              title: Text('Formula Reference'),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Direct System: Count = (Weight / Length) * 1000\n'
                    'Indirect System: Count = (Length / Weight) * 1000\n',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// import 'package:flutter/material.dart';

// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   String selectedSystem = 'Direct';
//   String selectedFiber = 'Cotton';
//   String selectedYarnCount = 'Tex';
//   final TextEditingController _weightController = TextEditingController();
//   final TextEditingController _lengthController = TextEditingController();
//   // final TextEditingController _desiredCountController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GestureDetector(
//         onTap: () {
//           FocusScope.of(context).unfocus();
//         },
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(26.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 60),
//                 const Text(
//                   'Yarn Count Calculator',
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text('Select System'),
//                 DropdownButtonFormField<String>(
//                   value: selectedSystem,
//                   onChanged: (value) {
//                     setState(() {
//                       selectedSystem = value!;
//                     });
//                   },
//                   items:
//                       ['Direct', 'Indirect']
//                           .map(
//                             (system) => DropdownMenuItem(
//                               value: system,
//                               child: Text(system),
//                             ),
//                           )
//                           .toList(),
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text('Select Fiber Type'),
//                 DropdownButtonFormField<String>(
//                   value: selectedFiber,
//                   onChanged: (value) {
//                     setState(() {
//                       selectedFiber = value!;
//                     });
//                   },
//                   items:
//                       ['Cotton', 'Wool', 'Silk', 'Polyester']
//                           .map(
//                             (fiber) => DropdownMenuItem(
//                               value: fiber,
//                               child: Text(fiber),
//                             ),
//                           )
//                           .toList(),
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text('Weight'),
//                 TextField(
//                   controller: _weightController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text('Length'),
//                 TextField(
//                   controller: _lengthController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text('Select Yarn Count System'),
//                 DropdownButtonFormField<String>(
//                   value: selectedYarnCount,
//                   onChanged: (value) {
//                     setState(() {
//                       selectedYarnCount = value!;
//                     });
//                   },
//                   items:
//                       ['Tex', 'Denier', 'Nm']
//                           .map(
//                             (count) => DropdownMenuItem(
//                               value: count,
//                               child: Text(count),
//                             ),
//                           )
//                           .toList(),
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10.0),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10.0),
//                       ),
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                     ),
//                     child: const Text(
//                       'Calculate',
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text(
//                   'Formula Reference:',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 const Text('Tex = (Weight in grams / Length in meters) × 1000'),
//                 const Text(
//                   'Denier = (Weight in grams / Length in meters) × 9000',
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
