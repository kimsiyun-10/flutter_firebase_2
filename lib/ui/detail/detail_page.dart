import 'package:flutter/material.dart';
import 'package:flutter_firebase_2/data/model/post.dart';
import 'package:flutter_firebase_2/ui/write/write_page.dart';
import 'package:flutter_firebase_2/view_model/detail_page_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DetailPage extends ConsumerWidget {
  DetailPage(this.post);

  Post post;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(detailViewModelProvider(post));

    return Scaffold(
      appBar: AppBar(
        actions: [
          //
          iconbutton(Icons.delete, () async {
        final  vm =ref.read(detailViewModelProvider(post).notifier);
       final  result  =  await vm.deletePost();
       if (result) {
        Navigator.pop(context);
       }
          }),
          iconbutton(Icons.delete, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return WritePage(post);
                },
              ),
            );
          }),
        ],
      ),

      body: ListView(
        padding: EdgeInsets.only(bottom: 500),
        children: [
          Image.network(state.imageurl, fit: BoxFit.cover),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  state.title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text(state.writer, style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 20),
                Text(
                  state.createdAt.toIso8601String(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                Text(
                  state.content,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget iconbutton(IconData icon, void Function() onTap) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: 50,
        height: 50,
        color: Colors.transparent,
        child: Icon(icon),
      ),
    );
  }
}
