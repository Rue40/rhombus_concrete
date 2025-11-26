import '/grenx_main/grenx_main_util.dart';
import 'sampleview_widget.dart' show SampleviewWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class SampleviewModel extends FlutterFlowModel<SampleviewWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    expandableExpandableController.dispose();
  }
}
