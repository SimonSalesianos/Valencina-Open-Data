import 'package:flutter/material.dart';
import '../../../core/models/aparcamiento_list_response.dart';

class AparcamientoListItemWidget extends StatelessWidget {
  const AparcamientoListItemWidget({super.key, required this.item});

  final Aparcamiento item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(item.tipo),
      subtitle: Text('Plazas: ${item.plazas}'),
      trailing: (item.lat != null && item.lon != null)
          ? const Icon(Icons.place)
          : const SizedBox.shrink(),
    );
  }
}
