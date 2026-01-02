import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'signup_widget.dart' show SignupWidget;
import 'package:flutter/material.dart';

class SignupModel extends FlutterFlowModel<SignupWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for signupemail widget.
  FocusNode? signupemailFocusNode;
  TextEditingController? signupemailTextController;
  String? Function(BuildContext, String?)? signupemailTextControllerValidator;
  // State field(s) for passwordsignup widget.
  FocusNode? passwordsignupFocusNode;
  TextEditingController? passwordsignupTextController;
  late bool passwordsignupVisibility;
  String? Function(BuildContext, String?)?
      passwordsignupTextControllerValidator;
  // State field(s) for reenterpssignup widget.
  FocusNode? reenterpssignupFocusNode;
  TextEditingController? reenterpssignupTextController;
  late bool reenterpssignupVisibility;
  String? Function(BuildContext, String?)?
      reenterpssignupTextControllerValidator;

  @override
  void initState(BuildContext context) {
    passwordsignupVisibility = false;
    reenterpssignupVisibility = false;
  }

  @override
  void dispose() {
    signupemailFocusNode?.dispose();
    signupemailTextController?.dispose();

    passwordsignupFocusNode?.dispose();
    passwordsignupTextController?.dispose();

    reenterpssignupFocusNode?.dispose();
    reenterpssignupTextController?.dispose();
  }
}
