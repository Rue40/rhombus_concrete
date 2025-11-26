import '/backend/backend.dart';
import '/grenx_main/grenx_main_util.dart';
import '/grenx_main/form_field_controller.dart';
import 'create_widget.dart' show CreateWidget;
import 'package:flutter/material.dart';

class CreateModel extends FlutterFlowModel<CreateWidget> {
  ///  Local state fields for this component.

  DateTime? datecasted;

  int? cuuberef = 0;

  String clientcheck = 'ClientCheck';

  List<SamplenamexStruct> listofClients = [];
  void addToListofClients(SamplenamexStruct item) => listofClients.add(item);
  void removeFromListofClients(SamplenamexStruct item) =>
      listofClients.remove(item);
  void removeAtIndexFromListofClients(int index) =>
      listofClients.removeAt(index);
  void insertAtIndexInListofClients(int index, SamplenamexStruct item) =>
      listofClients.insert(index, item);
  void updateListofClientsAtIndex(
          int index, Function(SamplenamexStruct) updateFn) =>
      listofClients[index] = updateFn(listofClients[index]);

  DocumentReference? globalcopstate;

  CubegolobalstateStruct? globalstateval;
  void updateGlobalstatevalStruct(Function(CubegolobalstateStruct) updateFn) {
    updateFn(globalstateval ??= CubegolobalstateStruct());
  }

  List<CubeStruct> created = [];
  void addToCreated(CubeStruct item) => created.add(item);
  void removeFromCreated(CubeStruct item) => created.remove(item);
  void removeAtIndexFromCreated(int index) => created.removeAt(index);
  void insertAtIndexInCreated(int index, CubeStruct item) =>
      created.insert(index, item);
  void updateCreatedAtIndex(int index, Function(CubeStruct) updateFn) =>
      created[index] = updateFn(created[index]);

  DocumentReference? gstateref;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Firestore Query - Query a collection] action in create widget.
  CubesstateRecord? gllobalstatex;
  // Stores action output result for [Bottom Sheet - changesampleno] action in Icon widget.
  CubegolobalstateStruct? newsampleno;
  // State field(s) for Clas widget.
  String? clasValue;
  FormFieldController<String>? clasValueController;
  // State field(s) for noOfcubes widget.
  FocusNode? noOfcubesFocusNode;
  TextEditingController? noOfcubesTextController;
  String? Function(BuildContext, String?)? noOfcubesTextControllerValidator;
  // State field(s) for clients widget.
  FocusNode? clientsFocusNode;
  TextEditingController? clientsTextController;
  String? Function(BuildContext, String?)? clientsTextControllerValidator;
  // State field(s) for sitelocation widget.
  FocusNode? sitelocationFocusNode;
  TextEditingController? sitelocationTextController;
  String? Function(BuildContext, String?)? sitelocationTextControllerValidator;
  // State field(s) for castpoin widget.
  FocusNode? castpoinFocusNode;
  TextEditingController? castpoinTextController;
  String? Function(BuildContext, String?)? castpoinTextControllerValidator;
  DateTime? datePicked;
  // Stores action output result for [Validate Form] action in testbutton widget.
  bool? asw;
  // Stores action output result for [Custom Action - samplenameAction] action in testbutton widget.
  int? samplemain;
  // Stores action output result for [Custom Action - typechangingAction] action in testbutton widget.
  int? intnoofcubes;
  // Stores action output result for [Custom Action - createcuberefAction] action in testbutton widget.
  RefIntervalStruct? mainref;
  // Stores action output result for [Custom Action - loopcheckAction] action in testbutton widget.
  int? loopref;
  // Stores action output result for [Backend Call - Create Document] action in testbutton widget.
  ConcreteCubesRecord? createddoc;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    noOfcubesFocusNode?.dispose();
    noOfcubesTextController?.dispose();

    clientsFocusNode?.dispose();
    clientsTextController?.dispose();

    sitelocationFocusNode?.dispose();
    sitelocationTextController?.dispose();

    castpoinFocusNode?.dispose();
    castpoinTextController?.dispose();
  }
}
