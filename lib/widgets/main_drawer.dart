import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key, required this.onSelectScreen });

  final void Function(String identifier) onSelectScreen;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primaryContainer,
                Theme.of(context).colorScheme.primaryContainer.withAlpha(95),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          )
          ,child: Row(children: [
            Icon(Icons.fastfood, size: 48, color: Theme.of(context).colorScheme.primary,),
            const SizedBox(width: 18),

            Text("Cooking Up!", style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.primary),)
          ],)),
          ListTile(
            title:  Text('Meals',
            style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Theme.of(context).colorScheme.onSurface, fontSize: 20),),
            leading:  Icon(Icons.restaurant, size: 26,color:Theme.of(context).colorScheme.onSurface,),
            onTap: () {
              onSelectScreen('meals');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Filters'),
            onTap: () {
              onSelectScreen('filters');
            },
          ),
        ],
      ),
    );
  }
}
