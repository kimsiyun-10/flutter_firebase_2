// 1 상태 클래스 만들기
// POST 객체사용할거라 만들지 않음

// 2. 뷰모델 만들기

import 'package:flutter_firebase_2/data/model/post.dart';
import 'package:flutter_firebase_2/data/repostitory/post_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DetailPageView extends AutoDisposeFamilyNotifier<Post, Post> {
  @override
  Post build(Post arg) {
    listenStream();
    return arg;
  }
    final postRepository = PostRepository();
  Future<bool> deletePost() async {
    //

    return await postRepository.delete(arg.id);
  }


  void listenStream () {
    //
     final  Stream =postRepository.poststream(arg.id);
     final  streamsub  = Stream.listen((data){
      // 
      if (data!= null)
      state = data;
     });

     ref.onDispose(() {
       streamsub.cancel();
     });

  }
}

// 3. 뷰모델 관리자 만들기
final detailViewModelProvider = NotifierProvider.autoDispose
    .family<DetailPageView, Post, Post>((

    ) {
     return DetailPageView();
    },
    );
