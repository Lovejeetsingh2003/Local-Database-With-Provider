import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:local_db_provider/provider/home_provider.dart';
import 'package:local_db_provider/widgets/custom_button.dart';
import 'package:local_db_provider/widgets/custom_textfield.dart';
import 'package:provider/provider.dart';

class CustomDialog extends StatefulWidget {
  final String? title;
  final String? desc;
  final bool isUpdate;
  final int? id;
  const CustomDialog({
    this.isUpdate = false,
    this.id,
    this.desc,
    this.title,
    super.key,
  });

  @override
  State<CustomDialog> createState() => _CustomDialogState();
}

class _CustomDialogState extends State<CustomDialog> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descController = TextEditingController();
    final provider = context.read<HomeProvider>();
    if (widget.isUpdate) {
      titleController.text = widget.title.toString();
      descController.text = widget.desc.toString();
    }

    onPressed() {
      if (titleController.text.isNotEmpty && descController.text.isNotEmpty) {
        if (widget.isUpdate) {
          provider.updateNotes(
            widget.id!,
            titleController.text.toString(),
            descController.text.toString(),
          );
          Navigator.pop(context);
        } else {
          provider.addNotes(
            titleController.text.toString(),
            descController.text.toString(),
          );
          Navigator.pop(context);
        }
      } else {
        Fluttertoast.showToast(msg: "Title and Description is Required.");
      }
    }

    return AlertDialog(
      title: Text(
        widget.isUpdate ? "Update Note" : "Add Note",
        style: TextStyle(
          fontSize: 18,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextfield(hintText: "Enter Title", controller: titleController),
          SizedBox(height: 10),
          CustomTextfield(
            hintText: "Enter Description",
            controller: descController,
            minLines: 4,
          ),
          SizedBox(height: 10),
          CustomButton(
            onPressed: onPressed,
            title: widget.isUpdate ? "Update Note" : "Add Note",
          ),
        ],
      ),
    );
  }
}
