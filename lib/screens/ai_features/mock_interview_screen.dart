import 'package:flutter/material.dart';

class MockInterviewScreen extends StatefulWidget {
  const MockInterviewScreen({super.key});

  @override
  State<MockInterviewScreen> createState() => _MockInterviewScreenState();
}

class _MockInterviewScreenState extends State<MockInterviewScreen> {
  final TextEditingController answerController = TextEditingController();

  final List<String> questions = [
    "Tell me about yourself.",
    "Why do you want to work with our company?",
    "What are your strengths and weaknesses?",
    "Explain a challenging project you worked on.",
    "Where do you see yourself in 5 years?",
  ];

  int currentQuestionIndex = 0;
  bool interviewCompleted = false;
  final List<String> answers = [];

  void submitAnswer() {
    if (answerController.text.trim().isEmpty) return;

    setState(() {
      answers.add(answerController.text.trim());
      answerController.clear();
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        interviewCompleted = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mock Interview")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: interviewCompleted ? _buildCompletion() : _buildInterview(),
      ),
    );
  }

  Widget _buildInterview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LinearProgressIndicator(value: (currentQuestionIndex + 1) / questions.length),
        const SizedBox(height: 40),
        Text(
          "Question ${currentQuestionIndex + 1} of ${questions.length}",
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 12),
        Text(
          questions[currentQuestionIndex],
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 40),
        TextField(
          controller: answerController,
          maxLines: 8,
          decoration: const InputDecoration(
            hintText: "Type your answer here...",
            border: OutlineInputBorder(),
          ),
        ),
        const Spacer(),
        ElevatedButton(
          onPressed: submitAnswer,
          child: Text(currentQuestionIndex == questions.length - 1 ? "Finish Interview" : "Next Question"),
        ),
      ],
    );
  }

  Widget _buildCompletion() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.check_circle, size: 100, color: Colors.green),
        const SizedBox(height: 24),
        const Text(
          "Interview Completed!",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const Text(
          "Your answers have been submitted for AI analysis.",
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Back to Dashboard"),
        ),
      ],
    );
  }
}
