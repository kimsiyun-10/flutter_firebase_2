/*import 'package:cloud_firestore/cloud_firestore.dart';

//class PostRRepository {
  //
 전체문서 조회하기 
  //
  Future<void> getALL() async {
    //1. 파이어스토어 인스턴스 가지고오기
    final firestore = FirebaseFirestore
        .instance; // → "은행에 들어갈 수 있는 권한만 확보한 상태"  instance 객체는 Firestore 서버와 연결된 클라이언트 객체
    //2. 컬렉션 참조 만들기
    final collectionRef = firestore.collection(   
      'posts',
    ); //  그냥 어디를 볼 건지 지정만 한 거야
    //3. 값 불러오기
    final result = await collectionRef   // QuerySnapshot
        .get(); //네트워크 요청 발생 Firestore 서버 접근 문서 데이터 내려받음

    final fo = result.docs;//fo에다가 저장

    for (var doc in fo) {
      print(doc.id);
      print(doc.data());
    }
    ;
  }
}
*///