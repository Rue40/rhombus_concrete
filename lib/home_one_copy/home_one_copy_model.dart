import '/backend/backend.dart';
import '/components/untested_widget.dart';
import '/grenx_main/grenx_main_data_table.dart';
import '/grenx_main/grenx_main_util.dart';
import 'home_one_copy_widget.dart' show HomeOneCopyWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class HomeOneCopyModel extends FlutterFlowModel<HomeOneCopyWidget> {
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
  TabController? tabBarController1;
  int get tabBarCurrentIndex1 =>
      tabBarController1 != null ? tabBarController1!.index : 0;

  // Stores action output result for [Bottom Sheet - untestedTable] action in Container widget.
  int? samplecuberef;
  DateTime? datePicked;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ConcreteCubesRecord>? serchsample;
  // Stores action output result for [Bottom Sheet - clientview] action in Container widget.
  int? output;
  // State field(s) for TabBar widget.
  TabController? tabBarController2;
  int get tabBarCurrentIndex2 =>
      tabBarController2 != null ? tabBarController2!.index : 0;

  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<CubeStruct>();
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
    tabBarController1?.dispose();
    tabBarController2?.dispose();
    paginatedDataTableController.dispose();
  }
}
