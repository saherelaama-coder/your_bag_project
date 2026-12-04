import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:your_bag_project/feature/home/model/bag_model.dart';
import 'package:your_bag_project/feature/model/user_model.dart';

class FireBaseDataSource {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> signUp(
    {
      required String email,
      required String name,
      required String password,
    }
  )async{
    try{
      UserCredential userData = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password
      );


      UserModel user = UserModel(
        uid: userData.user!.uid,
        name: name,
        email: email, 
        fav: [],
      );  
     
      await firestore.collection('users').doc(userData.user!.uid).set(user.tojson());
    }catch(e){
      print(e);
    }
  }

  Future<void> logIn({
    required String email,
    required String password,
  }) async{
    await auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> logOut() async{
    try{
      await auth.signOut();
    }catch(e){
      print(e);
    }
  }
  
  Future<void> addData()async{
    final List<BagModel> bagData = [
      // BackPack
      BagModel(
        id: '1',
      image: 'assets/Bang.jpeg',
      title: "Laptop Backpack with USB Charging \nPort, 180° Opening, ",
      bagType: 'BackPack',
      url: 'https://www.amazon.eg/dp/B0HHVJHXPT?th=1',
    ),
    BagModel(
      id: '2',
      image: 'assets/gate_cut.jpeg',
      title: 'Laptop Backpack for Men & Women,\n 16 Inch Business Travel Backpack',
      bagType: 'BackPack',
      url: 'https://www.amazon.eg/dp/B0HCXCSMZY',
    ),
    BagModel(
      id: '3',
      image: 'assets/story.jpeg',
      title: 'Business Laptop Backpack for \nMen & Women,17 Inch Laptop Bag, Black',
      bagType: 'BackPack',
      url: 'https://www.amazon.eg/dp/B0HCX5DT36',
    ),
    BagModel(
      id: '4',
      image: 'assets/story_long.jpeg',
      title: 'Slim Laptop Backpack, Black, \nLightweight Travel and Work Bag',
      bagType: 'BackPack',
      url: 'https://www.amazon.eg/dp/B0HCX1BPGH',
    ),
    BagModel(
      id: '5',
      image: 'assets/gate.jpeg',
      title: 'Laptop Backpack for Men & Women,\n Water-Resistant, Padded Straps',
      bagType: 'BackPack',
      url: 'https://www.amazon.eg/dp/B0HCX1BPGH',
    ),
    BagModel(
      id: '6',
      image: 'assets/bag.jpeg',
      title: 'Laptop Backpack 16 Inch Water \nResistant Business Travel Bag',
      bagType: 'BackPack',
      url: 'https://www.amazon.eg/dp/B0HCM8QTCL?th=1',
    ),
    BagModel(
      id: '7',
      image: 'assets/three_in_one.jpeg',
      title: '3-Piece Laptop Backpack Set with \nCrossbody and Toiletry Bag',
      bagType: 'BackPack',
      url: 'https://www.amazon.eg/dp/B0HCM3VK95',
    ),
    // ShoulderBag
    BagModel(
      id: '8',
      image: 'assets/sh_bag.jpeg',
      title: 'Laptop Sleeve Shoulder Bag \nwith Adjustable Strap \n& Front Pocket',
      bagType: 'Shoulder Bag',
      url: 'https://www.amazon.eg/dp/B0HM44X8S4?th=1',
    ),
    BagModel(
      id: '9',
      image: 'assets/lab_sheild.jpeg',
      title: 'Laptop Sleeve Shoulder Bag \nwith Adjustable Strap \n& Front Pocket',
      bagType: 'Shoulder Bag',
      url: 'https://www.amazon.eg/dp/B0HM4BQP6K?th=1',
    ),
    // others
    BagModel(
      id: '10',
      image: 'assets/one_zipper.jpeg',
      title: 'Laptop Sleeve for 16 Inch MacBook, \nWater-Resist with Pocket (Dark Grey)',
      bagType: 'Others',
      url: 'https://www.amazon.eg/dp/B0HCMGS8ZK?th=1',
    ),
    BagModel(
      id: '11',
      image: 'assets/three_zipper.jpeg',
      title: 'Laptop Sleeve Bag with Multiple \nPockets and Carry Handle (Black)',
      bagType: 'Others',
      url: 'https://www.amazon.eg/dp/B0HM4BQP6K?th=1',
    ),
    ];
    for(BagModel i in bagData){
      await firestore.collection('Bag').add(i.toJson());
    }
  }

  Future<List<BagModel>> getAllBags()async{
    List<BagModel> bags = [];
    QuerySnapshot data = await firestore.collection('Bag').get();
    for(var bag in data.docs ){
      bags.add(BagModel.fromJson(bag.data() as Map<String,dynamic>));
    }
    return bags;
  }

  Future<List<String>> getFavorites() async {
  String uid = auth.currentUser!.uid;

  final data =
      await firestore.collection('users').doc(uid).get();

  if (!data.exists) return [];

  final map =
      data.data() as Map<String, dynamic>;

  final fav =
      map['fav'] as List<dynamic>? ?? [];

  return fav
      .whereType<String>()
      .map((e) => e.toString())
      .toList();
}

Future<void> addFavorite(String bagId) async {
  String uid = auth.currentUser!.uid;

  await firestore.collection('users').doc(uid).update({
    'fav': FieldValue.arrayUnion([bagId]),
  });
}

Future<void> removeFavorite(String bagId) async {
  String uid = auth.currentUser!.uid;

  await firestore.collection('users').doc(uid).update({
    'fav': FieldValue.arrayRemove([bagId]),
  });
}

Future<void> toggleFavorite(String bagId) async {
  List<String> favs = await getFavorites();

  if (favs.contains(bagId)) {
    await removeFavorite(bagId);
  } else {
    await addFavorite(bagId);
  }
}
 
}