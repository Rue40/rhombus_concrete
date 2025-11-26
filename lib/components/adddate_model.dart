import '/grenx_main/grenx_main_util.dart';
import 'adddate_widget.dart' show AdddateWidget;
import 'package:flutter/material.dart';

class AdddateModel extends FlutterFlowModel<AdddateWidget> {
  ///  Local state fields for this component.

  DateTime? date;

  List<int> listofinderes = [];
  void addToListofinderes(int item) => listofinderes.add(item);
  void removeFromListofinderes(int item) => listofinderes.remove(item);
  void removeAtIndexFromListofinderes(int index) =>
      listofinderes.removeAt(index);
  void insertAtIndexInListofinderes(int index, int item) =>
      listofinderes.insert(index, item);
  void updateListofinderesAtIndex(int index, Function(int) updateFn) =>
      listofinderes[index] = updateFn(listofinderes[index]);

  List<DocumentReference> cuberef = [];
  void addToCuberef(DocumentReference item) => cuberef.add(item);
  void removeFromCuberef(DocumentReference item) => cuberef.remove(item);
  void removeAtIndexFromCuberef(int index) => cuberef.removeAt(index);
  void insertAtIndexInCuberef(int index, DocumentReference item) =>
      cuberef.insert(index, item);
  void updateCuberefAtIndex(int index, Function(DocumentReference) updateFn) =>
      cuberef[index] = updateFn(cuberef[index]);

  List<int> listofsampleid = [];
  void addToListofsampleid(int item) => listofsampleid.add(item);
  void removeFromListofsampleid(int item) => listofsampleid.remove(item);
  void removeAtIndexFromListofsampleid(int index) =>
      listofsampleid.removeAt(index);
  void insertAtIndexInListofsampleid(int index, int item) =>
      listofsampleid.insert(index, item);
  void updateListofsampleidAtIndex(int index, Function(int) updateFn) =>
      listofsampleid[index] = updateFn(listofsampleid[index]);

  ///  State fields for stateful widgets in this component.

  DateTime? datePicked;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
