import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(MyQuizApp());
}

class MyQuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Quiz App",
      theme: ThemeData(fontFamily: "Arial"),
      home: SubjectScreen(),
    );
  }
}

class SubjectScreen extends StatelessWidget {

  final List<String> subjects = [
    "Web Technologies",
    "DAA",
    "Operating System",
    "Assembly Language",
    "Mobile Applications",
    "Statistics"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Select Subject"),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.blueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          itemCount: subjects.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.all(10),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: ListTile(
                  title: Text(
                    subjects[index],
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.play_circle_fill),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                QuizScreen(subject: subjects[index])));
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {

  final String subject;

  QuizScreen({required this.subject});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {

  int questionIndex = 0;
  int score = 0;
  int timeLeft = 10;
  Timer? timer;

  Map<String, List<Map>> quizData = {

    "Web Technologies": [
      {
        "question": "HTML stands for?",
        "options": [
          "Hyper Text Markup Language",
          "High Text Machine",
          "Hyperlinks Text",
          "None"
        ],
        "answer": 0
      },
      {
        "question": "CSS used for?",
        "options": ["Styling", "Database", "Server", "Logic"],
        "answer": 0
      },
      {
        "question": "JavaScript runs in?",
        "options": ["Browser", "CPU", "RAM", "Compiler"],
        "answer": 0
      },
      {
        "question": "HTTP stands for?",
        "options": [
          "Hyper Text Transfer Protocol",
          "High Text Transfer",
          "Hyperlink Tool",
          "None"
        ],
        "answer": 0
      },
      {
        "question": "Frontend language?",
        "options": ["HTML", "C++", "Java", "Python"],
        "answer": 0
      },
    ],

    "Statistics": [
      {
        "question": "Mean is also called?",
        "options": ["Average", "Mode", "Median", "Range"],
        "answer": 0
      },
      {
        "question": "Median is?",
        "options": [
          "Middle value",
          "Largest value",
          "Average",
          "Smallest"
        ],
        "answer": 0
      },
      {
        "question": "Mode represents?",
        "options": [
          "Most frequent value",
          "Average",
          "Middle",
          "Range"
        ],
        "answer": 0
      },
      {
        "question": "Range formula?",
        "options": [
          "Max - Min",
          "Add values",
          "Divide",
          "Multiply"
        ],
        "answer": 0
      },
      {
        "question": "Probability value lies between?",
        "options": [
          "0 and 1",
          "1 and 2",
          "-1 and 1",
          "0 and 10"
        ],
        "answer": 0
      },
    ],

    "DAA": [
      {
        "question": "DAA stands for?",
        "options": [
          "Design & Analysis of Algorithms",
          "Data Analysis",
          "Digital Algorithm",
          "None"
        ],
        "answer": 0
      },
      {
        "question": "Binary search complexity?",
        "options": ["O(log n)", "O(n)", "O(n²)", "O(1)"],
        "answer": 0
      },
      {
        "question": "Linear search complexity?",
        "options": ["O(n)", "O(log n)", "O(1)", "O(n²)"],
        "answer": 0
      },
      {
        "question": "Merge sort complexity?",
        "options": ["O(n log n)", "O(n)", "O(n²)", "O(1)"],
        "answer": 0
      },
      {
        "question": "Algorithm means?",
        "options": [
          "Step by step solution",
          "Program",
          "Hardware",
          "None"
        ],
        "answer": 0
      },
    ],

    "Operating System": [
      {
        "question": "OS manages?",
        "options": ["Hardware", "Software", "Both", "None"],
        "answer": 2
      },
      {
        "question": "Example of OS?",
        "options": ["Windows", "HTML", "Python", "CSS"],
        "answer": 0
      },
      {
        "question": "CPU scheduling belongs to?",
        "options": ["OS", "DAA", "Web", "Statistics"],
        "answer": 0
      },
      {
        "question": "Linux is?",
        "options": ["Operating System", "Language", "Browser", "App"],
        "answer": 0
      },
      {
        "question": "RAM is?",
        "options": ["Memory", "CPU", "Storage", "Software"],
        "answer": 0
      },
    ],

    "Assembly Language": [
      {
        "question": "Assembly uses?",
        "options": ["Mnemonics", "HTML", "CSS", "SQL"],
        "answer": 0
      },
      {
        "question": "MOV means?",
        "options": ["Move data", "Add", "Subtract", "Divide"],
        "answer": 0
      },
      {
        "question": "ADD instruction?",
        "options": ["Addition", "Multiply", "Move", "Compare"],
        "answer": 0
      },
      {
        "question": "Registers store?",
        "options": ["Data", "Video", "Sound", "Network"],
        "answer": 0
      },
      {
        "question": "Assembly is?",
        "options": [
          "Low level language",
          "High level",
          "Markup",
          "None"
        ],
        "answer": 0
      },
    ],

    "Mobile Applications": [
      {
        "question": "Flutter language?",
        "options": ["Dart", "Java", "Python", "C++"],
        "answer": 0
      },
      {
        "question": "Android apps run on?",
        "options": ["Android OS", "Windows", "Linux", "Mac"],
        "answer": 0
      },
      {
        "question": "Flutter developed by?",
        "options": ["Google", "Apple", "Microsoft", "Meta"],
        "answer": 0
      },
      {
        "question": "APK means?",
        "options": [
          "Android Package Kit",
          "App Program",
          "Android Program",
          "None"
        ],
        "answer": 0
      },
      {
        "question": "UI means?",
        "options": [
          "User Interface",
          "User Internet",
          "Universal Interface",
          "None"
        ],
        "answer": 0
      },
    ],
  };

  void startTimer() {

    timeLeft = 10;

    timer = Timer.periodic(Duration(seconds: 1), (timer) {

      setState(() {
        timeLeft--;
      });

      if (timeLeft == 0) {

        timer.cancel();

        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text("⏰ Time's Up!"),
            content: Text("Next Question Loading..."),
          ),
        );

        Future.delayed(Duration(seconds: 2), () {
          Navigator.pop(context);
          nextQuestion();
        });
      }
    });
  }

  void nextQuestion() {

    if (questionIndex < quizData[widget.subject]!.length - 1) {

      setState(() {
        questionIndex++;
      });

      startTimer();

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(score),
        ),
      );
    }
  }

  void checkAnswer(int index) {

    if (index ==
        quizData[widget.subject]![questionIndex]["answer"]) {
      score++;
    }

    timer?.cancel();
    nextQuestion();
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {

    var q = quizData[widget.subject]![questionIndex];

    return Scaffold(
      appBar: AppBar(title: Text(widget.subject)),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo, Colors.deepPurple],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "⏳ Time: $timeLeft",
              style: TextStyle(fontSize: 26, color: Colors.white),
            ),

            SizedBox(height: 30),

            Text(
              q["question"],
              style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 30),

            ...(q["options"] as List).asMap().entries.map((entry) {

              int i = entry.key;
              String option = entry.value;

              return Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(15)),
                  onPressed: () => checkAnswer(i),
                  child: Text(option, style: TextStyle(fontSize: 18)),
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {

  final int score;

  ResultScreen(this.score);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Text(
          "🎉 Your Score: $score / 5",
          style: TextStyle(fontSize: 32),
        ),
      ),
    );
  }
}