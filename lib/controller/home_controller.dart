

import 'dart:convert';
import 'dart:typed_data';

import 'package:bg_remover/constants/api_url.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart'as http;

class HomeController {
  final ImagePicker? _imagePicker = ImagePicker();


  //function to pick image from  gallery
  Future<Uint8List?> pickImaage()async{
   try{
     XFile? image =  await _imagePicker!.pickImage(source: ImageSource.gallery);
     if(image==null){
       return null;
     }

     Uint8List imageBytes= await   image.readAsBytes();
     return imageBytes;

   }catch(e){
        return null;
        debugPrint(e.toString());
   }

  }

  //function to remove background
  Future<Uint8List?> removebg(Uint8List imageBytes)async{
    try {

      String base64 = base64Encode(imageBytes);

    Uri uri = Uri.parse(MyApis.removeBgApi);
    Response response = await post(
      uri,
       headers: {
        'X-API-KEY':MyApis.apiKey
       },
       body: {
         "image_file_b64":base64
    }
    );

    if(response.statusCode ==200){
     Uint8List image = response.bodyBytes;
      return image;
    }else if(response.statusCode==400){
      debugPrint ("Invlid parameters or input file unprocessable");
      return null;
      }
    else if(response.statusCode==402){
      debugPrint ("Insufficient credits");
      return null;
    }else if(response.statusCode==403){
      debugPrint ("Authentication failed");
      return null;
    }else{
      debugPrint("Status Code is ${response.statusCode}");
        return null;
    }


    }catch(e){
      debugPrint(e.toString());
      return null;
    }
  }
}