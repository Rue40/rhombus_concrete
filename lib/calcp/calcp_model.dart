import '/grenx_main/grenx_main_util.dart';
import 'calcp_widget.dart' show CalcpWidget;
import 'package:flutter/material.dart';

class CalcpModel extends FlutterFlowModel<CalcpWidget> {
  ///  Local state fields for this page.

  int? sampleS = 8;

  String? gradeS = 'grade not found';

  DateTime? datetestedS;

  int? cuberefS = 8888;

  bool? istested = true;

  double? loadS = 8.8;

  double? weightS;

  DateTime? datetested;

  double? cstrength = 8.8;

  double? density = 8.8;

  int? age = 8;

  bool isaved = true;

  bool istesteded = true;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for load widget.
  FocusNode? loadFocusNode;
  TextEditingController? loadTextController;
  String? Function(BuildContext, String?)? loadTextControllerValidator;
  String? _loadTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (!RegExp('^-?\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return 'Entor a number';
    }
    return null;
  }

  // State field(s) for weight widget.
  FocusNode? weightFocusNode;
  TextEditingController? weightTextController;
  String? Function(BuildContext, String?)? weightTextControllerValidator;
  String? _weightTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    if (!RegExp('^-?\\d+(\\.\\d+)?\$').hasMatch(val)) {
      return 'Entor a number';
    }
    return null;
  }

  DateTime? datePicked;
  // Stores action output result for [Custom Action - ageAction] action in testdate widget.
  int? ageA;
  // Stores action output result for [Custom Action - strengthAction] action in testdate widget.
  double? cstrengthA;
  // Stores action output result for [Custom Action - desityAction] action in testdate widget.
  double? densityA;

  @override
  void initState(BuildContext context) {
    loadTextControllerValidator = _loadTextControllerValidator;
    weightTextControllerValidator = _weightTextControllerValidator;
  }

  @override
  void dispose() {
    loadFocusNode?.dispose();
    loadTextController?.dispose();

    weightFocusNode?.dispose();
    weightTextController?.dispose();
  }
}
