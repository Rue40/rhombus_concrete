import '/grenx_main/grenx_main_util.dart';
import 'addref_widget.dart' show AddrefWidget;
import 'package:flutter/material.dart';

class AddrefModel extends FlutterFlowModel<AddrefWidget> {
  ///  Local state fields for this component.

  int? thecubeno = 0;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
