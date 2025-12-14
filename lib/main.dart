import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_firebase_2/data/repostitory/post_repository.dart'; //   인서트 테스트 임포트

import 'package:flutter_firebase_2/firebase_options.dart';
import 'package:flutter_firebase_2/ui/home/home_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: MyApp()));

  //final  postRepository = PostRRepository();  전체문서 조회하기 테스트 문서
  //await postRepository.getALL();        전체문서 조회하기 테스트 문서

  // final postRepo = PostRepository();  인서트 테스트 내가 만든 문서가 파이어스토어에 잘 들어가는 확인 테스트
  // postRepo.insert(
  // title: 'title',
  // content: '내용입니다',
  // writer: '김시윤',
  // imageurl: 'https://picsum.photos/200/300',
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.light,
        ),
        appBarTheme: AppBarTheme(
          titleTextStyle: TextStyle(
            fontSize: 18,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: HomePage(),
    );
  }
}
