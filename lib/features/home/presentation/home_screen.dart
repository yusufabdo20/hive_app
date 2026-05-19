import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(children: [
            Row(children: [
              Text("Add Task") ,
              IconButton(onPressed: (){

              }, icon: Icon(Icons.add))
            ],), 
            Expanded(
              child: ListView.builder(itemBuilder: (context, index){
                return Card (
                  child: ListTile(
                    leading: Checkbox(value: true, onChanged: (value) {}),
                    title: Text("Task $index"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(onPressed: (){}, icon: Icon(Icons.edit)),
                        IconButton(onPressed: (){}, icon: Icon(Icons.delete)),
                      ],
                    ),
                  ),
                ) ;
              }, itemCount: 10,),
            )
          ]),
        ),
      ),
    );
  }
}
