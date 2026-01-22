// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:vitasafe/login_api.dart';
// import 'package:vitasafe/reg_api.dart';

// class VolunteerFeedbackPage extends StatefulWidget {
//   const VolunteerFeedbackPage({super.key});

//   @override
//   State<VolunteerFeedbackPage> createState() => _VolunteerFeedbackPageState();
// }

// class _VolunteerFeedbackPageState extends State<VolunteerFeedbackPage> {
//   double _rating = 0;
    
//     Future<void> submitReview() async {
//     if (feedbackController.text.trim().isEmpty || _rating == 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill all fields")),
//       );
//       return;
//     }

//     try {
//       final response = await Dio().post(
//         "$baseurl/volunteer_feedback/$lid",
//         data: {
//           "Feedback": feedbackController.text.trim(),
//           "Rating": _rating,
//         },
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Review submitted successfully!")),
//         );
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       print("Error Review: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to submit review")),
//       );
//     }
//   }
//   final TextEditingController feedbackController = TextEditingController();

//   // List<Map<String, dynamic>> previousFeedback = [
//   //   {
//   //     "name": "Hospital Staff",
//   //     "feedback": "Great support during the emergency case yesterday!",
//   //     "rating": 4.5,
//   //   },
//   //   {
//   //     "name": "Ambulance Team",
//   //     "feedback": "Prompt response and well coordinated.",
//   //     "rating": 5.0,
//   //   },
//   //   {
//   //     "name": "Public User",
//   //     "feedback": "Very helpful and polite.",
//   //     "rating": 4.0,
//   //   },
//   // ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Feedback & Ratings"),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Give Your Feedback",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),

//             // Rating Bar

//             RatingBar.builder(
//               initialRating: _rating,
//               minRating: 1,
//               direction: Axis.horizontal,
//               allowHalfRating: true,
//               itemCount: 5,
//               itemSize: 40,
//               itemPadding: EdgeInsetsGeometry.symmetric(horizontal: 2),
//               itemBuilder: (context, index) => Icon(Icons.star,color: Colors.amber,), onRatingUpdate: (rating){
//               setState(() {
//                 _rating=rating;
//               });
//             }),
//             // Row(
//             //   children: List.generate(5, (index) {
//             //     return IconButton(
//             //       onPressed: () {
//             //         setState(() {
//             //           rating = index + 1.0;
//             //         });
//             //       },
//             //       icon: Icon(
//             //         Icons.star,
//             //         size: 30,
//             //         color: index < rating ? Colors.redAccent : Colors.grey,
//             //       ),
//             //     );
//             //   }),
//             // ),

//              SizedBox(height: 10),

//             // Feedback input
//             TextField(
//               controller: feedbackController,
//               maxLines: 4,
//               decoration: InputDecoration(
//                 hintText: "Write your feedback here...",
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 15),

//             // Submit Button
//             Center(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.redAccent,
//                   padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//                 ),
//                 onPressed: () {
//                   if (_rating == 0 || feedbackController.text.isEmpty) return;
//                   setState(() {
//                     submitReview();
//                     feedbackController.clear();
//                     _rating = 0;
//                   });
//                 },
//                 child: const Text("Submit", style: TextStyle(fontSize: 16)),
//               ),
//             ),

//             const SizedBox(height: 25),
//             // const Divider(),
           
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:vitasafe/login_api.dart';
import 'package:vitasafe/reg_api.dart';
import 'package:confetti/confetti.dart';

class VolunteerFeedbackPage extends StatefulWidget {
  const VolunteerFeedbackPage({super.key});

  @override
  State<VolunteerFeedbackPage> createState() => _VolunteerFeedbackPageState();
}

class _VolunteerFeedbackPageState extends State<VolunteerFeedbackPage> {
  double _rating = 0;
  final TextEditingController feedbackController = TextEditingController();
  final ConfettiController _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  bool _isSubmitting = false;
  bool _hasSubmitted = false;
  
  // Rating descriptions
  final Map<int, String> ratingDescriptions = {
    1: 'Poor',
    2: 'Fair',
    3: 'Good',
    4: 'Very Good',
    5: 'Excellent',
  };

  @override
  void initState() {
    super.initState();
    // Listen for rating changes
    feedbackController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    feedbackController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> submitReview() async {
    if (feedbackController.text.trim().isEmpty) {
      _showErrorDialog('Please write your feedback');
      return;
    }
    
    if (_rating == 0) {
      _showErrorDialog('Please select a rating');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final response = await Dio().post(
        "$baseurl/volunteer_feedback/$lid",
        data: {
          "Feedback": feedbackController.text.trim(),
          "Rating": _rating,
        },
      );

      if (response.statusCode == 200) {
        _showSuccessDialog();
        _confettiController.play();
      } else {
        throw Exception('Failed to submit feedback');
      }
    } catch (e) {
      print("Error submitting feedback: $e");
      _showErrorDialog('Failed to submit feedback. Please try again.');
    }

    setState(() => _isSubmitting = false);
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red),
            SizedBox(width: 8),
            Text('Missing Information'),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 8),
            Text('Thank You!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.volunteer_activism, size: 60, color: Colors.teal),
            const SizedBox(height: 16),
            const Text(
              'Your feedback has been submitted successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Rating: ${_rating.toInt()} stars',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Your feedback helps improve our volunteer services for everyone.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _hasSubmitted = true;
                feedbackController.clear();
                _rating = 0;
              });
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingSection() {
    return Card(
      margin: const EdgeInsets.all(0),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 20),
                SizedBox(width: 8),
                Text(
                  'How would you rate your experience?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Rating bar with interactive stars
            RatingBar.builder(
              initialRating: _rating,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemSize: 50,
              itemPadding: const EdgeInsets.symmetric(horizontal: 4),
              itemBuilder: (context, _) => const Icon(
                Icons.star_rounded,
                color: Colors.amber,
              ),
              glowColor: Colors.amber.withOpacity(0.3),
              glowRadius: 10,
              unratedColor: Colors.grey[300],
              onRatingUpdate: (rating) {
                setState(() => _rating = rating);
              },
            ),
            
            const SizedBox(height: 12),
            
            // Rating description
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _rating == 0
                  ? Text(
                      'Tap to rate',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    )
                  : Text(
                      ratingDescriptions[_rating.toInt()] ?? '',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _getRatingColor(_rating),
                      ),
                    ),
            ),
            
            const SizedBox(height: 8),
            
            // Rating scale info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '1 - Poor',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  '5 - Excellent',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackSection() {
    return Card(
      margin: const EdgeInsets.all(0),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.edit, color: Colors.teal, size: 20),
                SizedBox(width: 8),
                Text(
                  'Share Your Experience',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Tell us about your experience with our volunteers',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            
            // Feedback text field
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: TextField(
                controller: feedbackController,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: 'What went well? What could be improved?\nHow did the volunteer help you?',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(16),
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Character counter
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${feedbackController.text.length}/500',
                  style: TextStyle(
                    fontSize: 12,
                    color: feedbackController.text.length > 500 
                        ? Colors.red 
                        : Colors.grey,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Quick feedback suggestions
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickSuggestion('Very helpful and prompt'),
                _buildQuickSuggestion('Professional and caring'),
                _buildQuickSuggestion('Good communication'),
                _buildQuickSuggestion('Could improve response time'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickSuggestion(String text) {
    return GestureDetector(
      onTap: () {
        feedbackController.text = text;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.teal.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.teal.withOpacity(0.3)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.teal,
          ),
        ),
      ),
    );
  }

  Color _getRatingColor(double rating) {
    switch (rating.toInt()) {
      case 1: return Colors.red;
      case 2: return Colors.orange;
      case 3: return Colors.yellow[700]!;
      case 4: return Colors.lightGreen;
      case 5: return Colors.green;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Feedback & Ratings',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Feedback Guidelines'),
                  content: const Text(
                    '• Be honest and constructive\n'
                    '• Focus on specific experiences\n'
                    '• Highlight both positives and areas for improvement\n'
                    '• Your feedback helps improve our volunteer services',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Got it'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // Header Section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.teal,
                        Colors.teal.shade700,
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.volunteer_activism,
                        size: 60,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Share Your Experience',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _hasSubmitted
                            ? 'Thank you for your valuable feedback!'
                            : 'Help us improve our volunteer services',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                
                // Main Content
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildRatingSection(),
                      const SizedBox(height: 20),
                      _buildFeedbackSection(),
                      
                      const SizedBox(height: 32),
                      
                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _isSubmitting ? null : submitReview,
                          icon: _isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation(Colors.white),
                                  ),
                                )
                              : const Icon(Icons.send, size: 20),
                          label: Text(
                            _isSubmitting ? 'SUBMITTING...' : 'SUBMIT FEEDBACK',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 3,
                            shadowColor: Colors.teal.withOpacity(0.3),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Cancel Button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: const BorderSide(color: Colors.grey),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Privacy Notice
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.lock_outline, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Your feedback is anonymous and helps us improve our services. '
                                'We do not share personal information.',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Thank You Message (only shows after submission)
                      if (_hasSubmitted)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.green.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle, color: Colors.green, size: 24),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Feedback Submitted!',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Thank you for helping us improve our volunteer services.',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.green[800],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Confetti animation
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.teal,
                Colors.amber,
                Colors.green,
                Colors.blue,
                Colors.purple,
              ],
            ),
          ),
        ],
      ),
    );
  }
}