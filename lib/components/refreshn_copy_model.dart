import '/backend/backend.dart';
import '/grenx_main/grenx_main_util.dart';
import 'refreshn_copy_widget.dart' show RefreshnCopyWidget;
import 'package:flutter/material.dart';

class RefreshnCopyModel extends FlutterFlowModel<RefreshnCopyWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Column widget.
  List<ConcreteCubesRecord>? newfetch;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
