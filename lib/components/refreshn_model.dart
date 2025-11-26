import '/backend/backend.dart';
import '/grenx_main/grenx_main_util.dart';
import 'refreshn_widget.dart' show RefreshnWidget;
import 'package:flutter/material.dart';

class RefreshnModel extends FlutterFlowModel<RefreshnWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Column widget.
  List<ConcreteCubesRecord>? newfetch;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
