import 'package:flutter/material.dart';
import 'package:flutter_firebase_2/data/model/post.dart';
import 'package:flutter_firebase_2/view_model/write_page_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class WritePage extends ConsumerStatefulWidget {
  WritePage(this.post);

  Post? post;

  @override
  ConsumerState<WritePage> createState() => _WritePageState();
}

class _WritePageState extends ConsumerState<WritePage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController writeController = TextEditingController(
    text: widget.post?.writer ?? '',
  );
  late TextEditingController titleController = TextEditingController(
    text: widget.post?.title ?? '',
  );
  late TextEditingController contentController = TextEditingController(
    text: widget.post?.content ?? '',
  );

  @override
  void dispose() {
    writeController.dispose();
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final writeState = ref.watch(writeViewModeProvider(widget.post));
      final vm = ref.read(
                    writeViewModeProvider(widget.post).notifier,
                  );
    if (writeState.isWriting) {
      //
      return Scaffold(appBar: AppBar(), body: CircularProgressIndicator());
    }

    return GestureDetector(
      onTap: () {
        //
        FocusScope.of(context).unfocus();
      },

      child: Scaffold(
        appBar: AppBar(
          actions: [
            GestureDetector(
              onTap: () async {
                final result = formKey.currentState?.validate() ?? false;
                if (result) {
                  //
                
                  final insertResult = await vm.insert(
                    writer: writeController.text,
                    title: titleController.text,
                    content: contentController.text,
                  );
                  if (insertResult) {
                    Navigator.pop(context);
                  }
                }
              },
              child: Container(
                width: 50,
                height: 50,
                color: Colors.transparent,
                child: Text(
                  "완료",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Form(
          key: formKey,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 20),
            children: [
              TextFormField(
                controller: writeController,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(hintText: '작성자'),
                validator: (value) {
                  if (value?.trim().isEmpty ?? true) {
                    return '작성자를 입력해주세요';
                  }
                  //유효성 검사 성공
                  return null;
                  //
                },
              ),
              TextFormField(
                controller: titleController,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(hintText: '제목'),
                validator: (value) {
                  if (value?.trim().isEmpty ?? true) {
                    return '제목를 입력해주세요';
                  }
                  //유효성 검사 성공
                  return null;
                  //
                },
              ),
              SizedBox(
                height: 200,
                child: TextFormField(
                  controller: contentController,
                  maxLines: null, // 반드시 null  값으로 활당해준다 (개행할 때 )
                  expands: true, // 반드시 크기를 늘릴려면 설정해줘여 함
                  textInputAction: TextInputAction.newline,
                  decoration: InputDecoration(hintText: '내용'),
                  validator: (value) {
                    if (value?.trim().isEmpty ?? true) {
                      return '내용를 입력해주세요';
                    }
                    //유효성 검사 성공
                    return null;
                    //
                  },
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () async {
                    //
                    // 1. 이미지 피커 객체 생성
                    ImagePicker imagePicker = ImagePicker();
                    // 2. 이미지 피커 객체의 pickimaage라는 메서드 호출
                    XFile? xFile = await imagePicker.pickImage(
                      source: ImageSource.gallery,
                      
                    );
                    print('경로 : ${xFile?.path}');
                    if (xFile != null) {
                      vm.uploadImage(xFile);
                    }
                  },
                  child: writeState.imageurl== null?Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey,
                    child: Icon(Icons.image),
                  ): SizedBox(height: 100,child: Image.network(writeState.imageurl!),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
