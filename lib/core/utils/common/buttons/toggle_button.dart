import 'package:bettersplitapp/core/utils/constants/theme.dart';
import 'package:flutter/material.dart';

class SmallToggleButton extends StatelessWidget {
  final bool initialValue;
  final ValueChanged<bool> onChanged;

  const SmallToggleButton({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        splashColor: ColorsConstants.accentGreen.withValues(alpha: 0.3),
        onTap: () => onChanged(!initialValue),
        child: SizedBox.square(
          dimension: 26, // touch target
          child: Center(
            child: Container(
              width: 20,
              height: 20,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: ColorsConstants.backgroundBlack,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: ColorsConstants.defaultWhite),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: initialValue
                      ? ColorsConstants.accentGreen
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
