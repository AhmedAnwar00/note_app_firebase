import '../../../core/data/note_model.dart';

class GetHomeDataStates {}

class GetHomeDataInitialState extends GetHomeDataStates {}

class GetHomeDataLoadingState extends GetHomeDataStates {}

class GetHomeDataSuccessState extends GetHomeDataStates {
  List <NoteModel> noteModel;
  GetHomeDataSuccessState({required this.noteModel});

}

class GetHomeDataErrorState extends GetHomeDataStates {
  final String errorMessage;
  GetHomeDataErrorState({
    required this.errorMessage,
  });
}