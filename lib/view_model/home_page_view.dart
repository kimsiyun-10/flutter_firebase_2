import 'package:flutter_firebase_2/data/model/post.dart';
import 'package:flutter_firebase_2/data/repostitory/post_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// 1. 상태 클래스 만들기
//  List<Post>


// 2. 뷰모델 만들기


class HomePageView extends Notifier <List<Post>>{
  @override
  List<Post> build() {
    getALLPost();
  return [];
  }



  void getALLPost ()async {
  final  postRepo =PostRepository();
 // final posts = await postRepo.getALL();
 // state = posts ?? [];
   final  Stream  =postRepo.postListStream();
   final streamsuvcription  =Stream.listen((posts) {
    //
    state = posts;
   });

   // 이 뷰모델이 사라질때 넘겨준 함수 호출 
   ref.onDispose((){
    // 구독하고 있는 stream의 구독을 끊어주어야 메모리에서 안전하게 제거 
    // 구독을 끊어주는 방법은 stream listen할때 리턴 받는 streamsubscriptio 클래스의 
    // cancel 메서드 호출;
    streamsuvcription.cancel();
   });
  }
}



//  3. 뷰모델 관리자 만들기

final homeViewModelProvider = NotifierProvider<HomePageView,List<Post>>(() {
return HomePageView();
});