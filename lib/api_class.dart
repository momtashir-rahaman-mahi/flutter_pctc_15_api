import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

 class  api_lesson extends StatefulWidget
 {
   const  api_lesson({super.key});

  @override
  State<api_lesson> createState() => _api_lessonState();
}

class _api_lessonState extends State<api_lesson> {
   List users=[];
  bool isloading=false;
   Future<void>fatchUsers() async{
     setState(() {
     isloading=true;
     });
     final respose=await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
        setState(() {
          isloading=false;
        });

       if(respose.statusCode==200)
         {
           users=jsonDecode(respose.body);
         }
       else
         {
           throw Exception("Failed to load");
         }

     print("STASUS CODE----");
     print(respose.statusCode);
     print(respose.body);

   }
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fatchUsers();
  }
   @override
   Widget build(BuildContext context) {
     return Scaffold(
      // backgroundColor: Colors.cyanAccent,
       appBar: AppBar(
         title: Text("API Class",style: TextStyle(color: Colors.black,fontSize: 30),),
         backgroundColor: Colors.brown,
         centerTitle: true,
       ),
       body: isloading ? Center(
         child: CircularProgressIndicator(),
       ):
           ListView.builder(

           itemCount: users.length,
           itemBuilder: (context,index) {
             final user =users[index];
             return Card(
               margin: EdgeInsets.all(10),
               shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(40)
               ),
               child: ListTile(
                 leading: CircleAvatar(
                   backgroundColor: Colors.deepPurpleAccent,
                   child: Text(user["name"][0], style: TextStyle(color: Colors.white,
                       fontSize: 30,
                       fontWeight: FontWeight.bold),),
                 ),
                 title: Text(user["name"], style: TextStyle(color: Colors.black,
                     fontSize: 20,
                     fontWeight: FontWeight.bold),),
                 subtitle: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [

                     SizedBox(height: 4,),
                     Text('UserName: ${user['username']}',
                       style: TextStyle(color: Colors.grey.shade900),),
                     Text("Email: ${user['email']}",
                       style: TextStyle(color: Colors.grey.shade900),),
                     Text("Phone : ${user['phone']}",
                       style: TextStyle(color: Colors.grey.shade900),),
                     Text("Website:${user['website']}",
                       style: TextStyle(color: Colors.grey.shade900),),
                     Text("Address:${user['address']['geo']['lat']}",
                       style: TextStyle(color: Colors.grey.shade900),),
                   ],
                 ),

               ),
             );
           }
       )
       ,
     );
   }
}



   ///        ************** ADDING Shimmer ***********

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shimmer/shimmer.dart';
//
// class ApiLesson extends StatefulWidget {
//   const ApiLesson({super.key});
//
//   @override
//   State<ApiLesson> createState() => _ApiLessonState();
// }
//
// class _ApiLessonState extends State<ApiLesson> {
//   List users = [];
//   bool isLoading = false;
//
//   Future<void> fetchUsers() async {
//     setState(() {
//       isLoading = true;
//     });
//     final response =
//     await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
//     setState(() {
//       isLoading = false;
//     });
//
//     if (response.statusCode == 200) {
//       setState(() {
//         users = jsonDecode(response.body);
//       });
//     } else {
//       throw Exception("Failed to load");
//     }
//
//     print("STATUS CODE ---- ${response.statusCode}");
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fetchUsers();
//   }
//
//   Widget buildShimmer() {
//     return ListView.builder(
//       itemCount: 6, // fake shimmer items
//       itemBuilder: (context, index) {
//         return Card(
//           margin: const EdgeInsets.all(10),
//           shape:
//           RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
//           child: ListTile(
//             leading: Shimmer.fromColors(
//               baseColor: Colors.grey[300]!,
//               highlightColor: Colors.grey[100]!,
//               child: const CircleAvatar(
//                 radius: 30,
//                 backgroundColor: Colors.white,
//               ),
//             ),
//             title: Shimmer.fromColors(
//               baseColor: Colors.grey[300]!,
//               highlightColor: Colors.grey[100]!,
//               child: Container(
//                 height: 20,
//                 color: Colors.white,
//               ),
//             ),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 5),
//                 Shimmer.fromColors(
//                   baseColor: Colors.grey[300]!,
//                   highlightColor: Colors.grey[100]!,
//                   child: Container(height: 15, color: Colors.white),
//                 ),
//                 const SizedBox(height: 5),
//                 Shimmer.fromColors(
//                   baseColor: Colors.grey[300]!,
//                   highlightColor: Colors.grey[100]!,
//                   child: Container(height: 15, color: Colors.white),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "API Class",
//           style: TextStyle(color: Colors.black, fontSize: 30),
//         ),
//         backgroundColor: Colors.brown,
//         centerTitle: true,
//       ),
//       body: isLoading
//           ? buildShimmer()
//           : ListView.builder(
//         itemCount: users.length,
//         itemBuilder: (context, index) {
//           final user = users[index];
//           return Card(
//             margin: const EdgeInsets.all(10),
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(40)),
//             child: ListTile(
//               leading: CircleAvatar(
//                 backgroundColor: Colors.deepPurpleAccent,
//                 child: Text(
//                   user["name"][0],
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 30,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               title: Text(
//                 user["name"],
//                 style: const TextStyle(
//                   color: Colors.black,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               subtitle: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 4),
//                   Text("Username: ${user['username']}"),
//                   Text("Email: ${user['email']}"),
//                   Text("Phone: ${user['phone']}"),
//                   Text("Website: ${user['website']}"),
//                   Text(
//                     "Address: ${user['address']['street']}, ${user['address']['city']}",
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
