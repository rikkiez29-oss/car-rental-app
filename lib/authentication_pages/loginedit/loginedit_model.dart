import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'loginedit_widget.dart' show LogineditWidget;
import 'package:flutter/material.dart';

class LogineditModel extends FlutterFlowModel<LogineditWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadedPhotoUrl = false;
  FFUploadedFile uploadedLocalFile_uploadedPhotoUrl =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedPhotoUrl = '';

  // State field(s) for usernameloginedit widget.
  FocusNode? usernamelogineditFocusNode;
  TextEditingController? usernamelogineditTextController;
  String? Function(BuildContext, String?)?
      usernamelogineditTextControllerValidator;
  // State field(s) for emailloginedit widget.
  FocusNode? emaillogineditFocusNode;
  TextEditingController? emaillogineditTextController;
  String? Function(BuildContext, String?)?
      emaillogineditTextControllerValidator;
  // State field(s) for psloginedit widget.
  FocusNode? pslogineditFocusNode;
  TextEditingController? pslogineditTextController;
  late bool pslogineditVisibility;
  String? Function(BuildContext, String?)? pslogineditTextControllerValidator;
  // State field(s) for reenpsloginedit widget.
  FocusNode? reenpslogineditFocusNode;
  TextEditingController? reenpslogineditTextController;
  late bool reenpslogineditVisibility;
  String? Function(BuildContext, String?)?
      reenpslogineditTextControllerValidator;

  @override
  void initState(BuildContext context) {
    pslogineditVisibility = false;
    reenpslogineditVisibility = false;
  }

  @override
  void dispose() {
    usernamelogineditFocusNode?.dispose();
    usernamelogineditTextController?.dispose();

    emaillogineditFocusNode?.dispose();
    emaillogineditTextController?.dispose();

    pslogineditFocusNode?.dispose();
    pslogineditTextController?.dispose();

    reenpslogineditFocusNode?.dispose();
    reenpslogineditTextController?.dispose();
  }
}
