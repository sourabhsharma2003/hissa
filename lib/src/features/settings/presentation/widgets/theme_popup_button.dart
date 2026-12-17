import 'package:flutter/material.dart';
import 'package:hissa/src/core/theme/app_color.dart';

class ThemePopupButton extends StatefulWidget {
  final List<PopupMenuItem> entryItems;

  final void Function(String)? onSelected;
  const ThemePopupButton({
    required this.entryItems,
    required this.onSelected,
    super.key,
  });

  @override
  State<ThemePopupButton> createState() => _ThemePopupButtonState();
}

class _ThemePopupButtonState<T> extends State<ThemePopupButton> {
  String value = 'light';
  bool isopen = false;
  void changeiconName(String v) {
    setState(() {
      isopen = false;
      value = v;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material( clipBehavior: .antiAlias,
    color: context.colors.surfaceContainer,
      borderRadius: BorderRadius.all(const Radius.circular(7)),
      child:  PopupMenuButton(
      style: ButtonStyle(
  

 
),
      clipBehavior: .antiAlias,
      
      padding:const EdgeInsets.all(2),
      itemBuilder: (context) => widget.entryItems,
      onSelected: (t) {
        changeiconName(t);
        widget.onSelected?.call(t);
      },
      onOpened: () {
        setState(() {
          isopen = true;
        });
      },
      onCanceled: () => setState(() {
        isopen = false;
      }),
      offset: Offset(5, 16),
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(30)),
      ),
      popUpAnimationStyle: AnimationStyle(
        curve: Curves.easeOut,
        duration: Duration(milliseconds: 500),
      ),
      child:  Row(mainAxisSize: MainAxisSize.min,
          children: [
            Text(value),
            Icon(isopen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
          ],
        
      ),
      
    ));
  }
}
