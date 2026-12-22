
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// 1. English to Telugu translation function
String translateToTelugu(String message) {
  const Map<String, String> translations = {
    // Daily conversations
"good morning": "శుభోదయం",
"good afternoon": "శుభ మధ్యాహ్నం",
"good evening": "శుభ సాయంత్రం",
"how is your day": "నీ రోజు ఎలా ఉంది?",
"how was your day": "నీ రోజు ఎలా గడిచింది?",
"what's up": "ఏం సంగతులు?",
"are you busy": "నువ్వు బిజీగా ఉన్నావా?",
"are you free": "నీకు ఖాళీగా ఉందా?",
"i am busy": "నేను బిజీగా ఉన్నాను",
"i am free": "నేను ఖాళీగా ఉన్నాను",

// Questions
"where are you": "నువ్వు ఎక్కడ ఉన్నావు?",
"where are you going": "నువ్వు ఎక్కడికి వెళ్తున్నావు?",
"what is your name": "నీ పేరు ఏమిటి?",
"what are you doing": "నువ్వు ఏమి చేస్తున్నావు?",
"when will you come": "నువ్వు ఎప్పుడు వస్తావు?",
"when are you leaving": "నువ్వు ఎప్పుడు వెళ్తున్నావు?",
"who is that": "అది ఎవరు?",
"what happened": "ఏమైంది?",
"what do you want": "నీకు ఏమి కావాలి?",
"do you understand": "నీకు అర్థమైందా?",

// Common replies
"i don't know": "నాకు తెలియదు",
"i know": "నాకు తెలుసు",
"i understand": "నాకు అర్థమైంది",
"i don't understand": "నాకు అర్థం కాలేదు",
"that's good": "అది మంచిది",
"that's great": "అది చాలా బాగుంది",
"no problem": "పర్లేదు",
"it's okay": "సరే, పర్లేదు",
"don't worry": "కంగారు పడకు",
"of course": "తప్పకుండా",

// Friends and family
"how is your family": "మీ కుటుంబం ఎలా ఉంది?",
"everyone is fine": "అందరూ బాగున్నారు",
"i miss you": "నువ్వు నాకు గుర్తొస్తున్నావు",
"call me": "నాకు ఫోన్ చేయి",
"message me": "నాకు మెసేజ్ చేయి",
"talk to me": "నాతో మాట్లాడు",
"let's meet": "కలుద్దాం",
"come here": "ఇక్కడికి రా",
"wait for me": "నా కోసం వేచి ఉండు",
"i am with you": "నేను నీతో ఉన్నాను",

// Food and drinks
"have you eaten": "నువ్వు భోజనం చేశావా?",
"i am hungry": "నాకు ఆకలిగా ఉంది",
"i am thirsty": "నాకు దాహంగా ఉంది",
"let's have lunch": "మధ్యాహ్న భోజనం చేద్దాం",
"let's have dinner": "రాత్రి భోజనం చేద్దాం",
"the food is delicious": "ఆహారం చాలా రుచిగా ఉంది",
"i want some water": "నాకు కొంచెం నీళ్లు కావాలి",
"what did you eat": "నువ్వు ఏమి తిన్నావు?",
"i am full": "నా కడుపు నిండింది",
"let's go for coffee": "కాఫీ తాగడానికి వెళ్దాం",

// Travel and directions
"let's go": "వెళ్దాం",
"come with me": "నాతో రా",
"i am on the way": "నేను దారిలో ఉన్నాను",
"i reached": "నేను చేరుకున్నాను",
"where should we go": "మనం ఎక్కడికి వెళ్లాలి?",
"take care while driving": "డ్రైవింగ్ చేసేటప్పుడు జాగ్రత్తగా ఉండు",
"drive slowly": "నెమ్మదిగా నడుపు",
"be careful": "జాగ్రత్తగా ఉండు",
"i will be late": "నాకు ఆలస్యం అవుతుంది",
"wait a minute": "ఒక నిమిషం ఆగు",

// College and work
"i am going to college": "నేను కాలేజీకి వెళ్తున్నాను",
"i am at college": "నేను కాలేజీలో ఉన్నాను",
"i have a class": "నాకు క్లాస్ ఉంది",
"i have an exam": "నాకు పరీక్ష ఉంది",
"i finished my work": "నేను నా పని పూర్తి చేశాను",
"i am studying": "నేను చదువుతున్నాను",
"did you complete your work": "నువ్వు నీ పని పూర్తి చేశావా?",
"send me the notes": "నాకు నోట్స్ పంపించు",
"what is the homework": "హోంవర్క్ ఏమిటి?",
"all the best": "నీకు శుభాకాంక్షలు",

// Feelings and emotions
"i am happy": "నేను సంతోషంగా ఉన్నాను",
"i am sad": "నేను బాధగా ఉన్నాను",
"i am tired": "నేను అలసిపోయాను",
"i am sleepy": "నాకు నిద్ర వస్తోంది",
"i am excited": "నేను చాలా ఉత్సాహంగా ఉన్నాను",
"i am confused": "నాకు అయోమయంగా ఉంది",
"i am worried": "నేను ఆందోళనగా ఉన్నాను",
"that made me happy": "అది నాకు సంతోషాన్ని ఇచ్చింది",
"don't be sad": "బాధపడకు",
"i feel better now": "ఇప్పుడు నాకు బాగుంది",

// Requests and responses
"please help me": "దయచేసి నాకు సహాయం చేయి",
"can you help me": "నువ్వు నాకు సహాయం చేయగలవా?",
"please wait": "దయచేసి వేచి ఉండు",
"listen to me": "నా మాట విను",
"tell me the truth": "నిజం చెప్పు",
"give me a minute": "నాకు ఒక నిమిషం సమయం ఇవ్వు",
"send it to me": "అది నాకు పంపించు",
"show me": "నాకు చూపించు",
"try again": "మళ్ళీ ప్రయత్నించు",
"thank you so much": "నీకు చాలా ధన్యవాదాలు",

// General conversation
"really": "నిజంగానా?",
"are you sure": "నీకు ఖచ్చితంగా తెలుసా?",
"that is amazing": "అది అద్భుతంగా ఉంది",
"i agree with you": "నేను నీతో ఏకీభవిస్తున్నాను",
"you are right": "నువ్వు చెప్పింది నిజమే",
"i don't think so": "నాకు అలా అనిపించడం లేదు",
"let me know": "నాకు తెలియజేయి",
"see you tomorrow": "రేపు కలుద్దాం",
"have a nice day": "నీ రోజు ఆనందంగా గడవాలి",
"good night": "శుభరాత్రి",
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
        scaffoldBackgroundColor: const Color(0xFF000000),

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
              : const Color(0xFF151515),

          borderRadius: BorderRadius.circular(22),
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
