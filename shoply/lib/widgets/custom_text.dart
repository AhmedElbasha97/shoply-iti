import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/presentation/cubit/localization_cubit.dart';

class CustomText extends StatelessWidget {
  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const CustomText(
      this.data, {
        super.key,
        this.style,
        this.textAlign,
        this.maxLines,
        this.overflow,
      });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocalizationCubit, Locale>(
      builder: (context, state) {
        final fontFamily =   state.languageCode == 'en'
            ? 'ElMessiri'
            : 'NotoSans';

        return Text(
          data,
          style: style?.copyWith(fontFamily: fontFamily) ??
              TextStyle(fontFamily: fontFamily),
          textAlign: textAlign,
          overflow: overflow,
          maxLines: maxLines,
          textScaleFactor: 1.0,
        );
      },
    );
  }
}
