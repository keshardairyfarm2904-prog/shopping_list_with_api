import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_list/data/dummy_data.dart';
import 'package:shopping_list/models/categories.dart';
import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/widgets/new_item.dart';

class GroceryList extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _GroceryListState();
  }
}

class _GroceryListState extends State<GroceryList>{

   List<GroceryItem> _groceryItems = [];

    var _isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadItems();
  }


  void _loadItems() async{
    print("getting the list");
    var url;
    try{
       url = Uri.https('flutter-learning-30e2d-default-rtdb.firebaseio.com', 'shopping-list.json');
       final response = await http.get(url);
   final Map<String, dynamic> listData = json.decode(response.body);
    final List<GroceryItem> loadedItems = [];
   for(final  item in listData.entries){
    final category = categories.entries.firstWhere((e)=>e.value.title==item.value['category']).value;
      loadedItems.add(
        GroceryItem(id: item.key, name: item.value['name'], quantity: item.value['quantity'], category: category)
      );
   }

  setState(() {
    _groceryItems = loadedItems;
    print("see this ${_groceryItems[0].name}");
    _isLoading =  false;
  });
    }catch(e){
      print("error getting list ${e}");
    }
    
  }

  void  _addItemm() async{
    
    final newItem =  await Navigator.of(context).push<GroceryItem>(MaterialPageRoute(builder: (ctx)=> NewItem(),));
    if(newItem==null){
      return;
    }

    setState(() {
      _groceryItems.add(newItem);
    });
    // _loadItems();
  }

void _removeItem(GroceryItem item) async{
  final index = _groceryItems.indexOf(item);
  setState(() {
    _groceryItems.remove(item);
  });

  final url = Uri.https('flutter-learning-30e2d-default-rtdb.firebaseio.com', 'shopping-list/${item.id}.json');

  final response = await http.delete(url);
  if(response.statusCode>=400){
    
     setState(() {
    _groceryItems.insert(index, item);
  });
  }
  
}

  @override
  Widget build(BuildContext context) {
Widget content = const Center(child: Text("no items added yet"),);

    if(_isLoading){
      content = const Center(child: CircularProgressIndicator(),);
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text("your groceries"),
        actions: [
          IconButton(onPressed: _addItemm, icon: Icon(Icons.add), )
        ],
      ),
      // body: ListView.builder( 
      //   itemCount: _groceryItems.length,
      //   itemBuilder: (ctx, index)=>Dismissible(
      //     key: ValueKey(_groceryItems[index].id),
      //     onDismissed: (direction){
      //       _removeItem(_groceryItems[index]);
      //     },
      //     child: ListTile(
      //       title: Text(_groceryItems[index].name),
      //       leading: Container(
      //         width: 24,
      //         height: 24,
      //         color: _groceryItems[index].category.color,
      //       ),
      //       trailing: Text(_groceryItems[index].quantity.toString()),

      //           ),
      //   )),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
        columns: [
          DataColumn(label: Text("sr. no")),
          DataColumn(label: Text("name")),
          DataColumn(label: Text("category")),
          DataColumn(label: Text("quantity")),
          DataColumn(label: Text("delete"))
        ], 
        rows: _groceryItems.map((item) {
      return DataRow( 
        
        cells: [
        DataCell(Container(width: 24, height: 24, color: item.category.color)),
        DataCell(Text(item.name)),
        DataCell(Text(item.category.title)),
        DataCell(Text(item.quantity.toString())),
        DataCell(
          IconButton(icon: Icon(Icons.delete), onPressed: ()=>_removeItem(item), color: Colors.red,)
        ),
       
      ]);
    }).toList(),

        ),
      ),
    );
  }
}