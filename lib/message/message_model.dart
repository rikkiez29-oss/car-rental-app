import '/flutter_flow/flutter_flow_util.dart';
import 'message_widget.dart' show MessageWidget;
import 'package:flutter/material.dart';

class MessageModel extends FlutterFlowModel<MessageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for textController widget.
  FocusNode? textControllerFocusNode;
  TextEditingController? textControllerTextController;
  String? Function(BuildContext, String?)?
      textControllerTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textControllerFocusNode?.dispose();
    textControllerTextController?.dispose();
  }
}
