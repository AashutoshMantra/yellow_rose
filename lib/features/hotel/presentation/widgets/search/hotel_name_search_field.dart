import 'package:flutter/material.dart';
import 'package:yellow_rose/core/common_widgets/custom_text_form_field.dart';
import 'package:yellow_rose/core/theme/app_colors.dart';
import 'package:yellow_rose/core/utils/size_config.dart';

class HotelNameSearchField extends StatefulWidget {
  final ValueChanged<String> onChange;

  const HotelNameSearchField({super.key, required this.onChange});

  @override
  State<HotelNameSearchField> createState() => _HotelNameSearchFieldState();
}

class _HotelNameSearchFieldState extends State<HotelNameSearchField> {
  final _controller = TextEditingController();

  void _clear() {
    _controller.clear();
    widget.onChange('');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, value, child) => CustomTextFormField(
        cont: _controller,
        text: "Search by hotel name",
        icon: Icons.search,
        type: TextInputType.text,
        fillColor: Colors.white,
        onchange: (name) => widget.onChange(name ?? ''),
        suffixicon: value.text.isEmpty
            ? null
            : GestureDetector(
                onTap: _clear,
                child: Icon(Icons.close,
                    size: 20.h, color: AppColors.primaryTextSwatch[500]),
              ),
      ),
    );
  }
}
