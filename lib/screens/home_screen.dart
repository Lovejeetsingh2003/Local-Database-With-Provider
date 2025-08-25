import 'package:flutter/material.dart';
import 'package:local_db_provider/provider/home_provider.dart';
import 'package:local_db_provider/widgets/custom_dialog.dart';
import 'package:local_db_provider/widgets/grid_item.dart';
import 'package:local_db_provider/widgets/list_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notesList = context.watch<HomeProvider>().notesList;
    final provider = context.read<HomeProvider>();
    void delete(int id) {
      provider.deleteNotes(id);
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text(
          "Home Page",
          style: TextStyle(
            fontSize: 18,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body:
          notesList.isEmpty
              ? Center(
                child: Text(
                  "No Data Found!",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              )
              : ListView(
                children: [
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      itemCount: notesList.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return ListItem(
                          desc: notesList[index]['desc'],
                          id: notesList[index]['id'],
                          onDelete: () {
                            delete(notesList[index]['id']);
                          },
                          onEdit: () {
                            showDialog(
                              context: context,
                              builder:
                                  (context) => CustomDialog(
                                    isUpdate: true,
                                    id: notesList[index]['id'],
                                    title: notesList[index]['title'],
                                    desc: notesList[index]['desc'],
                                  ),
                            );
                          },
                          title: notesList[index]['title'],
                        );
                      },
                    ),
                  ),
                  GridView.builder(
                    scrollDirection: Axis.vertical,
                    shrinkWrap: true,
                    itemCount: notesList.length,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, index) {
                      return GridItem(
                        desc: notesList[index]['desc'],
                        onDelete: () {
                          delete(notesList[index]['id']);
                        },
                        onEdit: () {
                          showDialog(
                            context: context,
                            builder:
                                (context) => CustomDialog(
                                  isUpdate: true,
                                  id: notesList[index]['id'],
                                  title: notesList[index]['title'],
                                  desc: notesList[index]['desc'],
                                ),
                          );
                        },
                        title: notesList[index]['title'],
                      );
                    },
                  ),
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      itemCount: notesList.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return ListItem(
                          desc: notesList[index]['desc'],
                          id: notesList[index]['id'],
                          onDelete: () {
                            delete(notesList[index]['id']);
                          },
                          onEdit: () {
                            showDialog(
                              context: context,
                              builder:
                                  (context) => CustomDialog(
                                    isUpdate: true,
                                    id: notesList[index]['id'],
                                    title: notesList[index]['title'],
                                    desc: notesList[index]['desc'],
                                  ),
                            );
                          },
                          title: notesList[index]['title'],
                        );
                      },
                    ),
                  ),
                ],
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            barrierDismissible: false,
            useSafeArea: true,
            context: context,
            builder: (context) {
              return CustomDialog();
            },
          );
        },
        child: Icon(Icons.add, size: 25, color: Colors.black),
      ),
    );
  }
}
