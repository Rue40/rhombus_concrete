import '/grenx_main/grenx_main_util.dart';
import '/grenx_main/form_field_controller.dart';
import 'createacc_widget.dart' show CreateaccWidget;
import 'package:flutter/material.dart';

class CreateaccModel extends FlutterFlowModel<CreateaccWidget> {
  ///  Local state fields for this component.

  String password = 'test@123';

  String emailadd = 'test@rhombus.com';

  ///  State fields for stateful widgets in this component.

  // State field(s) for yourName widget.
  FocusNode? yourNameFocusNode;
  TextEditingController? yourNameTextController;
  String? Function(BuildContext, String?)? yourNameTextControllerValidator;
  // State field(s) for PhoneNumber widget.
  FocusNode? phoneNumberFocusNode;
  TextEditingController? phoneNumberTextController;
  String? Function(BuildContext, String?)? phoneNumberTextControllerValidator;
  // State field(s) for Role widget.
  String? roleValue;
  FormFieldController<String>? roleValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    yourNameFocusNode?.dispose();
    yourNameTextController?.dispose();

    phoneNumberFocusNode?.dispose();
    phoneNumberTextController?.dispose();
  }
}
