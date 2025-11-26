import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/grenx_main/grenx_main_util.dart';
import 'tested_table_widget.dart' show TestedTableWidget;
import 'package:flutter/material.dart';

class TestedTableModel extends FlutterFlowModel<TestedTableWidget> {
  ///  Local state fields for this component.

  CubetestStruct? values;
  void updateValuesStruct(Function(CubetestStruct) updateFn) {
    updateFn(values ??= CubetestStruct());
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
