import 'package:flutter/material.dart';

class ListItem extends StatelessWidget {
  final int id;
  final String title;
  final String desc;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const ListItem({
    required this.desc,
    required this.id,
    required this.onDelete,
    required this.onEdit,
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      margin: EdgeInsets.all(5),
      height: 150,
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(width: 1, color: Colors.black),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            id.toString(),
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: Colors.black,
            ),
          ),
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              Text(
                desc,
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
          Row(
            children: [
              IconButton(
                onPressed: onEdit,
                icon: Icon(Icons.edit, size: 25, color: Colors.black),
              ),
              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete, size: 25, color: Colors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
