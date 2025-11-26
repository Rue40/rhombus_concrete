import '/grenx_main/grenx_main_util.dart';
import 'untested_table_widget.dart' show UntestedTableWidget;
import 'package:flutter/material.dart';

class UntestedTableModel extends FlutterFlowModel<UntestedTableWidget> {
  ///  Local state fields for this component.

  int? thecuberef = 0;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Bottom Sheet - addref] action in Button widget.
  int? newcuberef;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
