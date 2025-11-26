import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/grenx_main/grenx_main_util.dart';
import 'dropdownsample_widget.dart' show DropdownsampleWidget;
import 'package:flutter/material.dart';

class DropdownsampleModel extends FlutterFlowModel<DropdownsampleWidget> {
  ///  Local state fields for this component.

  List<CubeStruct> editcube = [];
  void addToEditcube(CubeStruct item) => editcube.add(item);
  void removeFromEditcube(CubeStruct item) => editcube.remove(item);
  void removeAtIndexFromEditcube(int index) => editcube.removeAt(index);
  void insertAtIndexInEditcube(int index, CubeStruct item) =>
      editcube.insert(index, item);
  void updateEditcubeAtIndex(int index, Function(CubeStruct) updateFn) =>
      editcube[index] = updateFn(editcube[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Bottom Sheet - adddate] action in replaceWidget widget.
  DateTime? date;
  // Stores action output result for [Bottom Sheet - addgrade] action in convertComponent widget.
  String? grade;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
