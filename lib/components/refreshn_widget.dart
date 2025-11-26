import '/backend/backend.dart';
import '/grenx_main/grenx_main_theme.dart';
import '/grenx_main/grenx_main_util.dart';
import '/grenx_main/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'refreshn_model.dart';
export 'refreshn_model.dart';

class RefreshnWidget extends StatefulWidget {
  const RefreshnWidget({
    super.key,
    this.input,
  });

  final String? input;

  @override
  State<RefreshnWidget> createState() => _RefreshnWidgetState();
}

class _RefreshnWidgetState extends State<RefreshnWidget> {
  late RefreshnModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RefreshnModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 180.0, 0.0, 0.0),
        child: Container(
          width: 240.0,
          height: 250.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.0),
          ),
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              _model.newfetch = await queryConcreteCubesRecordOnce();
              FFAppState().alCubes = functions
                  .newCustomFunction(_model.newfetch?.toList())!
                  .toList()
                  .cast<CubeStruct>();
              safeSetState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Fetch complete',
                    style: TextStyle(
                      color: FlutterFlowTheme.of(context).primaryText,
                    ),
                  ),
                  duration: Duration(milliseconds: 4000),
                  backgroundColor: FlutterFlowTheme.of(context).secondary,
                ),
              );

              safeSetState(() {});
            },
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 23.0),
                  child: Lottie.asset(
                    'assets/jsons/Animation_-_1733026968079.json',
                    width: 100.0,
                    height: 100.0,
                    fit: BoxFit.cover,
                    animate: true,
                  ),
                ),
                Text(
                  valueOrDefault<String>(
                    widget.input,
                    'Try again',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily:
                            FlutterFlowTheme.of(context).bodyMediumFamily,
                        letterSpacing: 0.0,
                        useGoogleFonts: GoogleFonts.asMap().containsKey(
                            FlutterFlowTheme.of(context).bodyMediumFamily),
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
