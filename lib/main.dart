
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// APP
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Chat',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF000000),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF080808),
          foregroundColor: Colors.white,
        ),

        colorScheme: const ColorScheme.dark(
          surface: Color(0xFF080808),
          primary: Color(0xFF005C4B),
        ),

        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF101010),
          hintStyle: TextStyle(color: Colors.white54),
        ),
      ),
      home: const ChatScreen(),
    );
  }
}

// ENGLISH TO TELUGU TRANSLATIONS
final Map<String, String> translations = {
  // Original phrases
  "hello": "హలో",
  "hi": "హాయ్",
  "how are you": "నువ్వు ఎలా ఉన్నావు?",
  "i am fine": "నేను బాగున్నాను",
  "good morning": "శుభోదయం",
  "good night": "శుభరాత్రి",
  "thank you": "ధన్యవాదాలు",
  "welcome": "స్వాగతం",
  "what are you doing": "నువ్వు ఏమి చేస్తున్నావు?",
  "see you later": "తర్వాత కలుద్దాం",
  "where are you": "నువ్వు ఎక్కడ ఉన్నావు?",
  "i am coming": "నేను వస్తున్నాను",
  "sorry": "క్షమించు",
  "goodbye": "వీడ్కోలు",
  "yes": "అవును",
  "no": "కాదు",
  "good afternoon": "శుభ మధ్యాహ్నం",
  "good evening": "శుభ సాయంత్రం",
  "take care": "జాగ్రత్తగా ఉండు",
  "i love you": "నేను నిన్ను ప్రేమిస్తున్నాను",

  // Daily conversations
  "how is your day": "నీ రోజు ఎలా ఉంది?",
  "how was your day": "నీ రోజు ఎలా గడిచింది?",
  "what's up": "ఏం సంగతులు?",
  "are you busy": "నువ్వు బిజీగా ఉన్నావా?",
  "are you free": "నీకు ఖాళీగా ఉందా?",
  "i am busy": "నేను బిజీగా ఉన్నాను",
  "i am free": "నేను ఖాళీగా ఉన్నాను",
  "hello there": "హలో, ఎలా ఉన్నావు?",
  "nice to meet you": "నిన్ను కలవడం ఆనందంగా ఉంది",
  "long time no see": "చాలా రోజులైంది నిన్ను చూసి",

  // Questions
  "where are you going": "నువ్వు ఎక్కడికి వెళ్తున్నావు?",
  "what is your name": "నీ పేరు ఏమిటి?",
  "when will you come": "నువ్వు ఎప్పుడు వస్తావు?",
  "when are you leaving": "నువ్వు ఎప్పుడు వెళ్తున్నావు?",
  "who is that": "అది ఎవరు?",
  "what happened": "ఏమైంది?",
  "what do you want": "నీకు ఏమి కావాలి?",
  "do you understand": "నీకు అర్థమైందా?",
  "where do you live": "నువ్వు ఎక్కడ నివసిస్తున్నావు?",
  "what time is it": "ఇప్పుడు ఎంత సమయం?",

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
};

// TRANSLATION FUNCTION
String translateToTelugu(String message) {
  final cleanedMessage = message
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[.!?,]+$'), '');

  return translations[cleanedMessage] ?? message;
}

// MESSAGE MODEL
class Message {
  final String sender;
  final String english;
  final String telugu;
  final bool isMe;
  final String time;

  Message({
    required this.sender,
    required this.english,
    required this.telugu,
    required this.isMe,
    required this.time,
  });
}

// CHAT SCREEN
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final Set<int> translatedMessages = {};

  // Demo unread message count
  final int unreadCount = 3;

  // SAMPLE CHAT MESSAGES
  final List<Message> messages = [
    Message(
      sender: 'Ravi',
      english: 'Hello!',
      telugu: 'హలో!',
      isMe: false,
      time: '10:00 AM',
    ),
    Message(
      sender: 'Me',
      english: 'Hi, how are you?',
      telugu: 'హాయ్, నువ్వు ఎలా ఉన్నావు?',
      isMe: true,
      time: '10:01 AM',
    ),
    Message(
      sender: 'Ravi',
      english: 'I am fine.',
      telugu: 'నేను బాగున్నాను.',
      isMe: false,
      time: '10:02 AM',
    ),
    Message(
      sender: 'Me',
      english: 'What are you doing?',
      telugu: 'నువ్వు ఏమి చేస్తున్నావు?',
      isMe: true,
      time: '10:03 AM',
    ),
    Message(
      sender: 'Ravi',
      english: 'I am studying.',
      telugu: 'నేను చదువుతున్నాను.',
      isMe: false,
      time: '10:04 AM',
    ),
  ];

  // SEND MESSAGE
  void sendMessage() {
    final text = controller.text.trim();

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

    controller.clear();

    // Scroll to the newest message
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
      // APP BAR
      appBar: AppBar(
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFF005C4B),
              child: Text(
                'R',
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(width: 10),

            const Text(
              'Ravi',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(width: 8),

            if (unreadCount > 0)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF00A884),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$unreadCount',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),

      body: Column(
        children: [
          // CHAT MESSAGES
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

          // MESSAGE INPUT
          MessageInput(
            controller: controller,
            onSend: sendMessage,
          ),
        ],
      ),
    );
  }
}

// CHAT BUBBLE WIDGET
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
      alignment:
          message.isMe ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        constraints: const BoxConstraints(maxWidth: 300),
        margin: const EdgeInsets.symmetric(vertical: 6),

        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: message.isMe
              ? const Color(0xFF005C4B)
              : const Color(0xFF151515),

          borderRadius: BorderRadius.circular(22),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SENDER NAME
            Text(
              message.sender,
              style: const TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 5),

            // MESSAGE TEXT
            Text(
              isTranslated ? message.telugu : message.english,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 4),

            // TIME AND TRANSLATION BUTTON
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.time,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 10,
                  ),
                ),

                const SizedBox(width: 10),

                TextButton(
                  onPressed: onTranslate,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    isTranslated ? 'Show English' : 'Translate to Telugu',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// MESSAGE INPUT WIDGET
class MessageInput extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSend;

  const MessageInput({
    super.key,
    required this.controller,
    required this.onSend,
  });

  @override
  State<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends State<MessageInput> {
  // Check whether the message box contains text
  bool get hasMessage => widget.controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(updateButton);
  }

  // Update the Send button whenever text changes
  void updateButton() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(updateButton);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: const Color(0xFF080808),

      child: Row(
        children: [
          // TEXT INPUT
          Expanded(
            child: TextField(
              controller: widget.controller,
              style: const TextStyle(color: Colors.white),
              textInputAction: TextInputAction.send,

              onSubmitted: (_) {
                if (hasMessage) {
                  widget.onSend();
                }
              },

              decoration: InputDecoration(
                hintText: 'Type a message...',
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // SEND BUTTON
          IconButton(
            onPressed: hasMessage ? widget.onSend : null,
            icon: const Icon(Icons.send),
            color: const Color(0xFF00A884),
            disabledColor: Colors.grey,
          ),
        ],
      ),
    );
  }
}
