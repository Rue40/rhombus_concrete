import '/backend/backend.dart';
import '/grenx_main/grenx_main_util.dart';
import '/grenx_main/form_field_controller.dart';
import 'print_widget.dart' show PrintWidget;
import 'package:flutter/material.dart';

class PrintModel extends FlutterFlowModel<PrintWidget> {
  ///  Local state fields for this page.

  List<String> clientlist = ['Hello World', 'Hello World', 'Hello World'];
  void addToClientlist(String item) => clientlist.add(item);
  void removeFromClientlist(String item) => clientlist.remove(item);
  void removeAtIndexFromClientlist(int index) => clientlist.removeAt(index);
  void insertAtIndexInClientlist(int index, String item) =>
      clientlist.insert(index, item);
  void updateClientlistAtIndex(int index, Function(String) updateFn) =>
      clientlist[index] = updateFn(clientlist[index]);

  bool iscube = true;

  CubeStruct? cube;
  void updateCubeStruct(Function(CubeStruct) updateFn) {
    updateFn(cube ??= CubeStruct());
  }

  SamplenamexStruct? clientx;
  void updateClientxStruct(Function(SamplenamexStruct) updateFn) {
    updateFn(clientx ??= SamplenamexStruct());
  }

  List<CubeStruct> cuberef = [];
  void addToCuberef(CubeStruct item) => cuberef.add(item);
  void removeFromCuberef(CubeStruct item) => cuberef.remove(item);
  void removeAtIndexFromCuberef(int index) => cuberef.removeAt(index);
  void insertAtIndexInCuberef(int index, CubeStruct item) =>
      cuberef.insert(index, item);
  void updateCuberefAtIndex(int index, Function(CubeStruct) updateFn) =>
      cuberef[index] = updateFn(cuberef[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ConcreteCubesRecord>? use;
  // Stores action output result for [Custom Action - printAction] action in Button widget.
  String? urlerror;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ConcreteCubesRecord>? usesheet;
  // Stores action output result for [Custom Action - clientsheet] action in Button widget.
  String? urlsheet;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
