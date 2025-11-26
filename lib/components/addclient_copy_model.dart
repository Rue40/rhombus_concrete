import '/backend/backend.dart';
import '/grenx_main/grenx_main_util.dart';
import 'addclient_copy_widget.dart' show AddclientCopyWidget;
import 'package:flutter/material.dart';

class AddclientCopyModel extends FlutterFlowModel<AddclientCopyWidget> {
  ///  Local state fields for this component.

  List<int> listofsampid = [];
  void addToListofsampid(int item) => listofsampid.add(item);
  void removeFromListofsampid(int item) => listofsampid.remove(item);
  void removeAtIndexFromListofsampid(int index) => listofsampid.removeAt(index);
  void insertAtIndexInListofsampid(int index, int item) =>
      listofsampid.insert(index, item);
  void updateListofsampidAtIndex(int index, Function(int) updateFn) =>
      listofsampid[index] = updateFn(listofsampid[index]);

  List<int> listofappid = [];
  void addToListofappid(int item) => listofappid.add(item);
  void removeFromListofappid(int item) => listofappid.remove(item);
  void removeAtIndexFromListofappid(int index) => listofappid.removeAt(index);
  void insertAtIndexInListofappid(int index, int item) =>
      listofappid.insert(index, item);
  void updateListofappidAtIndex(int index, Function(int) updateFn) =>
      listofappid[index] = updateFn(listofappid[index]);

  List<DocumentReference> listofref = [];
  void addToListofref(DocumentReference item) => listofref.add(item);
  void removeFromListofref(DocumentReference item) => listofref.remove(item);
  void removeAtIndexFromListofref(int index) => listofref.removeAt(index);
  void insertAtIndexInListofref(int index, DocumentReference item) =>
      listofref.insert(index, item);
  void updateListofrefAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      listofref[index] = updateFn(listofref[index]);

  List<SamplenamexStruct> clientdetailslist = [];
  void addToClientdetailslist(SamplenamexStruct item) =>
      clientdetailslist.add(item);
  void removeFromClientdetailslist(SamplenamexStruct item) =>
      clientdetailslist.remove(item);
  void removeAtIndexFromClientdetailslist(int index) =>
      clientdetailslist.removeAt(index);
  void insertAtIndexInClientdetailslist(int index, SamplenamexStruct item) =>
      clientdetailslist.insert(index, item);
  void updateClientdetailslistAtIndex(
          int index, Function(SamplenamexStruct) updateFn) =>
      clientdetailslist[index] = updateFn(clientdetailslist[index]);

  ///  State fields for stateful widgets in this component.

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

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    clientsFocusNode?.dispose();
    clientsTextController?.dispose();

    sitelocationFocusNode?.dispose();
    sitelocationTextController?.dispose();

    castpoinFocusNode?.dispose();
    castpoinTextController?.dispose();
  }
}
