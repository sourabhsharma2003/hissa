import 'package:flutter/material.dart';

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
    return PopupMenuButton(
      itemBuilder: (context) => widget.entryItems,
      icon: SizedBox(
        width: 60,
        child: Row(
          children: [
            Text(value),
            Icon(isopen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
          ],
        ),
      ),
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
        borderRadius: const BorderRadius.all(Radius.circular(20)),
      ),
      popUpAnimationStyle: AnimationStyle(
        curve: Curves.easeOut,
        duration: Duration(milliseconds: 500),
      ),
      borderRadius: const BorderRadius.all(Radius.circular(0)),
    );
  }
}
