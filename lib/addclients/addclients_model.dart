import '/grenx_main/grenx_main_util.dart';
import 'addclients_widget.dart' show AddclientsWidget;
import 'package:flutter/material.dart';

class AddclientsModel extends FlutterFlowModel<AddclientsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
  }
}
