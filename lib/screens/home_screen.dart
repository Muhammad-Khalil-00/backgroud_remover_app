

import 'dart:typed_data';

import 'package:bg_remover/constants/images.dart';
import 'package:bg_remover/controller/home_controller.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Uint8List? resultimage;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    //create object for home controller screen
    HomeController controller = HomeController();

    return Scaffold(
      appBar: AppBar(
        title: Text("Background Remover"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //Test Image
            isLoading ==true?
                CircularProgressIndicator():
            resultimage ==null
            ?
            Image.asset(MyImages.testImage)
            :
                Image.memory(resultimage!),
             SizedBox(height: 16,),
              //pick image button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: ()async{

                isLoading = true;
                 Uint8List? imageBytes = await controller.pickImaage();
                 if(imageBytes == null){
                 setState(() {
                   isLoading = false;
                 });

                   return ;
                 }
                resultimage = await controller.removebg(imageBytes);
                 setState(() {
                    isLoading = false;
                 });
              },
                  child: Text("Pick Image")),
            )
          ],
        ),
      ),
    );
  }
}
