// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class FirstAidChatBotPage extends StatefulWidget {
//   const FirstAidChatBotPage({super.key});

//   @override
//   State<FirstAidChatBotPage> createState() => _FirstAidChatBotPageState();
// }

// class _FirstAidChatBotPageState extends State<FirstAidChatBotPage> {
//   final TextEditingController _controller = TextEditingController();
//   final Dio _dio = Dio();

//   List<Map<String, String>> messages = [];

//   final String apiUrl = "$baseurl/bot/"; 
//   // For real device use your system IP

//   @override
//   void initState() {
//     super.initState();
//     fetchChatHistory();
//   }

//   // ---------------- FETCH HISTORY ----------------
//   Future<void> fetchChatHistory() async {
//     try {
//       Response response = await _dio.get('$apiUrl$lid');

//       List history = response.data["history"];

//       setState(() {
//         messages = history.reversed.map<Map<String, String>>((chat) {
//           return {
//             "user": chat["symptoms"],
//             "bot": chat["advice"]
//           };
//         }).toList();
//       });
//     } catch (e) {
//       debugPrint("History error: $e");
//     }
//   }

//   // ---------------- SEND MESSAGE ----------------
//   Future<void> sendMessage() async {
//     if (_controller.text.isEmpty) return;

//     String userMessage = _controller.text;

//     setState(() {
//       messages.add({"user": userMessage});
//     });

//     _controller.clear();

//     try {
//       Response response = await _dio.post(
//         '$apiUrl$lid',
//         data: {"message": userMessage},
//       );
//       print(  response.data);

//       setState(() {
//         messages.add({
//           "bot": response.data["first_aid_advice"]
//         });
//       });
//     } catch (e) {
//       debugPrint("Send error: $e");
//     }
//   }

//   // ---------------- UI ----------------
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("First Aid Assistant"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(10),
//               itemCount: messages.length,
//               itemBuilder: (context, index) {
//                 bool isUser = messages[index].containsKey("user");
//                 return Align(
//                   alignment:
//                       isUser ? Alignment.centerRight : Alignment.centerLeft,
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(vertical: 5),
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: isUser
//                           ? Colors.blueAccent
//                           : Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       isUser
//                           ? messages[index]["user"]!
//                           : messages[index]["bot"]!,
//                       style: TextStyle(
//                         color: isUser ? Colors.white : Colors.black,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           // ---------------- INPUT BAR ----------------
//           Padding(
//             padding: const EdgeInsets.all(8),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: const InputDecoration(
//                       hintText: "Describe your symptoms...",
//                       border: OutlineInputBorder(),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 IconButton(
//                   icon: const Icon(Icons.send, color: Colors.redAccent),
//                   onPressed: sendMessage,
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FirstAidChatBotPage extends StatefulWidget {
  const FirstAidChatBotPage({super.key});

  @override
  State<FirstAidChatBotPage> createState() => _FirstAidChatBotPageState();
}

class _FirstAidChatBotPageState extends State<FirstAidChatBotPage> {
  final TextEditingController _controller = TextEditingController();
  final Dio _dio = Dio();
  final ScrollController _scrollController = ScrollController();
  
  List<Map<String, String>> messages = [];
  bool _isLoading = false;
  bool _isTyping = false;
  
  final String apiUrl = "$baseurl/bot/";

  Future<void> _saveMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final messagesJson = messages.map((m) => jsonEncode(m)).toList();
    await prefs.setStringList('chat_messages', messagesJson);
  }

  Future<void> _loadMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final messagesJson = prefs.getStringList('chat_messages') ?? [];
    setState(() {
      messages = messagesJson.map((m) => Map<String, String>.from(jsonDecode(m))).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    _loadMessages();
    _controller.addListener(() {
      setState(() {});
    });
    // fetchChatHistory(); // Remove this to not show error
  }

  Future<void> fetchChatHistory() async {
    if (baseurl.isEmpty) {
      // _showSnackBar('Server IP not configured. Please set it in the IP screen.');
      return;
    }
    try {
      setState(() => _isLoading = true);
      Response response = await _dio.get('$apiUrl$lid');

      List history = response.data["history"];

      setState(() {
        messages = history.reversed.map<Map<String, String>>((chat) {
          return {
            "user": chat["symptoms"],
            "bot": chat["advice"],
            "time": "History"
          };
        }).toList();
        _isLoading = false;
      });
      
      _saveMessages(); // Save to local
      
      // Scroll to bottom after loading history
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToBottom();
      });
    } catch (e) {
      debugPrint("History error: $e");
      setState(() => _isLoading = false);
      // _showSnackBar('Failed to load chat history'); // Remove this
    }
  }

  Future<void> sendMessage() async {
    if (_controller.text.isEmpty) return;

    String userMessage = _controller.text.trim();

    setState(() {
      messages.add({
        "user": userMessage,
        "time": _formatTime(DateTime.now())
      });
      _isTyping = true;
    });

    _controller.clear();
    _scrollToBottom();

    if (baseurl.isEmpty) {
      _showSnackBar('Server IP not configured. Please set it in the IP screen.');
      setState(() {
        messages.removeLast(); // remove the user message
        _isTyping = false;
      });
      return;
    }

    try {
      Response response = await _dio.post(
        '$apiUrl$lid',
        data: {"message": userMessage},
      );
      
      print(response.data);

      setState(() {
        _isTyping = false;
        messages.add({
          "bot": response.data["first_aid_advice"],
          "time": _formatTime(DateTime.now())
        });
      });
      
      _saveMessages(); // Save after adding bot message
      
      _scrollToBottom();
    } catch (e) {
      debugPrint("Send error: $e");
      setState(() {
        messages.removeLast(); // remove the user message on error
        _isTyping = false;
      });
      _showSnackBar('Failed to get response. Please try again.');
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _clearChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Chat History'),
        content: const Text('Are you sure you want to clear all chat messages?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => messages.clear());
              _saveMessages(); // Save after clearing
              _showSnackBar('Chat history cleared');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.medical_services,
                color: Colors.teal,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'First Aid Assistant',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '24/7 Medical Advice',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: Colors.teal,
        elevation: 2,
        shadowColor: Colors.teal.withOpacity(0.3),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: fetchChatHistory,
            tooltip: 'Refresh History',
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _clearChat,
            tooltip: 'Clear Chat',
          ),
        ],
      ),
      body: Column(
        children: [
          // Welcome Banner
          if (messages.isEmpty && !_isLoading)
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.teal.withOpacity(0.1),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.teal.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.medical_information,
                      color: Colors.teal,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'First Aid & Symptom Checker',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Describe your symptoms for immediate first aid advice. '
                          'For emergencies, call emergency services.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[700],
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildSymptomChip('Fever'),
                            _buildSymptomChip('Headache'),
                            _buildSymptomChip('Nausea'),
                            _buildSymptomChip('Pain'),
                            _buildSymptomChip('Bleeding'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          
          // Chat Messages
          Expanded(
            child: _isLoading
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Colors.teal),
                        SizedBox(height: 16),
                        Text(
                          'Loading chat history...',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : messages.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chat_bubble_outline,
                              size: 80,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'No messages yet',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Describe your symptoms to get started',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: messages.length + (_isTyping ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index < messages.length) {
                            final message = messages[index];
                            final bool isUser = message.containsKey("user");
                            
                            return _buildMessageBubble(
                              message: isUser ? message["user"]! : message["bot"]!,
                              isUser: isUser,
                              time: message["time"],
                            );
                          } else {
                            // Typing indicator
                            return _buildTypingIndicator();
                          }
                        },
                      ),
          ),
          
          // Quick Suggestions
          if (messages.isNotEmpty)
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              color: Colors.white,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildQuickSuggestion('What to do for burn?'),
                  _buildQuickSuggestion('How to treat fever?'),
                  _buildQuickSuggestion('First aid for cuts'),
                  _buildQuickSuggestion('Choking emergency'),
                ],
              ),
            ),
          
          // Input Area
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                // Attachment Button
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.attach_file,
                    color: Colors.grey,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                
                // Message Input
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            decoration: const InputDecoration(
                              hintText: 'Describe your symptoms...',
                              border: InputBorder.none,
                              hintStyle: TextStyle(color: Colors.grey),
                            ),
                            maxLines: null,
                            onSubmitted: (value) => sendMessage(),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.mic, color: Colors.teal),
                          onPressed: () {
                            // Voice input functionality
                            _showSnackBar('Voice input coming soon');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(width: 8),
                
                // Send Button
                Container(
                  decoration: BoxDecoration(
                    color: _controller.text.isNotEmpty ? Colors.teal : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _controller.text.isNotEmpty ? sendMessage : null,
                    splashRadius: 20,
                  ),
                ),
              ],
            ),
          ),
          
          // Disclaimer
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Text(
              '⚠️ This is AI-generated advice. For emergencies, contact a healthcare professional immediately.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble({
    required String message,
    required bool isUser,
    String? time,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser)
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.medical_services,
                size: 18,
                color: Colors.teal,
              ),
            ),
          
          Flexible(
            child: Column(
              crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isUser ? Colors.teal : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    border: isUser ? null : Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: message.split('\n').map((line) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          line,
                          style: TextStyle(
                            fontSize: 15,
                            color: isUser ? Colors.white : Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                if (time != null)
                  Padding(
                    padding: EdgeInsets.only(
                      top: 4,
                      right: isUser ? 8 : 0,
                      left: isUser ? 0 : 8,
                    ),
                    child: Text(
                      time,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[500],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          
          if (isUser)
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.only(left: 8),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                size: 18,
                color: Colors.teal,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16, left: 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.medical_services,
              size: 18,
              color: Colors.teal,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomChip(String symptom) {
    return GestureDetector(
      onTap: () {
        _controller.text = symptom;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.teal.withOpacity(0.3)),
        ),
        child: Text(
          symptom,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.teal,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickSuggestion(String text) {
    return GestureDetector(
      onTap: () {
        _controller.text = text;
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.teal.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.teal,
          ),
        ),
      ),
    );
  }
}
