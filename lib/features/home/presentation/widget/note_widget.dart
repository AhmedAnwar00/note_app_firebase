import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/colors_manager.dart';
import '../../logic/cubit.dart';
import '../../logic/state.dart';

class NoteWidget extends StatelessWidget {
  const NoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetHomeDataCubit, GetHomeDataStates>(
      builder: (context, state) {
        if (state is GetHomeDataLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is GetHomeDataSuccessState) {
          return ListView.builder(
            shrinkWrap: true,
            physics: BouncingScrollPhysics(),
            itemCount: state.noteModel.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorsManager.marron,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 8,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                state.noteModel[index].noteName,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.delete_outline,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                state.noteModel[index].noteHeadline,
                                style: TextStyle(
                                  color: ColorsManager.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            Text(
                              "${state.noteModel[index].time.hour.toString()} : ${state.noteModel[index].time.minute.toString()} ${state.noteModel[index].time.hour > 12 ? "PM" : "AM"}".toString(),
                              style: TextStyle(
                                color: ColorsManager.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        } else if (state is GetHomeDataErrorState) {
          return Text(state.errorMessage,style: TextStyle(
              color: Colors.white
          ),);
        }
        return SizedBox();
      },
    );
  }
}
