import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/colors_manager.dart';
import '../../../../core/widgets/app_txt_feild.dart';
import '../../../../core/data/note_model.dart';
import '../../logic/cubit.dart';
import '../../logic/states.dart';

class CreateNewNoteScreen extends StatefulWidget {
  const CreateNewNoteScreen({super.key});

  @override
  State<CreateNewNoteScreen> createState() => _CreateNewNoteScreenState();
}

class _CreateNewNoteScreenState extends State<CreateNewNoteScreen> {

  final TextEditingController headlineController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  Future<String?> uploadImage() async {
    final location = FirebaseStorage.instance.ref().child("noteImage/");
    await location.putFile(
      File(context.read<CreateNoteCubit>().selectedImage!.path),
    );
    return location.getDownloadURL();
  }

  @override
  Widget build(BuildContext context) {

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (context) => CreateNoteCubit(),
      child: BlocConsumer<CreateNoteCubit, CreateNoteStates>(
        listener: (context, state) {
          if (state is CreateNoteStatesSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Note Created Successful")),
            );
          } else if (state is CreateNoteStatesErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<CreateNoteCubit>();

          return Scaffold(
            backgroundColor: const Color(0xFF14000F),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.06,
                  vertical: screenHeight * 0.02,
                ),
                child: SingleChildScrollView( // 👈 مهم
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      SizedBox(height: screenHeight * 0.04),

                      /// 🔝 Title
                      Text(
                        'Create New Note',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: screenWidth * 0.07,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.04),

                      /// Headline
                      Text(
                        'Head line',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: screenWidth * 0.035,
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.01),

                      AppTxtField(
                        hintText: "Enter Note Address",
                        textEditingController: headlineController,
                      ),

                      SizedBox(height: screenHeight * 0.03),

                      /// Description
                      Text(
                        'Description',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: screenWidth * 0.035,
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.01),

                      AppTxtField(
                        hintText: "Enter Your Description",
                        textEditingController: descriptionController,
                      ),

                      SizedBox(height: screenHeight * 0.03),

                      /// Image Preview
                      if (cubit.selectedImage != null)
                        Center(
                          child: CircleAvatar(
                            radius: screenWidth * 0.25,
                            backgroundColor: Colors.transparent,
                            backgroundImage: FileImage(
                              File(cubit.selectedImage!.path),
                            ),
                          ),
                        ),

                      SizedBox(height: screenHeight * 0.04),

                      /// Select Media Button
                      SizedBox(
                        width: double.infinity,
                        height: screenHeight * 0.07,
                        child: ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                backgroundColor: ColorsManager.primaryColor,
                                content: SizedBox(
                                  height: screenHeight * 0.2,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [

                                      /// Camera
                                      InkWell(
                                        onTap: () {
                                          cubit.selectImageCamera();
                                          Navigator.pop(context);
                                        },
                                        child: _dialogButton("Camera", screenWidth),
                                      ),

                                      SizedBox(height: screenHeight * 0.02),

                                      /// Gallery
                                      InkWell(
                                        onTap: () {
                                          cubit.selectImageGallery();
                                          Navigator.pop(context);
                                        },
                                        child: _dialogButton("Gallery", screenWidth),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            'Select Media',
                            style: TextStyle(
                              fontSize: screenWidth * 0.04,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: screenHeight * 0.02),

                      /// Create Button
                      SizedBox(
                        width: double.infinity,
                        height: screenHeight * 0.07,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (cubit.selectedImage != null) {
                              final imageUrl = await uploadImage();
                              cubit.createNote(
                                NoteModel(
                                  imageUrl: imageUrl,
                                  noteName: headlineController.text,
                                  noteHeadline: descriptionController.text,
                                  time: DateTime.now(),
                                  userId: FirebaseAuth.instance.currentUser!.uid,
                                ),
                              );
                            } else {
                              cubit.createNote(
                                NoteModel(
                                  noteName: headlineController.text,
                                  noteHeadline: descriptionController.text,
                                  time: DateTime.now(),
                                  userId: FirebaseAuth.instance.currentUser!.uid,
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: (state is CreateNoteStatesLoadingState)
                              ? const CircularProgressIndicator()
                              : Text(
                            'Create',
                            style: TextStyle(
                              fontSize: screenWidth * 0.04,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// 🔥 زرار reusable
  Widget _dialogButton(String text, double screenWidth) {
    return Container(
      width: screenWidth * 0.4,
      height: screenWidth * 0.12,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Colors.black,
            fontSize: screenWidth * 0.04,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}