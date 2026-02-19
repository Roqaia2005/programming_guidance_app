import 'package:flutter/material.dart';
import 'package:programming_guidance_app/features/welcome_and_explore/presentation/widgets/advice_item.dart';


const categoriesList = [
  "All",
  "Web Development",
  "Data Science",
  "Mobile Development",
  "Game Development",
  "Machine Learning",
  "Cybersecurity",
  "Cloud Computing",
  "DevOps",
];

const List<AdviceItem> advices = [
  AdviceItem(
    icon: Icon(Icons.lightbulb_outline, color: Colors.amber),
    title: "1. Embrace the Beginner Mindset",
    description:
        "It’s okay to not know everything. Programming is a journey of constant learning. Be patient with yourself and celebrate small victories.",
  ),
  AdviceItem(
    icon: Icon(Icons.build_circle_outlined, color: Colors.blue),
    title: "2. Build, Build, Build",
    description:
        "The best way to learn is by doing. Don’t just read or watch tutorials; apply what you learn by building small projects. It solidifies your understanding.",
  ),
  AdviceItem(
    icon: Icon(Icons.bug_report_outlined, color: Colors.red),
    title: "3. Don’t Fear Bugs",
    description:
        "Errors and bugs are not failures; they are learning opportunities. Debugging is a core skill for any programmer. Learn to read error messages carefully.",
  ),
  AdviceItem(
    icon: Icon(Icons.group_outlined, color: Colors.green),
    title: "4. Find a Community",
    description:
        "You're not alone! Join online forums, local meetups, or coding communities. Sharing your journey with others can be incredibly motivating and helpful.",
  ),
  AdviceItem(
    icon: Icon(Icons.schedule_outlined, color: Colors.purple),
    title: "5. Be Consistent",
    description:
        "Coding a little bit every day is more effective than one long session per week. Consistency helps build momentum and keeps concepts fresh in your mind.",
  ),
];

const List<Map<String, dynamic>> questions = [
  {
    "question":
        "I find it deeply satisfying when a layout looks pixel-perfect and visually aligned.",
    "options": [
      "Strongly Disagree",
      "Disagree",
      "Neutral",
      "Agree",
      "Strongly Agree",
    ],
    "track": "Frontend / UI",
  },
  {
    "question":
        "I prefer thinking about data structures and API logic rather than visual styles.",
    "options": [
      "Strongly Disagree",
      "Disagree",
      "Neutral",
      "Agree",
      "Strongly Agree",
    ],
    "track": "Backend",
  },
  {
    "question":
        "I enjoy the idea of building tools that people carry in their pockets everywhere.",
    "options": [
      "Strongly Disagree",
      "Disagree",
      "Neutral",
      "Agree",
      "Strongly Agree",
    ],
    "track": "Mobile Development",
  },
  {
    "question":
        "I am fascinated by statistics and finding hidden patterns in large datasets.",
    "options": [
      "Strongly Disagree",
      "Disagree",
      "Neutral",
      "Agree",
      "Strongly Agree",
    ],
    "track": "AI & Data Science",
  },
  {
    "question":
        "I enjoy investigating how systems work and finding security vulnerabilities.",
    "options": [
      "Strongly Disagree",
      "Disagree",
      "Neutral",
      "Agree",
      "Strongly Agree",
    ],
    "track": "Cybersecurity",
  },
  {
    "question":
        "I like the idea of managing servers and automating the deployment process.",
    "options": [
      "Strongly Disagree",
      "Disagree",
      "Neutral",
      "Agree",
      "Strongly Agree",
    ],
    "track": "DevOps",
  },
];
