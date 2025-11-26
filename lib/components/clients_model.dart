import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/grenx_main/grenx_main_util.dart';
import 'clients_widget.dart' show ClientsWidget;
import 'package:flutter/material.dart';

class ClientsModel extends FlutterFlowModel<ClientsWidget> {
  ///  Local state fields for this component.

  List<SamplenamexStruct> clientscomst = [];
  void addToClientscomst(SamplenamexStruct item) => clientscomst.add(item);
  void removeFromClientscomst(SamplenamexStruct item) =>
      clientscomst.remove(item);
  void removeAtIndexFromClientscomst(int index) => clientscomst.removeAt(index);
  void insertAtIndexInClientscomst(int index, SamplenamexStruct item) =>
      clientscomst.insert(index, item);
  void updateClientscomstAtIndex(
          int index, Function(SamplenamexStruct) updateFn) =>
      clientscomst[index] = updateFn(clientscomst[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Bottom Sheet - addclient] action in Button widget.
  List<SamplenamexStruct>? clienschange;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
