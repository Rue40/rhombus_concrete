import '/backend/backend.dart';
import '/components/navweb_widget.dart';
import '/grenx_main/grenx_main_util.dart';
import 'dashting_widget.dart' show DashtingWidget;
import 'package:flutter/material.dart';

class DashtingModel extends FlutterFlowModel<DashtingWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navweb component.
  late NavwebModel navwebModel;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ConcreteCubesRecord>? usememasha;
  // Stores action output result for [Custom Action - sheet] action in Button widget.
  String? link;
  DateTime? datePicked;

  @override
  void initState(BuildContext context) {
    navwebModel = createModel(context, () => NavwebModel());
  }

  @override
  void dispose() {
    navwebModel.dispose();
  }
}
