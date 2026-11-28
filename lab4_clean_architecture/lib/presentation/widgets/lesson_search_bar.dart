import 'package:flutter/material.dart';

import '../theme/course_style.dart';

class LessonSearchBar extends StatefulWidget {
  final String initialText;
  final ValueChanged<String> onChanged;

  const LessonSearchBar({
    super.key,
    this.initialText = '',
    required this.onChanged,
  });

  @override
  State<LessonSearchBar> createState() => _LessonSearchBarState();
}

class _LessonSearchBarState extends State<LessonSearchBar> {
  late final TextEditingController _controller =
  TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: (v) {
        widget.onChanged(v);
        setState(() {});
      },
      style: CourseStyle.text(15, FontWeight.w400, CourseStyle.textDark),
      decoration: InputDecoration(
        hintText: 'Search lessons',
        hintStyle: CourseStyle.text(15, FontWeight.w400, CourseStyle.textGrey),
        prefixIcon: const Icon(Icons.search, color: CourseStyle.textGrey),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
          icon: const Icon(Icons.close, size: 18),
          color: CourseStyle.textGrey,
          onPressed: _clear,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}