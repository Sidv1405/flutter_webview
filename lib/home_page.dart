import 'package:flutter/material.dart';

import 'my_web_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();

  void _searchOrNavigate() {
    String query = _controller.text.trim();
    Uri? uri = Uri.tryParse(query);

    bool isUrl = Uri.parse(query).isAbsolute;

    if (isUrl) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MyWebView(url: query)),
      );
    } else {
      String searchUrl = 'https://www.google.com/search?q=$query';
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MyWebView(url: searchUrl)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Web View')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Enter url or search',
                border: OutlineInputBorder(),
                suffix: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.33,
              height: MediaQuery.of(context).size.height * 0.05,
              child: ElevatedButton(
                onPressed: () => _searchOrNavigate(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Go', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
