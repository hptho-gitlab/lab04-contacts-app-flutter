import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CRUDService {
  User? user = FirebaseAuth.instance.currentUser;

  // Thêm danh bạ
  Future addNewContacts(String name, String phone, String email) async {
    Map<String, dynamic> data = {"name": name, "email": email, "phone": phone};
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user!.uid)
          .collection("contacts")
          .add(data);
    } catch (e) {
      print(e.toString());
    }
  }

  // Lấy danh bạ (kèm tìm kiếm)
  Stream<QuerySnapshot> getContacts({String? searchQuery}) {
    var contactsQuery = FirebaseFirestore.instance
        .collection("users")
        .doc(user!.uid)
        .collection("contacts")
        .orderBy("name");

    if (searchQuery != null && searchQuery.isNotEmpty) {
      String searchEnd = searchQuery + "\uf8ff";
      return contactsQuery
          .where(
            "name",
            isGreaterThanOrEqualTo: searchQuery,
            isLessThan: searchEnd,
          )
          .snapshots();
    }
    return contactsQuery.snapshots();
  }

  // Cập nhật danh bạ
  Future updateContact(
    String name,
    String phone,
    String email,
    String docID,
  ) async {
    Map<String, dynamic> data = {"name": name, "email": email, "phone": phone};
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user!.uid)
          .collection("contacts")
          .doc(docID)
          .update(data);
    } catch (e) {
      print(e.toString());
    }
  }

  // Xóa danh bạ
  Future deleteContact(String docID) async {
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user!.uid)
          .collection("contacts")
          .doc(docID)
          .delete();
    } catch (e) {
      print(e.toString());
    }
  }
}
