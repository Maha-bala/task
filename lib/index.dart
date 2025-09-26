import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Index extends StatefulWidget {
  Map<String,dynamic> oneitem={};
  Index({super.key,required this.oneitem});

  @override
  State<Index> createState() => _IndexState();
}

class _IndexState extends State<Index> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [
              Text(widget.oneitem["id"].toString()),
            ],
          ),
          Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              image: DecorationImage(image: NetworkImage(widget.oneitem['avatar']),fit: BoxFit.fill),shape: BoxShape.circle
            ),
          ),
          Card(
            child: ListTile(
              title: Column(
                children: [
                  Text("Email:${widget.oneitem['email']}"),
                  Text("Firstname:${widget.oneitem['first_name']}"),
                  Text("Lastname:${widget.oneitem['last_name']}")
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
