import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_list/models/categories.dart';
import 'package:shopping_list/models/category.dart';
import 'package:shopping_list/models/grocery_item.dart';

class NewItem extends StatefulWidget {
  const NewItem({super.key});

  @override
  State<NewItem> createState() => _NewItemState();
}

class _NewItemState extends State<NewItem> {
  final key =GlobalKey<FormState>();
  var _enteredName = '';
  var _enteredQuantity = 1;
  var _selectedCategory = categories[Categories.vegitables]!;
  var _isSending = false;
    
  void _saveItems() async{
    if(key.currentState!.validate()){
        key.currentState!.save();

           setState(() {
             _isSending = true;
           });
           final url = Uri.https('flutter-learning-30e2d-default-rtdb.firebaseio.com', 'shopping-list.json');
   
final response = await http.post(  
      url, 
      headers: {
        'Content-Type': 'application/json',
      }, 
      body:json.encode(
        {
          'name':_enteredName,
          'quantity': _enteredQuantity,
          'category': _selectedCategory.title
        }
      )
      );
       final resData = json.decode(response.body);
        if(!context.mounted){
            return;
        }
        Navigator.of(context).pop(GroceryItem(id: resData['name'], name: _enteredName, quantity: _enteredQuantity, category: _selectedCategory));
        print(_enteredName);
        print(_enteredQuantity);
        print(_selectedCategory);
          
        }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add a new Item"),
      ),
      body: Padding(

        padding: EdgeInsets.all(12),
        child: Form(
          key: key,
          child: Column(
            children: [
              TextFormField(
                maxLength: 50,
                decoration: InputDecoration(
                  label: Text("name"),

                ),
                onSaved: (value){
                    _enteredName = value!;
                },
                validator: (value){
                  if(value == null || value.isEmpty || value.trim().length==1 || value.trim().length>50){
                    return "Error Message";
                  }
                  return null;
                },
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        label: Text("Quantity"),
                      ),
                      validator: (value){
                        if(value == null || value.isEmpty || int.tryParse(value) == null || int.tryParse(value)!<=0){
                          return "Must be a valid positive  number";
                        }
                        return null;
                      },
                      initialValue: _enteredQuantity.toString(),
                      onSaved: (value){
                        _enteredQuantity = int.parse(value!);
                      },
                    ),
                  ),
                  SizedBox(width: 8,),
                  Expanded(
                    child: DropdownButtonFormField(
                      value: _selectedCategory,
                      items: [
                      for (final category in categories.entries)
                        DropdownMenuItem(
                        value: category.value,  
                        child: Row(
                          children: [
                            Container(
                              width: 16,
                              height: 16,
                              color: category.value.color,
                            ),
                            SizedBox(width: 16,),
                            Text(category.value.title)
                          ],
                        )
                        )
                    ]
                    
                    , 
                    onChanged: (value){
                      setState(() {
                        _selectedCategory = value!;
                      });
                    }
                    ),
                  )
                ],
              ),
              SizedBox(width: 12,),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: _isSending?null : (){key.currentState!.reset();}, 
                  child: Text("Reset")),
                  ElevatedButton(onPressed: _isSending ? null : _saveItems, 
                    child: _isSending ? SizedBox(height: 16, width: 16, child: CircularProgressIndicator(),) : Text("Add Item"))
                ],
              )
            ],
          )
          )
      ),
    );
  }
}