import '/backend/backend.dart';
import '/grenx_main/grenx_main_drop_down.dart';
import '/grenx_main/grenx_main_theme.dart';
import '/grenx_main/grenx_main_util.dart';
import '/grenx_main/grenx_main_widgets.dart';
import '/grenx_main/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'addgrade_model.dart';
export 'addgrade_model.dart';

class AddgradeWidget extends StatefulWidget {
  const AddgradeWidget({
    super.key,
    required this.listofsampleid,
    required this.listofappid,
    required this.listofref,
    int? sample,
  }) : this.sample = sample ?? 0;

  final List<int>? listofsampleid;
  final List<int>? listofappid;
  final List<DocumentReference>? listofref;
  final int sample;

  @override
  State<AddgradeWidget> createState() => _AddgradeWidgetState();
}

class _AddgradeWidgetState extends State<AddgradeWidget> {
  late AddgradeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddgradeModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.sampleids = widget.listofsampleid!.toList().cast<int>();
      _model.applistid = widget.listofappid!.toList().cast<int>();
      _model.cuberfs = widget.listofref!.toList().cast<DocumentReference>();
      _model.sample = widget.sample;
      _model.classcomp = FFAppState()
          .alCubes
          .where((e) => widget.sample == e.sample)
          .toList()
          .firstOrNull!
          .gradeofConcrete;
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Stack(
      children: [
        Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 2.0),
            child: Container(
              width: double.infinity,
              height: 245.0,
              constraints: BoxConstraints(
                maxWidth: 500.0,
              ),
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 5.0,
                    color: Color(0x162D3A21),
                    offset: Offset(
                      0.0,
                      3.0,
                    ),
                  )
                ],
                borderRadius: BorderRadius.circular(22.0),
              ),
              child: Padding(
                padding: EdgeInsets.all(18.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(1.0, -1.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          Navigator.pop(context, _model.classcomp);
                        },
                        child: Icon(
                          Icons.close_rounded,
                          color: FlutterFlowTheme.of(context).primaryText,
                          size: 24.0,
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, -1.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: Text(
                          'Changing  Grade of  Samle${widget.sample.toString()}',
                          style: FlutterFlowTheme.of(context)
                              .titleLarge
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .titleLargeFamily,
                                letterSpacing: 0.0,
                                useGoogleFonts: GoogleFonts.asMap().containsKey(
                                    FlutterFlowTheme.of(context)
                                        .titleLargeFamily),
                              ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                      child: FlutterFlowDropDown<String>(
                        controller: _model.clasValueController ??=
                            FormFieldController<String>(null),
                        options: [
                          'C15',
                          'C20',
                          'C25',
                          'C30',
                          'C35',
                          'C40',
                          'C45',
                          'C50'
                        ],
                        onChanged: (val) =>
                            safeSetState(() => _model.clasValue = val),
                        width: double.infinity,
                        height: 56.0,
                        textStyle: FlutterFlowTheme.of(context)
                            .bodyMedium
                            .override(
                              fontFamily:
                                  FlutterFlowTheme.of(context).bodyMediumFamily,
                              letterSpacing: 0.0,
                              useGoogleFonts: GoogleFonts.asMap().containsKey(
                                  FlutterFlowTheme.of(context)
                                      .bodyMediumFamily),
                            ),
                        hintText: 'Grade of Concrete (N/mm²)',
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: FlutterFlowTheme.of(context).secondaryText,
                          size: 24.0,
                        ),
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        elevation: 2.0,
                        borderColor: FlutterFlowTheme.of(context).alternate,
                        borderWidth: 2.0,
                        borderRadius: 24.0,
                        margin: EdgeInsetsDirectional.fromSTEB(
                            16.0, 4.0, 16.0, 4.0),
                        hidesUnderline: true,
                        isOverButton: true,
                        isSearchable: false,
                        isMultiSelect: false,
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 25.0, 0.0, 0.0),
                      child: FFButtonWidget(
                        onPressed: () async {
                          FFAppState().sampleedit = widget.listofref!
                              .toList()
                              .cast<DocumentReference>();
                          FFAppState().sampleeditid =
                              widget.listofappid!.toList().cast<int>();
                          FFAppState().update(() {});
                          while (_model.applistid.length >= 1) {
                            FFAppState().updateAlCubesAtIndex(
                              widget.listofappid!.firstOrNull!,
                              (e) => e..gradeofConcrete = _model.clasValue,
                            );
                            _model.updatePage(() {});
                            _model.removeFromApplistid(
                                _model.sampleids.firstOrNull!);
                            safeSetState(() {});
                          }
                          while (_model.cuberfs.length >= 1) {
                            await _model.cuberfs.firstOrNull!
                                .update(createConcreteCubesRecordData(
                              gradeOfConcrete: _model.clasValue,
                            ));
                            _model
                                .removeFromCuberfs(_model.cuberfs.firstOrNull!);
                            safeSetState(() {});
                          }
                          _model.classcomp = _model.clasValue!;
                          safeSetState(() {});
                          Navigator.pop(context, _model.clasValue);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                valueOrDefault<String>(
                                  'Class of concrete  for Sample ${widget.sample.toString()}  has been chaned to  ${valueOrDefault<String>(
                                    _model.clasValue,
                                    'C25',
                                  )}.',
                                  'Done',
                                ),
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).secondary,
                            ),
                          );
                        },
                        text: 'Done',
                        options: FFButtonOptions(
                          width: 90.0,
                          height: 40.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: FlutterFlowTheme.of(context).success,
                          textStyle: FlutterFlowTheme.of(context)
                              .titleSmall
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .titleSmallFamily,
                                color: Colors.white,
                                letterSpacing: 0.0,
                                useGoogleFonts: GoogleFonts.asMap().containsKey(
                                    FlutterFlowTheme.of(context)
                                        .titleSmallFamily),
                              ),
                          elevation: 2.0,
                          borderSide: BorderSide(
                            color: Colors.transparent,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
