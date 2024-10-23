import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Trial extends StatefulWidget {
  const Trial({super.key});

  @override
  _TrialState createState() => _TrialState();
}

class _TrialState extends State<Trial> {

  var data ;
  Future<void> getUserApi ()async{
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));

    if(response.statusCode == 200){
      data = jsonDecode(response.body.toString());
    }else {

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Api Course'),
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getUserApi (),
              builder: (context , snapshot){

                if(snapshot.connectionState == ConnectionState.waiting){
                  return Text('Loading');
                }else {
                  return ListView.builder(
                    itemCount: data.length,
                      itemBuilder: (context, index){
                    return Column(
                      children: [
                        ReusbaleRow(title: 'name', value: data[index]['name'].toString(),),
                        ReusbaleRow(title: 'Username', value: data[index]['username'].toString(),),
                       
                    
                      ],
                    );
                  });
                }

              },
            ),
          )
        ],
      ),
    );
  }
}

class ReusbaleRow extends StatelessWidget {
  String title , value ;
  ReusbaleRow({super.key , required this.title , required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.cyan,
          
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            
            Column(
              children: [
                Text(title,style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),),
                Text(title),

              ],
            ),
            Text(value ),
        
          ],
        ),
      ),
    );
  }
}