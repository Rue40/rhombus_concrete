import '/backend/backend.dart';
import '/components/untested_widget.dart';
import '/grenx_main/grenx_main_util.dart';
import 'home_one_widget.dart' show HomeOneWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class HomeOneModel extends FlutterFlowModel<HomeOneWidget> {
  ///  Local state fields for this page.

  bool isfetch = true;

  List<CubeStruct> sampletings = [];
  void addToSampletings(CubeStruct item) => sampletings.add(item);
  void removeFromSampletings(CubeStruct item) => sampletings.remove(item);
  void removeAtIndexFromSampletings(int index) => sampletings.removeAt(index);
  void insertAtIndexInSampletings(int index, CubeStruct item) =>
      sampletings.insert(index, item);
  void updateSampletingsAtIndex(int index, Function(CubeStruct) updateFn) =>
      sampletings[index] = updateFn(sampletings[index]);

  DateTime? searchdate;

  int searchresult = 0;

  List<int> indexinlis = [];
  void addToIndexinlis(int item) => indexinlis.add(item);
  void removeFromIndexinlis(int item) => indexinlis.remove(item);
  void removeAtIndexFromIndexinlis(int index) => indexinlis.removeAt(index);
  void insertAtIndexInIndexinlis(int index, int item) =>
      indexinlis.insert(index, item);
  void updateIndexinlisAtIndex(int index, Function(int) updateFn) =>
      indexinlis[index] = updateFn(indexinlis[index]);

  int? oldcubeef;

  bool samplefetch = true;

  int? onepgitemno = 25;

  int? twopgno;

  int? oldint;

  int? newint;

  FetchStruct? testedtab;
  void updateTestedtabStruct(Function(FetchStruct) updateFn) {
    updateFn(testedtab ??= FetchStruct());
  }

  FetchStruct? untestedtab;
  void updateUntestedtabStruct(Function(FetchStruct) updateFn) {
    updateFn(untestedtab ??= FetchStruct());
  }

  FetchStruct? samptab;
  void updateSamptabStruct(Function(FetchStruct) updateFn) {
    updateFn(samptab ??= FetchStruct());
  }

  List<CubeStruct> deletelist = [];
  void addToDeletelist(CubeStruct item) => deletelist.add(item);
  void removeFromDeletelist(CubeStruct item) => deletelist.remove(item);
  void removeAtIndexFromDeletelist(int index) => deletelist.removeAt(index);
  void insertAtIndexInDeletelist(int index, CubeStruct item) =>
      deletelist.insert(index, item);
  void updateDeletelistAtIndex(int index, Function(CubeStruct) updateFn) =>
      deletelist[index] = updateFn(deletelist[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in FloatingActionButton widget.
  CubesstateRecord? globalstate;
  // Stores action output result for [Bottom Sheet - create] action in FloatingActionButton widget.
  List<CubeStruct>? newcubes;
  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController;

  // Model for untested component.
  late UntestedModel untestedModel;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ConcreteCubesRecord>? sheetdetails;
  // Stores action output result for [Custom Action - sheet] action in Button widget.
  String? linosheet;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;

  // Stores action output result for [Bottom Sheet - untestedTable] action in Container widget.
  int? samplecuberef;
  DateTime? datePicked;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ConcreteCubesRecord>? serchsample;
  // Stores action output result for [Bottom Sheet - addgrade] action in IconButton widget.
  String? newclassCopy;
  // Stores action output result for [Firestore Query - Query a collection] action in IconButton widget.
  List<ConcreteCubesRecord>? allish;

  @override
  void initState(BuildContext context) {
    untestedModel = createModel(context, () => UntestedModel());
  }

  @override
  void dispose() {
    expandableExpandableController.dispose();
    untestedModel.dispose();
    tabBarController?.dispose();
  }
}
