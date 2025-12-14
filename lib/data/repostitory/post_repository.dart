import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_firebase_2/data/model/post.dart';

class PostRepository {
  Future<List<Post>?> getALL() async {
    try {
      final firestore = FirebaseFirestore.instance;

      final collectionRef = firestore.collection('posts');

      final result = await collectionRef.get();

      final trium = result.docs;
      return trium.map((doc) {
        final map = doc.data();

        final newMap = {'id': doc.id, ...map};
        return Post.fromjson(newMap);
      }).toList();
    } catch (e) {
      print(3);
      return null;
    }
  }

  // 1.  Create : 데이터 쓰기
  Future<bool> insert({
    required String title,
    required String content,
    required String writer,
    required String imageurl,
  }) async {
    try {
      //  1. 파이어스토어 인스턴스 가지고 오기
      final firestore = FirebaseFirestore.instance;

      //  2. 컬렉션 참조 만들기
      final collectinoRef = firestore.collection('posts');

      //  3. 문서 참조 만들기
      final docRef = await collectinoRef.doc();

      //  4 값 쓰기
      await docRef.set({
        'title': title,
        'content': content,
        'writer': writer,
        'imageurl': imageurl,
        'createdAt': DateTime.now().toIso8601String(),
      });
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  // 2.  Read : 특정ID로 하나의 도큐먼트 가져오기
  Future<Post?> getOne(String id) async {
    try {
      // 1. 파이어베이스 파이어스토어 인스턴스 가지고 오기
      final firestroe = FirebaseFirestore.instance;

      // 2. 컬렉션 참조 만들기
      final collectionRef = firestroe.collection('posts');
      // 3. 문서 참조 만들기
      final docRef = collectionRef.doc(id);
      // 4.  데이터 가지고 오기
      final doc = await docRef.get();
      return Post.fromjson({'id': doc.id, ...doc.data()!});
    } catch (e) {
      //

      print(e);
      return null;
    }
  }

  // 3. update : 도큐먼트 수정
  Future<bool> update({
    required String id,
    required String writer,
    required String title,
    required String content,
    required String imageurl,
  }) async {
    try {
      // 1. 파이어스토어 인스턴스 가지고 오기
      final firestore = FirebaseFirestore.instance;
      // 2. 컬렉션 참조 만들기
      final collectionRef = firestore.collection('posts');
      // 3. 문서 참조 만들기
      final docRef = collectionRef.doc(id);

      // 4. 값을 얻데이트 해주기 (set 메서드> update 메서드)
      // 업데이트할 값 map형태로 넣어주기 : id에 해당하는 문서가 없을 때 새로 생성
      /// docRef.set(data);

      // 업데이트할 값 map형태로 넣어주기 : id에 해당하는 문서가 없을 때 에러 발생
      await docRef.update({
        'writer': writer,
        'title': title,
        'content': content,
        'imageurl': imageurl,
      });
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  // 4. Delete : 도큐먼트 삭제
  Future<bool> delete(String id) async {
    //
    try {
      //
      // 1. 파이어스토어 인스턴스 가지고 오기
      final firestore = FirebaseFirestore.instance;
      //  2. 컬렉션 참조 만들기
      final collectionRef = firestore.collection('posts');
      //  3. 문서 참조 만들기
      final docRef = collectionRef.doc(id);
      //  4. 삭제
      await docRef.delete();
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Stream<List<Post>> postListStream() {
    //
    final firestore = FirebaseFirestore.instance;
    final collectionRef = firestore.collection('posts').orderBy('createdAt',descending: true);
    // stream <-

    final Stream = collectionRef.snapshots();
    final newStream = Stream.map((event) {
      //
      return event.docs.map((e) {
        //
        return Post.fromjson({'id': e.id, ...e.data()});
      }).toList();
    });

    return newStream;
    //List <post>
  }
  
  Stream<Post?> poststream (String id ) {
    final firestore = FirebaseFirestore.instance;
    final collectionRef = firestore.collection('posts');
     final docRef = collectionRef.doc(id);
    final stream =  docRef.snapshots();
    final   newStream = stream.map((e){
     if(e.data() ==null) {
      return null;
     }
     return Post.fromjson({
      'id' : e.id,
      ...e.data()!,

     });
    });
    return newStream;
  }
  



}
