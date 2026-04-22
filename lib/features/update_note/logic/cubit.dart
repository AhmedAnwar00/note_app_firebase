import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutteronline/features/update_note/logic/state.dart';

import '../../../core/data/note_model.dart';

class UpdateNoteCubit extends Cubit <UpdateNoteStates> {
  UpdateNoteCubit () : super (UpdateNoteInitialState());

  Future updateNote ({required String id, required NoteModel updatedNote}) async {
    emit( UpdateNoteLoadingState());
    try {
      await FirebaseFirestore.instance.collection("notes").doc(id).update(updatedNote.toJson());
      emit(UpdateNoteSuccessState());

    }catch (e){
      emit(UpdateNoteErrorState(errorMessage: e.toString()));
    }
  }
}