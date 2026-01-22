// ignore_for_file: use_super_parameters, library_private_types_in_public_api, unnecessary_import

import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/consts.dart';
import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class TranslationScreen extends StatefulWidget {
  const TranslationScreen({Key? key}) : super(key: key);

  @override
  _TranslationScreenState createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  final translator = GoogleTranslator(); // uses free Google Translate
  final TextEditingController inputController = TextEditingController();
  String outputText = '';
  String selectedLanguageCode = 'ne'; // Default: Hindi

  // final List<Map<String, String>> languages = [
  //   {'name': 'Hindi', 'code': 'hi'},
  //   {'name': 'Nepali', 'code': 'ne'},
  //   {'name': 'English', 'code': 'en'},
  //   {'name': 'French', 'code': 'fr'},
  //   {'name': 'Spanish', 'code': 'es'},
  // ];

  final List<Map<String, String>> languages = [
    {'name': 'Hindi', 'code': 'hi'},
    {'name': 'Nepali', 'code': 'ne'},
    {'name': 'English', 'code': 'en'},
    {'name': 'French', 'code': 'fr'},
    {'name': 'Spanish', 'code': 'es'},
    {'name': 'German', 'code': 'de'},
    {'name': 'Chinese (Simplified)', 'code': 'zh'},
    {'name': 'Japanese', 'code': 'ja'},
    {'name': 'Korean', 'code': 'ko'},
    {'name': 'Italian', 'code': 'it'},
    {'name': 'Portuguese', 'code': 'pt'},
    {'name': 'Russian', 'code': 'ru'},
    {'name': 'Arabic', 'code': 'ar'},
    {'name': 'Thai', 'code': 'th'},
  ];

  void translateText() async {
    if (inputController.text.isEmpty) return;
    final translation = await translator.translate(
      inputController.text,
      to: selectedLanguageCode,
    );
    setState(() {
      outputText = translation.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: const Text(
          "Language Translator",
          style: TextStyle(color: whiteColor, fontFamily: bold),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedLanguageCode,
              decoration: const InputDecoration(
                labelText: 'Choose Language',
                border: OutlineInputBorder(),
              ),
              items: languages.map((lang) {
                return DropdownMenuItem(
                  value: lang['code'],
                  child: Text(lang['name']!),
                );
              }).toList(),
              onChanged: (val) => setState(() => selectedLanguageCode = val!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: inputController,
              decoration: const InputDecoration(
                hintText: 'Enter text to translate',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: translateText,
              child: const Text("Translate"),
            ),
            const SizedBox(height: 20),
            if (outputText.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.lightBlue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(outputText, style: const TextStyle(fontSize: 16)),
              ),
          ],
        ),
      ),
    );
  }
}
