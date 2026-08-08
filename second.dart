import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_) => Darke(), child: MyApp()));
}

class Darke extends ChangeNotifier {
  bool isdark = false;
  void darkness() {
    isdark = !isdark;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final darkprovider = Provider.of<Darke>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: darkprovider.isdark ? ThemeData.dark() : ThemeData.light(),
      home: Homepage(),
    );
  }
}

class Homepage extends StatefulWidget {
 const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final TextEditingController controller = TextEditingController();

  List<String> items = [];

  void addItem() {
    if (controller.text.isNotEmpty) {
      setState(() {
        items.add(controller.text);
      });
    }
  }

  void removeitem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final darkprovider = Provider.of<Darke>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('TO DO APPLICATION'),
        actions: [
          darkprovider.isdark ? Icon(Icons.dark_mode) : Icon(Icons.light_mode),
          Switch(
            value: darkprovider.isdark,
            onChanged: (newvalue) {
              darkprovider.darkness();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              flex: 80,
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsetsGeometry.all(8),
                    child: ListTile(
                      title: Text(items[index]),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color:Colors.grey,
                          width: 1
                        ),
                        borderRadius: BorderRadiusGeometry.circular(10)
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          removeitem(index);
                        },
                        icon: Icon(Icons.delete),
                      ),
                      
                    ),
                  );
                
                },
              ),
            ),
            Expanded(
              flex: 20,
              child: Row(
                children: [
                  Expanded(
                    flex: 90,
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hint:Text( '  write something', style: TextStyle(fontSize: 20),)
                      ),
                    
                    ),
                  ),
                   IconButton(
                      onPressed: () {
                        setState(() {
                          addItem();
                        });
                      },
                      icon: Icon(Icons.add),
                    ),
                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
