import '/grenx_main/grenx_main_util.dart';
import '/grenx_main/form_field_controller.dart';
import 'addgrade_widget.dart' show AddgradeWidget;
import 'package:flutter/material.dart';

class AddgradeModel extends FlutterFlowModel<AddgradeWidget> {
  ///  Local state fields for this component.

  List<int> sampleids = [];
  void addToSampleids(int item) => sampleids.add(item);
  void removeFromSampleids(int item) => sampleids.remove(item);
  void removeAtIndexFromSampleids(int index) => sampleids.removeAt(index);
  void insertAtIndexInSampleids(int index, int item) =>
      sampleids.insert(index, item);
  void updateSampleidsAtIndex(int index, Function(int) updateFn) =>
      sampleids[index] = updateFn(sampleids[index]);

  List<int> applistid = [];
  void addToApplistid(int item) => applistid.add(item);
  void removeFromApplistid(int item) => applistid.remove(item);
  void removeAtIndexFromApplistid(int index) => applistid.removeAt(index);
  void insertAtIndexInApplistid(int index, int item) =>
      applistid.insert(index, item);
  void updateApplistidAtIndex(int index, Function(int) updateFn) =>
      applistid[index] = updateFn(applistid[index]);

  List<DocumentReference> cuberfs = [];
  void addToCuberfs(DocumentReference item) => cuberfs.add(item);
  void removeFromCuberfs(DocumentReference item) => cuberfs.remove(item);
  void removeAtIndexFromCuberfs(int index) => cuberfs.removeAt(index);
  void insertAtIndexInCuberfs(int index, DocumentReference item) =>
      cuberfs.insert(index, item);
  void updateCuberfsAtIndex(int index, Function(DocumentReference) updateFn) =>
      cuberfs[index] = updateFn(cuberfs[index]);

  int? sample;

  String classcomp = 'null';

  ///  State fields for stateful widgets in this component.

  // State field(s) for Clas widget.
  String? clasValue;
  FormFieldController<String>? clasValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
