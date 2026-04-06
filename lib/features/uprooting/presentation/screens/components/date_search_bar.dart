import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';

class DateSearchBar extends StatefulWidget {
  final ValueChanged<String?> onDateChanged;

  const DateSearchBar({super.key, required this.onDateChanged});

  @override
  State<DateSearchBar> createState() => _DateSearchBarState();
}

class _DateSearchBarState extends State<DateSearchBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.blueGreen,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final year = picked.year.toString();
      final month = picked.month.toString().padLeft(2, '0');
      final day = picked.day.toString().padLeft(2, '0');
      final formatted = '$year-$month-$day';
      _controller.text = formatted;
      widget.onDateChanged(formatted);
    }
  }

  void _clearDate() {
    _controller.clear();
    widget.onDateChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // Clear button — only shown when there's a value
            if (_controller.text.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                onPressed: _clearDate,
              ),

            // Editable text field
            Expanded(
              child: TextField(
                controller: _controller,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 15, color: Colors.black87),
                decoration: InputDecoration(
                  hintText: 'بحث بالتاريخ',
                  hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 15),
                  hintTextDirection: TextDirection.rtl,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                onChanged: (value) {
                  setState(() {});
                  widget.onDateChanged(value.isEmpty ? null : value);
                },
              ),
            ),

            // Calendar icon — opens date picker
            IconButton(
              icon: const Icon(
                Icons.calendar_month_outlined,
                color: AppColors.blueGreen,
              ),
              onPressed: _pickDate,
            ),
          ],
        ),
      ),
    );
  }
}
