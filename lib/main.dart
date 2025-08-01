// ignore_for_file: camel_case_types

// import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const myHomepage());
  }
}

class myHomepage extends StatefulWidget {
  const myHomepage({super.key});

  @override
  State<myHomepage> createState() => _myHomepageState();
}

class _myHomepageState extends State<myHomepage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  // ignore: unused_field
  String _name = '';
  // ignore: unused_field
  String _email = '';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  // ignore: override_on_non_overriding_member
  void _submit() {
    setState(() {
      _name = _nameController.text;
      _email = _emailController.text;
      if (_name.isEmpty || _email.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill in all fields')),
        );
      } if (!_email.contains('@')) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter a valid email')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Form submitted successfully')),
        );
      }
      print('Name: $_name');
      print('Email: $_email');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TaskLearn App')),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                icon: Icon(Icons.pets),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                icon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text('Submit')),
            const SizedBox(height: 20),
            Text('Name: $_name'),
            Text('Email: $_email'),
          ],
        ),
      ),
    );
  }
}




















// class tasklearn extends StatefulWidget {
//   const tasklearn({super.key});

//   @override
//   State<tasklearn> createState() => _MyWidgetState();
// }

// class _MyWidgetState extends State<tasklearn> {
//   // ignore: non_constant_identifier_names
//   String get $_title => 'chakupewa';
//   // ignore: unused_field
//   @override
//   Widget build(BuildContext context) {
//     // ignore: no_leading_underscores_for_local_identifiers
//     // const _title = 'TaskLearn App';
//     final Counter _counter = Counter();
//     return MaterialApp(
//       home: DefaultTabController(
//         length: 3, // Number of tabs
//         child: Scaffold(
//           appBar: AppBar(
//             bottom: TabBar(
//               tabs: [
//                 Tab(text: 'Tab 1'),
//                 Tab(text: 'Tab 2'),
//                 Tab(text: 'Tab 3'),
//               ],
//             ),
//           ),
//           body: TabBarView(
//             children: [
//               // Tab 1 content
//               Center(
//                 child: SizedBox(
//                   width: 320,
//                   child: Form(
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         SizedBox(
//                           height: 50,
//                           child: TextFormField(
//                             decoration: const InputDecoration(
//                               labelText: 'Name',
//                               icon: Icon(Icons.pets),
//                               border: OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 70),
//                         SizedBox(
//                           height: 50,
//                           child: TextFormField(
//                             decoration: const InputDecoration(
//                               labelText: 'Email',
//                               icon: Icon(Icons.email),
//                               border: OutlineInputBorder(),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 70),
//                         SizedBox(
//                           height: 30,
//                           child: ElevatedButton(
//                             onPressed: () {
//                               Text($_title);
//                               _counter.increment();
                             
//                             },
//                             child: const Text('Submit'),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               // Tab 2 content
//               Center(child: Text('Tab 2 Content')),
//               // Tab 3 content
//               Center(child: Text('Tab 3 Content')),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class Counter {
//   int count = 0;

//   void increment() {
//     print('Counter incremented: ${count + 1}');
//     count++;
//   }

//   void decrement() {
//     count--;
//   }
// }

