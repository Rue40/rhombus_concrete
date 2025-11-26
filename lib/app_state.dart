import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'grenx_main/grenx_main_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      if (prefs.containsKey('ff_globalcubestate')) {
        try {
          final serializedData = prefs.getString('ff_globalcubestate') ?? '{}';
          _globalcubestate = CubegolobalstateStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _alCubes = prefs
              .getStringList('ff_alCubes')
              ?.map((x) {
                try {
                  return CubeStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _alCubes;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  int _oldref = 0;
  int get oldref => _oldref;
  set oldref(int value) {
    _oldref = value;
  }

  CubegolobalstateStruct _globalcubestate =
      CubegolobalstateStruct.fromSerializableMap(
          jsonDecode('{\"Ref\":\"8056\",\"Sample\":\"1\"}'));
  CubegolobalstateStruct get globalcubestate => _globalcubestate;
  set globalcubestate(CubegolobalstateStruct value) {
    _globalcubestate = value;
    prefs.setString('ff_globalcubestate', value.serialize());
  }

  void updateGlobalcubestateStruct(Function(CubegolobalstateStruct) updateFn) {
    updateFn(_globalcubestate);
    prefs.setString('ff_globalcubestate', _globalcubestate.serialize());
  }

  String _imageone =
      'https://firebasestorage.googleapis.com/v0/b/rhombus-25b89.appspot.com/o/imageone.png?alt=media&token=d4856ae3-93c7-4c12-8623-59c4debe7102';
  String get imageone => _imageone;
  set imageone(String value) {
    _imageone = value;
  }

  List<CubeStruct> _alCubes = [];
  List<CubeStruct> get alCubes => _alCubes;
  set alCubes(List<CubeStruct> value) {
    _alCubes = value;
    prefs.setStringList('ff_alCubes', value.map((x) => x.serialize()).toList());
  }

  void addToAlCubes(CubeStruct value) {
    alCubes.add(value);
    prefs.setStringList(
        'ff_alCubes', _alCubes.map((x) => x.serialize()).toList());
  }

  void removeFromAlCubes(CubeStruct value) {
    alCubes.remove(value);
    prefs.setStringList(
        'ff_alCubes', _alCubes.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromAlCubes(int index) {
    alCubes.removeAt(index);
    prefs.setStringList(
        'ff_alCubes', _alCubes.map((x) => x.serialize()).toList());
  }

  void updateAlCubesAtIndex(
    int index,
    CubeStruct Function(CubeStruct) updateFn,
  ) {
    alCubes[index] = updateFn(_alCubes[index]);
    prefs.setStringList(
        'ff_alCubes', _alCubes.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInAlCubes(int index, CubeStruct value) {
    alCubes.insert(index, value);
    prefs.setStringList(
        'ff_alCubes', _alCubes.map((x) => x.serialize()).toList());
  }

  List<DocumentReference> _sampleedit = [];
  List<DocumentReference> get sampleedit => _sampleedit;
  set sampleedit(List<DocumentReference> value) {
    _sampleedit = value;
  }

  void addToSampleedit(DocumentReference value) {
    sampleedit.add(value);
  }

  void removeFromSampleedit(DocumentReference value) {
    sampleedit.remove(value);
  }

  void removeAtIndexFromSampleedit(int index) {
    sampleedit.removeAt(index);
  }

  void updateSampleeditAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    sampleedit[index] = updateFn(_sampleedit[index]);
  }

  void insertAtIndexInSampleedit(int index, DocumentReference value) {
    sampleedit.insert(index, value);
  }

  List<int> _sampleeditid = [];
  List<int> get sampleeditid => _sampleeditid;
  set sampleeditid(List<int> value) {
    _sampleeditid = value;
  }

  void addToSampleeditid(int value) {
    sampleeditid.add(value);
  }

  void removeFromSampleeditid(int value) {
    sampleeditid.remove(value);
  }

  void removeAtIndexFromSampleeditid(int index) {
    sampleeditid.removeAt(index);
  }

  void updateSampleeditidAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    sampleeditid[index] = updateFn(_sampleeditid[index]);
  }

  void insertAtIndexInSampleeditid(int index, int value) {
    sampleeditid.insert(index, value);
  }

  CubeStruct _whatiswrong = CubeStruct();
  CubeStruct get whatiswrong => _whatiswrong;
  set whatiswrong(CubeStruct value) {
    _whatiswrong = value;
  }

  void updateWhatiswrongStruct(Function(CubeStruct) updateFn) {
    updateFn(_whatiswrong);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
