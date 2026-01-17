import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Other_Files/studentdetails.dart';




class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Test')),
      body: Column(
        children: [
          
           

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  
                  ElevatedButton(
                  onPressed: () async {
                  //  snapss();
                  studentsofwhichclass();
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text("✅ Fresh DB Seeded!")));
                    
                  },
                  
                  child: const Text('Fresh Db '),
                  ),
                  ElevatedButton(onPressed: () async{
                    Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const Studentdetails()),
                    );

                  }, child: Text('Student Details Form')),
                  // ElevatedButton(onPressed: () async{
                  //   Navigator.push(context,
                  //    MaterialPageRoute(builder: (context) => Studentdetails1()),
                  //   );
                  // }, child: Text("Detailas Please")),
                ],
                ),
                
              ),
          
        ],
      ),
    );
  }

  //Im Creating Functions Down here to perform DB Operations
  final _db = FirebaseFirestore.instance;

  Future<void> seedUsers() async {
    final col = _db.collection('users');

    await col.doc('u1').update({'name': 'Sujal'});
  }

  // Future<void> fetchUserByName() async {
  //   final test = await FirebaseFirestore.instance
  //       .collection("users")
  //       .where("name", isEqualTo: "Sujal")
  //       .get();

  //   for (var doc in test.docs) {
  //     print(doc.data());
  //   }
  // }

  // Future<void> usersdata() async {
  //   var tests = await FirebaseFirestore.instance.collection("users").where("name").get();
  //   for(var i in tests.docs){
  //   print(i.data());
  //   }
  // }

  // Future <void> Test()async {

  // final dataTypes = FirebaseFirestore.instance.collection("users").where("name", isEqualTo:  " Suja").get();
  // //  final test =   await dataTypes.doc('u1').get();
  // //  print(test);

  // if (dataTypes.toString().isNotEmpty) {
  //   print(dataTypes.toString().data());
  // }

  //  if (dataTypes.exists) {
  //     print(dataTypes.data());   // prints Map<String, dynamic>
  //   } else {
  //     print("Document does not exist");
  //   }
  //   }

  // Future deleteingdata() async {
  //   var an = await _db
  //       .collection('students')
  //       .doc('tm2MBOrr2Vy5y45cBw6q')
  //       .delete();
  //   print("Deleted");
  // }

  // Future<void> setupsuitup() async {
  //   await _db.collection('notices').doc('n1').set({
  //     'message': 'College will be open from tumaraw',
  //     'Zor se bolo': 'Jo bolta hai wahi hota hai',
  //   });
  // }

  // Future <void> updating() async{
  //   await _db.collection('notices').doc('n1').update({'name':'Yubii',
  //   'Target':'Most Wanted',
  //   'crime':'extra paneer ki sabji in shadi',
  //   });

  // }
  // void deletingsomething() async{
  //   await _db.collection('notices').doc('n3').delete();
  // }
 
  // Future<void> newthing() async{
  //   var a = await _db.collection('students').doc('n1').set({

  //   });

  // void jaihoo() async {
  //   var b = await _db.collection('teachers').where('active', isEqualTo: 'true').get();
  //   for(var i in b.docs){
  //     print(i.data());

  //   }
  // }

  // Future <void> deleteingdata() async{
  //   var an = await _db.collection('students').doc('tm2MBOrr2Vy5y45cBw6q').delete();
  //   print(a.data());
  // }

  // // Future<Void> maniac() async{
  // //   await _db.collection('students').
  // // }
  // }

  Future<void> addingdata() async{

     final collections = _db.collection('notices');
     final querySnapshot = await collections.get();
     final batch = _db.batch();


     for(var doc in querySnapshot.docs){
      batch.update(doc.reference, { 
      'time':DateTime.now(),
      });
     }
      await batch.commit();

  }

  Future<void> deletingdata() async{

     final collections = _db.collection('notices');
     final querySnapshot = await collections.get();
     final batch = _db.batch();


     for(var doc in querySnapshot.docs){
      batch.update(doc.reference, {
      'creadetBy': FieldValue.delete(),
     });
     }
      await batch.commit();
     
        
  }

  Future <void> timefetch() async {
    final collections = _db.collection('notices');
     final querySnapshot = await collections.get();


print(querySnapshot.docs.toList());

     for(var doc in querySnapshot.docs){

      if(doc.data().containsKey("time")){
      Timestamp firestoretimestamp = doc.get('time') as Timestamp;
      DateTime dateTime = firestoretimestamp.toDate();
      print('Documnet :${doc.id} | Time $dateTime');
     }
     }

  }

  Future snapping() async{
    var yoyo = await _db.collection('notices').doc('n1').get();
    print(yoyo.data());
      
  }
Future <void> collectinglength() async {
  final collectiona = _db.collection('notices');
  final querysnapshots = await collectiona.get();
  print(querysnapshots.docs.length);
}

Future snapss() async{
  var hi= _db.collection('notices');
  final querysnapshot = await hi.get().then( (anything) {
 for(var doc in anything.docs){
      print(doc.data());
    }
  });
  }
//  In This i've Printed the first User who has given the notification 
  Future<void> whostheuser() async{
    var notice =  await _db.collection('notices').doc('n1').get();

    if(notice.exists){
      final firstno = notice.data() ;
      if(firstno == null){
        return;
      }
      String creatorUid = firstno['createdBy'];

      DocumentSnapshot userda = await _db.collection('users').doc(creatorUid).get();
      if(userda.exists){
        var u = userda.data();
        print(u);
      }else{
        print('Documnet not found');
      }
    }else{
      print("nothing to look at");
    }
}

Future<void> studentsofwhichclass() async{

try{

  var st = await _db.collection('students').doc('s6').get();
  if(st.exists){
    final classs = st.data() as Map<String, dynamic>;
    String class1 = classs['classId'];
    print(class1);

    final classes = await _db.collection('classes').doc(class1).get();
    if(classes.exists){
       var c = classes.data() ;
      print(c);
    }
  }
}
catch(e){
  print(e);

}


}





   
}






