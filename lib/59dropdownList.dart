import 'package:flutter/material.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';

// ================== MODELS ==================
class LanguageModel {
  final String name;
  final String code;
  const LanguageModel(this.name, this.code);
}

// ================== DATA ==================
final List<String> cities = [
  "Tokyo",
  "New York",
  "London",
  "Paris",
  "Madrid",
  "Dubai",
  "Rome",
  "Barcelona",
  "Cologne",
  "Monte Carlo",
  "Puebla",
  "Florence",
];

final List<LanguageModel> languages = [
  LanguageModel("English", "en"),
  LanguageModel("Spanish", "es"),
  LanguageModel("French", "fr"),
  LanguageModel("German", "de"),
  LanguageModel("Chinese", "zh"),
  LanguageModel("Hindi", "hi"),
  LanguageModel("Arabic", "ar"),
  LanguageModel("Russian", "ru"),
  LanguageModel("Japanese", "ja"),
  LanguageModel("Portuguese", "pt"),
  LanguageModel("Italian", "it"),
  LanguageModel("Korean", "ko"),
];

// ================== MAIN APP ==================
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

// ================== UI ==================
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _city = TextEditingController();
  final _language = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _city.dispose();
    _language.dispose();
    _password.dispose();
    super.dispose();
  }

  // ========= DropDown Helper =========
  void _showDropDown<T>({
    required String title,
    required List<SelectedListItem<T>> items,
    required Function(List<SelectedListItem<T>>) onSelected,
    Widget Function(int, SelectedListItem<T>)? itemBuilder,
    bool multiple = true,
  }) {
    DropDownState<T>(
      dropDown: DropDown<T>(
        isDismissible: true,
        bottomSheetTitle: Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        submitButtonText: "Save",
        clearButtonText: "Clear",
        data: items,
        listItemBuilder: itemBuilder,
        onSelected: onSelected,
        enableMultipleSelection: multiple,
        maxSelectedItems: 3,
      ),
    ).showModal(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Register",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              AppTextField(
                controller: _name,
                title: "Name",
                hint: "Enter your name",
              ),
              AppTextField(
                controller: _email,
                title: "Email",
                hint: "Enter your email",
              ),

              AppTextField(
                controller: _city,
                title: "City",
                hint: "Choose your city",
                readOnly: true,
                onTap: () {
                  _showDropDown<String>(
                    title: "Cities",
                    items: cities
                        .map((c) => SelectedListItem(data: c))
                        .toList(),
                    onSelected: (selected) {
                      final names = selected.map((e) => e.data).join(", ");
                      _city.text = names;
                    },
                  );
                },
              ),

              AppTextField(
                controller: _language,
                title: "Language",
                hint: "Choose your language",
                readOnly: true,
                onTap: () {
                  _showDropDown<LanguageModel>(
                    title: "Languages",
                    items: languages
                        .map((l) => SelectedListItem(data: l))
                        .toList(),
                    itemBuilder: (i, item) =>
                        Text("${item.data.name} (${item.data.code})"),
                    onSelected: (selected) {
                      final langs = selected
                          .map((e) => "${e.data.name} (${e.data.code})")
                          .join(", ");
                      _language.text = langs;
                    },
                  );
                },
              ),

              AppTextField(
                controller: _password,
                title: "Password",
                hint: "Enter your password",
              ),

              const SizedBox(height: 20),
              const AppButton(text: "Register"),
            ],
          ),
        ),
      ),
    );
  }
}

// ================== COMMON WIDGETS ==================
class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final String hint;
  final bool readOnly;
  final VoidCallback? onTap;

  const AppTextField({
    super.key,
    required this.controller,
    required this.title,
    required this.hint,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 5),
          TextFormField(
            controller: controller,
            readOnly: readOnly,
            onTap: readOnly
                ? () {
                    FocusScope.of(context).unfocus();
                    onTap?.call();
                  }
                : null,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: Colors.black12,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppButton extends StatelessWidget {
  final String text;
  const AppButton({super.key, required this.text});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
        child: Text(text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}
