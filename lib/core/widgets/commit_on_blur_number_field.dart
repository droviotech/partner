import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 数字输入期间只保留文本，失焦或键盘完成后才提交一次。
class CommitOnBlurNumberField extends StatefulWidget {
  const CommitOnBlurNumberField({
    super.key,
    required this.fieldKey,
    required this.controller,
    required this.onCommitted,
    this.decoration,
    this.inputFormatters,
    this.textAlign,
  });

  final Key? fieldKey;
  final TextEditingController controller;
  final ValueChanged<String> onCommitted;
  final InputDecoration? decoration;
  final List<TextInputFormatter>? inputFormatters;
  final TextAlign? textAlign;

  @override
  State<CommitOnBlurNumberField> createState() =>
      _CommitOnBlurNumberFieldState();
}

class _CommitOnBlurNumberFieldState extends State<CommitOnBlurNumberField> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChanged);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChanged)
      ..dispose();
    super.dispose();
  }

  void _handleFocusChanged() {
    if (!_focusNode.hasFocus) {
      widget.onCommitted(widget.controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      key: widget.fieldKey,
      controller: widget.controller,
      focusNode: _focusNode,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: widget.inputFormatters,
      decoration: widget.decoration,
      textAlign: widget.textAlign ?? TextAlign.start,
      onSubmitted: (_) => _focusNode.unfocus(),
      onTapOutside: (_) => _focusNode.unfocus(),
    );
  }
}
