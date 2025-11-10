import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// 📖 Model class for a journal entry
class JournalEntry {
  final String title;
  final String note;
  final DateTime date;

  const JournalEntry(this.title, this.note, this.date);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mental Wellness Journal',
      debugShowCheckedModeBanner: false,
      home: const JournalScreen(),
    );
  }
}

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  // ✍ Initial list of journal entries
  final List<JournalEntry> journalEntries = [
    JournalEntry("Grateful", "I am grateful for my family today.", DateTime.now()),
    JournalEntry("Relaxed", "Had a peaceful walk in the park.", DateTime.now()),
    JournalEntry("Motivated", "Completed all my tasks on time!", DateTime.now()),
  ];

  // ➕ Function to add a new entry
  void _addEntry() {
    setState(() {
      journalEntries.add(
        JournalEntry("New Entry ${journalEntries.length + 1}", "Write your thoughts...", DateTime.now()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🧘 Mental Wellness Journal"),
        backgroundColor: Colors.teal,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "🌸 Write down your thoughts & feelings",
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),
            const SizedBox(height: 16),

            // 🔍 Search bar
            const TextField(
              decoration: InputDecoration(
                hintText: "Search Journal Entries",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // 📖 Dynamic ListView
            Expanded(
              child: ListView.builder(
                itemCount: journalEntries.length,
                itemBuilder: (context, index) {
                  final entry = journalEntries[index];
                  return entryCard(entry);
                },
              ),
            ),

            const SizedBox(height: 16),

            // 🌿 Wellness Tip Placeholder
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.teal.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "🌿 Daily Wellness Tip: Take 5 minutes to breathe deeply.",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),

      // ➕ Floating button to add new entry
      floatingActionButton: FloatingActionButton(
        onPressed: _addEntry,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
      ),
    );
  }

  /// Custom card for journal entry
  Widget entryCard(JournalEntry entry) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: const Icon(Icons.book, color: Colors.teal),
        title: Text(
          entry.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        subtitle: Text(entry.note),
        trailing: Text(
          "${entry.date.day}/${entry.date.month}/${entry.date.year}",
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ),
    );
  }
}