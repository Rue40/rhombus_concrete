import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/grenx_main/grenx_main_util.dart';
import 'clientview_widget.dart' show ClientviewWidget;
import 'package:flutter/material.dart';

class ClientviewModel extends FlutterFlowModel<ClientviewWidget> {
  ///  Local state fields for this component.

  String grade = 'Grade';

  DateTime? datecasted;

  List<SamplenamexStruct> clientlist = [];
  void addToClientlist(SamplenamexStruct item) => clientlist.add(item);
  void removeFromClientlist(SamplenamexStruct item) => clientlist.remove(item);
  void removeAtIndexFromClientlist(int index) => clientlist.removeAt(index);
  void insertAtIndexInClientlist(int index, SamplenamexStruct item) =>
      clientlist.insert(index, item);
  void updateClientlistAtIndex(
          int index, Function(SamplenamexStruct) updateFn) =>
      clientlist[index] = updateFn(clientlist[index]);

  int? totalcubes = 2;

  int? untestedcubes = 1;

  int? testedcubes = 2;

  bool? isloaded;

  List<CubeStruct> editedcubes = [];
  void addToEditedcubes(CubeStruct item) => editedcubes.add(item);
  void removeFromEditedcubes(CubeStruct item) => editedcubes.remove(item);
  void removeAtIndexFromEditedcubes(int index) => editedcubes.removeAt(index);
  void insertAtIndexInEditedcubes(int index, CubeStruct item) =>
      editedcubes.insert(index, item);
  void updateEditedcubesAtIndex(int index, Function(CubeStruct) updateFn) =>
      editedcubes[index] = updateFn(editedcubes[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Bottom Sheet - adddate] action in Text widget.
  DateTime? newdate;
  // Stores action output result for [Bottom Sheet - addclient] action in Button widget.
  List<SamplenamexStruct>? clienschange;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
