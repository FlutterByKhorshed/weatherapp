import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState () {
    super.initState();
    getCurrentWeather();

  }
  Future getCurrentWeather () async{
    String cityName = 'London';
    final res = await
    http.get(
    Uri.parse(
      'http://api.openweathermap.org/data/2.5/weather?q=$cityName,uk&APPID=bdde398b4dab887ce7b7a1246b996bd3'
      ),
    );
    print(res.body);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
      
        title: Text("Weather App ",style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold,),),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            print("refresh");
          }, icon: Icon(Icons.refresh))
        ],
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: 
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text('300.56°F',style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold),),
                            const SizedBox(height: 16,),
                            Icon(Icons.cloud,
                            size: 64,),
                             const SizedBox(height: 16,),
                            Text('Rain',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
                          ],
                          
                          
                        ),
                      ),
                    ),
                  ),
                  
                  
                ),
              ),
              
            ),
            const SizedBox(height: 16,),
              const Text("Weather Forcast", style:TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 16,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Card(
                      elevation: 10,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text('09:00',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 10,),
                            Text('301.00',style: TextStyle(fontSize: 16,),),
                            
                          ],
                        ),
                      ),
                    ),
                    Card(
                      elevation: 10,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text('09:00',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 10,),
                            Text('301.00',style: TextStyle(fontSize: 16,),),
                            
                          ],
                        ),
                      ),
                    ),
                    Card(
                      elevation: 10,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text('09:00',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 10,),
                            Text('301.00',style: TextStyle(fontSize: 16,),),
                            
                          ],
                        ),
                      ),
                    ),
                    Card(
                      elevation: 10,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text('09:00',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 10,),
                            Text('301.00',style: TextStyle(fontSize: 16,),),
                            
                          ],
                        ),
                      ),
                    ),
                    Card(
                      elevation: 10,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text('09:00',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 10,),
                            Text('301.00',style: TextStyle(fontSize: 16,),),
                            
                          ],
                        ),
                      ),
                    ),
                    Card(
                      elevation: 10,
                      child: Container(
                        width: 100,
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text('09:00',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                            SizedBox(height: 10,),
                            Icon(Icons.cloud, size: 32,),
                            SizedBox(height: 10,),
                            Text('301.00',style: TextStyle(fontSize: 16,),),
                            
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16,),
              const Text("Additional Information", style:TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 16,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Icon(Icons.water_drop, size: 32,),
                      SizedBox(height: 10,),
                      Text('Humidity',style: TextStyle(fontSize: 18),),
                      SizedBox(height: 10,),
                      Text('99',style: TextStyle(fontSize: 18),),
                    ],
                    
                  ),
                  Column(
                    children: [
                      Icon(Icons.air, size: 32,),
                      SizedBox(height: 10,),
                      Text('Wind Speed',style: TextStyle(fontSize: 18),),
                      SizedBox(height: 10,),
                      Text('9.1',style: TextStyle(fontSize: 18),),
                    ],
                    
                  ),
                  
                  Column(
                    children: [
                      Icon(Icons.cyclone, size: 32,),
                      SizedBox(height: 10,),
                      Text('Pressure',style: TextStyle(fontSize: 18),),
                      SizedBox(height: 10,),
                      Text('1000',style: TextStyle(fontSize: 18),),
                    ],
                    
                  ),
                  
                  
                 
                ],
              )
          ],),
      ),
    );
  }
}