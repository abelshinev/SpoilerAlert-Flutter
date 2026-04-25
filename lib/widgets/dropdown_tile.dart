import 'package:flutter/material.dart';

class DropdownTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool expanded;
  final VoidCallback onTap;
  final List<String> options;
  final String selected;
  final Function(String) onChanged;

  const DropdownTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.expanded,
    required this.onTap,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: Icon(expanded ? Icons.expand_less : Icons.expand_more),
          onTap: onTap,
        ),
        if (expanded)
          Column(
            children: options.map((e) {
              return RadioListTile(
                title: Text(e),
                value: e,
                groupValue: selected,
                onChanged: (v) => onChanged(v.toString()),
              );
            }).toList(),
          ),
      ],
    );
  }
}