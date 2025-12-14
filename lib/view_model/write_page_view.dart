// 1. 상태 클래스 만들기
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_firebase_2/data/model/post.dart';
import 'package:flutter_firebase_2/data/repostitory/post_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class writeState {
  bool isWriting;
  String? imageurl;
  writeState(this.isWriting, this.imageurl);
}

// 2. 뷰모델 만들기

class WritePageView extends AutoDisposeFamilyNotifier<writeState, Post?> {
  @override
  writeState build(Post? arg) {
    return writeState(false, arg?.imageurl);
  }

  Future<bool> insert({
    required String writer,
    required String title,
    required String content,
  }) async {
    if (state.imageurl == null) {
      return false;
    }
    final postRepository = PostRepository();

    state = writeState(true, state.imageurl);
    if (arg == null) {
      // 포스트 객체가 널이면 : 새로 작성
      final result = postRepository.insert(
        title: title,
        content: content,
        writer: writer,
        imageurl: state.imageurl!,
      );

      await Future.delayed(Duration(microseconds: 500));
      state = writeState(false, state.imageurl);
      return result;
    } else {
      // 널이 아니면 : 수정
      final result = await postRepository.update(
        id: arg!.id,
        writer: writer,
        title: title,
        content: content,
        imageurl: state.imageurl!,
      );
      await Future.delayed(Duration(microseconds: 500));
      state = writeState(false, state.imageurl);
      return result;
    }
  }

  void uploadImage(XFile xFile) async {
    try {
      //
      //  1. 파이어베이스파이어스토어 객체 가지고 오기
      final storage = FirebaseStorage.instance;

      //  2. 스토리지 참조 만들기
      Reference ref = storage.ref();

      //  3. 파일 참조 만들기
      Reference fileRef = ref.child(
        '${DateTime.now().millisecondsSinceEpoch}_${xFile.name}',
      );
      //  4. 쓰기!
      await fileRef.putFile(File(xFile.path));
      //  5. 파일에 전급할 수 있는 url 받기
      String imageurl = await fileRef.getDownloadURL();
      state = writeState(state.isWriting, imageurl);
    } catch (e) {
      print(e);
    }
  }
}

// 3. 뷰모델 관리자 만들기
final writeViewModeProvider = NotifierProvider.autoDispose
    .family<WritePageView, writeState, Post?>(() {
      return WritePageView();
    });
