import 'package:adwaita/adwaita.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:libadwaita/libadwaita.dart';
import 'package:libadwaita_searchbar_ac/libadwaita_searchbar_ac.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AdwaitaThemeData.light(),
      darkTheme: AdwaitaThemeData.dark(),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends HookWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = useTextEditingController();
    final toggleSearch = useState<bool>(false);
    final searchedTerm = useState<String>('');

    void toggleSearchBar({bool? value}) {
      searchedTerm.value = '';
      toggleSearch.value = value ?? !toggleSearch.value;
    }

    return AdwScaffold(
      start: [
        AdwHeaderButton(
          isActive: toggleSearch.value,
          onPressed: toggleSearchBar,
          icon: const Icon(Icons.search, size: 20),
        ),
      ],
      title: toggleSearch.value
          ? AdwSearchBarAc(
              toggleSearchBar: toggleSearchBar,
              suggestions: const ['Hi', 'Hello'],
              onSubmitted: (str) => searchedTerm.value = str,
              controller: searchController,
            )
          : const Text('Autocomplete demo'),
      body: Center(
        child: Text(
          searchedTerm.value.isNotEmpty
              ? searchedTerm.value
              : 'Libadwaita + Easy autocomplete search bar demo',
        ),
      ),
    );
  }
}
