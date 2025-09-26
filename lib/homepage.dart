import 'dart:convert';
import 'package:apiii/index.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  @override
  void initState() {
    getall();
    super.initState();
  }

  List items=[];
  Map<String,dynamic> bodydata={};

  bool isLoading=false;
  bool iserror=false;

  Future<dynamic> getall() async{
    setState(() {
      isLoading=true;
    });
    try
        {
          var apiResponse = await http.get(
              Uri.parse("https://reqres.in/api/users?page=1"),
          headers: {"x-api-key":"reqres-free-v1"});
          if(apiResponse.statusCode == 200 || apiResponse.statusCode == 201)
          {
            bodydata=jsonDecode(apiResponse.body);
            items=bodydata['data'];
            return items;
            print(apiResponse.body);
          }
          else
            {
               print(apiResponse.body);
            }
          isLoading=false;
          iserror=false;
          setState(() {

          });

        }
        catch(e)
        {
          setState(() {

          });

          iserror=true;
          isLoading=false;
          throw Exception(e);
        }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: getall,
        child: isLoading ? LinearProgressIndicator() : iserror ? Text("Error Url") :
        ListView.builder(
            itemCount: items.length,
            itemBuilder: (context,index)
            {
              return ListTile(
                onTap: ()
                {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Index(oneitem: items[index])));
                },
                leading: Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: NetworkImage(items[index]['avatar']))
                  ),
                ),
                title: Column(
                  children: [
                    Text(items[index]['id'].toString()),
                    Text("Email:${items[index]['email']}"),
                    Text("firstname:${items[index]['first_name']}"),
                    Text("lastname:${items[index]['last_name']}")
                  ],
                ),
              );
            }),
          )
    );
  }
}
