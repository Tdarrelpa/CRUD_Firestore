import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService 
{  
  CollectionReference<Map<String, dynamic>> users = FirebaseFirestore.instance.collection('pengguna');
  
  // CREATE (change to async-await instead of return)
  Future<void> addUser(String name, String description) async {await users.add({'nama': name, 'deskripsi': description});}
  
  // READ (real-time)
  Stream<QuerySnapshot<Map<String, dynamic>>> getUsersSnapStreams() {return users.snapshots();}

  Future<QuerySnapshot<Map<String, dynamic>>> getUserRefresh() async {return await users.get();}
  
  // UPDATE (change to async-await instead of return)
  Future<void> updateUser(String id, String name, String description) async {await users.doc(id).update({'nama': name, 'deskripsi': description});}
  
  // DELETE (change to async-await instead of return)
  Future<void> deleteUser(String id) async {await users.doc(id).delete();}

  // CLEAR (content)
  Future<void> clear() async 
  {
    stdout.write('Attempting to clear all data from the "pengguna" collection...');
    try 
    {
      // 1. Get all documents in the collection
      QuerySnapshot<Object?> snapshot = await users.get();
      
      // 2. Initialize a WriteBatch for efficient, atomic deletion
      WriteBatch batch = FirebaseFirestore.instance.batch();
      
      // 3. Queue up all document deletions in the batch
      for (DocumentSnapshot doc in snapshot.docs) 
      {
        batch.delete(doc.reference);
      }
      
      // 4. Commit the batch operation to the database
      await batch.commit();
      stdout.write('Successfully cleared ${snapshot.docs.length} documents from "pengguna".');
    } 
    catch (e) {stderr.write('Error during collection clear operation: $e');}
  }

  // Delete collection inside Firestore (dangerous, do not use outside of disposal/ destructor method)
  Future<void> _deleteEntirePenggunaCollectionUnsafe() async 
  {
    try 
    {
      QuerySnapshot<Object?> snapshot = await users.get();
      WriteBatch batch = FirebaseFirestore.instance.batch();

      if (snapshot.docs.isEmpty) {throw Exception('Collection "pengguna" is already empty. No deletion necessary.');}
      
      for (DocumentSnapshot doc in snapshot.docs) {batch.delete(doc.reference);}
      
      await batch.commit();
      stdout.write('Collection "pengguna" deleted successfully via dispose() (documents count: ${snapshot.docs.length}).');
    } 
    // Log the error for debugging purposes
    catch (e) {stderr.write('Error deleting "pengguna" collection during dispose: $e');}
  }

  //DISPOSE
  void dispose()
  {
    users = {} as CollectionReference<Map<String, dynamic>>;
    _deleteEntirePenggunaCollectionUnsafe();
  }
}