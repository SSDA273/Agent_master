import 'package:flutter/material.dart';

class PageIndicator extends StatelessWidget {
  final int activePage;
  final bool darkMode;

  const PageIndicator({Key? key,required this.activePage, this.darkMode = true}):super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        2,
            (index) => Container(
          width: 9,
          height: 9,
          margin: EdgeInsets.only(right: 10.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: darkMode
                ? (Colors.white
                .withOpacity(index == (activePage - 1) ? 1 : 0.56))
                : (index == (activePage - 1)
                ? Colors.red
                : Color.fromRGBO(151, 154, 155, 1)),
          ),
        ),
      ),
    );
  }
}
