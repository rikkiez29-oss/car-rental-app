import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'loginpage_widget.dart' show LoginpageWidget;
import 'package:flutter/material.dart';

class LoginpageModel extends FlutterFlowModel<LoginpageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for usernamelogin widget.
  FocusNode? usernameloginFocusNode;
  TextEditingController? usernameloginTextController;
  String? Function(BuildContext, String?)? usernameloginTextControllerValidator;
  // State field(s) for emaillogin widget.
  FocusNode? emailloginFocusNode;
  TextEditingController? emailloginTextController;
  String? Function(BuildContext, String?)? emailloginTextControllerValidator;
  // State field(s) for pslogin widget.
  FocusNode? psloginFocusNode;
  TextEditingController? psloginTextController;
  String? Function(BuildContext, String?)? psloginTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    usernameloginFocusNode?.dispose();
    usernameloginTextController?.dispose();

    emailloginFocusNode?.dispose();
    emailloginTextController?.dispose();

    psloginFocusNode?.dispose();
    psloginTextController?.dispose();
  }
}
