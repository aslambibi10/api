import 'dart:async';
import 'dart:convert';

import 'package:app_a/model/movies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart'as http;


//***************************
//TextField se text get karny k liye controller use kaarengy
//phly variable banau

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}class _SearchScreenState extends State<SearchScreen> {

  //******************************************************************************8
// controller for textField
  TextEditingController searchingC = TextEditingController();


  //Strem k liye yahan chezein banayi ha--> initstate b zarori ha is k liye
  late Stream stream;
  late StreamController streamController;
  //yaham py vo class ka object call karo jes me search karna ha yahan is me Movie ha dekho widget
  Movies? movieSearch;

  // yh stream k liye bnya gaia ha..
  @override
  void initState() {
    // TODO: implement initState
    streamController = StreamController();
    stream = streamController.stream;
    streamController.add('Empty');
    super.initState();
  }


  //************ Function for seach button else statment

  searchit({required String searchText}) async {//isko ham else se call karengy

    streamController.add('Loading');

    // abhi ma is page me movie search kar rahi hn na is liye yh url dhal rah hn

    String url = 'https://www.omdbapi.com/?t=$searchText&plot=full&apikey=';
    http.Response response = await http.get(Uri.parse(url));
    if(response.statusCode==200){
      //response store into jsonMov variable
      var jsonMov = jsonDecode(response.body);
      // responce convert
      movieSearch = Movies.fromJson(jsonMov);
      if(movieSearch!.response== 'True'){
        streamController.add(movieSearch);
      }else{
        streamController.add('Not found');
      }
    }else{
     streamController.add('Error');
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Find'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
          
          
          
              //yhan controller se text get kia jata ha
              //use it ---> you know******************
          
          
              TextField(
                controller: searchingC,
                decoration: const InputDecoration(
                  labelText: 'Search' ,
                  hintText: 'Type by name',
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  )
                ),
              ),
          
          
          
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // use it toooooooooooooooooooooooooooooooooo
          
                  ElevatedButton.icon(onPressed: (){
                    String searchWord = searchingC.text.trim();
                    if (searchWord.isEmpty){
                      //show toast
                      Fluttertoast.showToast(msg: 'write something');
                    }else{
                     // chiz ko earch krny k liye ham function banayengy uper^^^
                      // call kar function ko
          
                      searchit(searchText: searchWord);//kia call
          
          
                    }
                  },
                    icon:const Icon(Icons.search), label:const Text('Search'),style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                  ),),
          
          
                  const Gap(20),
          
          
                  ElevatedButton.icon(onPressed: (){}, icon:const Icon(Icons.clear), label:const Text('Clear'),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        )
                    ),
          
                  ),
                ],
              ),
              StreamBuilder(stream: stream, builder: (context, snapshot){
                if (snapshot.data=='Empty'){
                  return const Center(child: Text('type movie name'),);
                }
                if(snapshot.data=='Loading'){
                  return const Center(child: SpinKitCircle(color: Colors.grey,));
                }
                if (snapshot.data == 'Not found'){
                  return const Center(child: Text('Movie Not found'),);
                }
                Movies movie = snapshot.data as Movies;
                return Image.network(movie.poster!,width: 300,height: 400,);
              }),
            ],
          ),
        ),
      ),

    );
  }
}
//stream

// is a continuous flow of data, or a sequence of objects--> like data not oading, found not found , eroor
// and so on

//streamController -->controll stream
// streamBuildr-->user interface ko banany k liye use hoty ha..>it is widget
//yh futureBuilder ki trah hota ha but isme ham 4 5 state hoty jo futureBuilder mn nhi hoty


