
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// 1. English to Telugu translation function
String translateToTelugu(String message) {
  const Map<String, String> translations = {
    'hello': 'హలో',
    'hi': 'హాయ్',
    'how are you': 'మీరు ఎలా ఉన్నారు?',
    'how are you?': 'మీరు ఎలా ఉన్నారు?',
    'i am fine': 'నేను బాగున్నాను',
    'good morning': 'శుభోదయం',
    'good night': 'శుభరాత్రి',
    'thank you': 'ధన్యవాదాలు',
    'welcome': 'స్వాగతం',
    'what are you doing': 'మీరు ఏమి చేస్తున్నారు?',
    'what are you doing?': 'మీరు ఏమి చేస్తున్నారు?',
    'see you later': 'తర్వాత కలుద్దాం',
    'where are you': 'మీరు ఎక్కడ ఉన్నారు?',
    'where are you?': 'మీరు ఎక్కడ ఉన్నారు?',
    'i am coming': 'నేను వస్తున్నాను',
    'sorry': 'క్షమించండి',
    'goodbye': 'వీడ్కోలు',
    'yes': 'అవును',
    'no': 'కాదు',
    'good afternoon': 'శుభ మధ్యాహ్నం',
    'good evening': 'శుభ సాయంత్రం',
    'take care': 'జాగ్రత్తగా ఉండండి',
    'i love you': 'నేను నిన్ను ప్రేమిస్తున్నాను',
  };

  String cleanedMessage = message.trim().toLowerCase();

  return translations[cleanedMessage] ?? message;
}

// 2. Main application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Chat',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B141A),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF202C33),
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00A884),
          secondary: Color(0xFF00A884),
          surface: Color(0xFF202C33),
        ),

        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF202C33),
          hintStyle: TextStyle(color: Colors.white54),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(25)),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const ChatScreen(),
    );
  }
}

// 3. Message model
class Message {
  final String sender;
  final String english;
  final String telugu;
  final bool isMe;
  final String time;

  const Message({
    required this.sender,
    required this.english,
    required this.telugu,
    required this.isMe,
    required this.time,
  });
}

// 4. Chat screen
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();

  final ScrollController scrollController = ScrollController();

  final Set<int> translatedMessages = {};

  final List<Message> messages = [
    const Message(
      sender: 'Ravi',
      english: 'Good morning!',
      telugu: 'శుభోదయం!',
      isMe: false,
      time: '09:00 AM',
    ),
    const Message(
      sender: 'Me',
      english: 'How are you?',
      telugu: 'మీరు ఎలా ఉన్నారు?',
      isMe: true,
      time: '09:01 AM',
    ),
    const Message(
      sender: 'Ravi',
      english: 'I am fine, thank you.',
      telugu: 'నేను బాగున్నాను, ధన్యవాదాలు.',
      isMe: false,
      time: '09:02 AM',
    ),
    const Message(
      sender: 'Ravi',
      english: 'Are you coming to the meeting?',
      telugu: 'మీరు సమావేశానికి వస్తున్నారా?',
      isMe: false,
      time: '09:03 AM',
    ),
    const Message(
      sender: 'Me',
      english: 'Yes, I will be there at 10.',
      telugu: 'అవును, నేను 10 గంటలకు అక్కడ ఉంటాను.',
      isMe: true,
      time: '09:04 AM',
    ),
  ];

  // 5. Send message function
  void sendMessage() {
    String text = controller.text.trim();

    // Reject empty messages
    if (text.isEmpty) {
      return;
    }

    setState(() {
      messages.add(
        Message(
          sender: 'Me',
          english: text,
          telugu: translateToTelugu(text),
          isMe: true,
          time: TimeOfDay.now().format(context),
        ),
      );
    });

    // Clear input field
    controller.clear();

    // Scroll to latest message
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ravi'),
      ),

      body: Column(
        children: [
          // Display messages
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return ChatBubble(
                  message: messages[index],
                  isTranslated: translatedMessages.contains(index),

                  onTranslate: () {
                    setState(() {
                      if (translatedMessages.contains(index)) {
                        translatedMessages.remove(index);
                      } else {
                        translatedMessages.add(index);
                      }
                    });
                  },
                );
              },
            ),
          ),

          // Message input
          MessageInput(
            controller: controller,
            onSend: sendMessage,
          ),
        ],
      ),
    );
  }
}

// 6. Chat bubble widget
class ChatBubble extends StatelessWidget {
  final Message message;
  final bool isTranslated;
  final VoidCallback onTranslate;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isTranslated,
    required this.onTranslate,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe
          ? Alignment.centerRight
          : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),

        constraints: const BoxConstraints(maxWidth: 300),

        decoration: BoxDecoration(
          color: message.isMe
              ? const Color(0xFF005C4B)
              : const Color(0xFF202C33),

          borderRadius: BorderRadius.circular(12),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Show English or Telugu
            Text(
              isTranslated ? message.telugu : message.english,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 5),

            // Translation toggle button
            TextButton(
              onPressed: onTranslate,
              child: Text(
                isTranslated
                    ? 'Show English'
                    : 'Translate to Telugu',
              ),
            ),

            // Timestamp
            Align(
              alignment: Alignment.bottomRight,

              child: Text(
                message.time,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white70,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 7. Message input widget
class MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const MessageInput({
    super.key,
    required this.controller,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),

      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,

              decoration: const InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(),
              ),

              onSubmitted: (_) => onSend(),
            ),
          ),

          const SizedBox(width: 10),

          IconButton(
            onPressed: onSend,
            icon: const Icon(Icons.send),
            color: const Color(0xFF00A884),
          ),
        ],
      ),
    );
  }
}
