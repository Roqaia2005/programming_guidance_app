import 'package:programming_guidance_app/features/welcome_and_explore/data/models/course_model.dart';



final List<CourseModel> coursesData = [
  CourseModel(
    id: '1',
    title: 'Web Development',
    description:
        'Master the fundamentals of web development including HTML, CSS, JavaScript, and modern frameworks. Build responsive and interactive websites.',
    imagePath: 'assets/images/image.png',
    roadmap: [
      'Learn HTML & CSS basics',
      'Master JavaScript fundamentals',
      'Explore frontend frameworks (React/Vue)',
      'Learn backend development (Node.js)',
      'Understand databases (SQL/NoSQL)',
      'Deploy your first web application',
    ],
    courses: [
      'HTML & CSS Fundamentals',
      'JavaScript Complete Guide',
      'React.js for Beginners',
      'Node.js Backend Development',
      'Database Design & Management',
    ],
    topics: [
      'HTML5',
      'CSS3',
      'JavaScript',
      'React',
      'Node.js',
      'MongoDB',
      'REST APIs',
      'Git & GitHub',
    ],
    resources: [
      ResourceModel(
        title: 'MDN Web Docs',
        url: 'https://developer.mozilla.org',
        type: 'article',
      ),
      ResourceModel(
        title: 'JavaScript.info',
        url: 'https://javascript.info',
        type: 'course',
      ),
      ResourceModel(
        title: 'Eloquent JavaScript',
        url: 'https://eloquentjavascript.net',
        type: 'book',
      ),
      ResourceModel(
        title: 'React Official Tutorial',
        url: 'https://react.dev',
        type: 'video',
      ),
    ],
  ),
  CourseModel(
    id: '2',
    title: 'Mobile Development',
    description:
        'Learn to build native and cross-platform mobile applications using Flutter, React Native, and native development tools.',
    imagePath: 'assets/images/image.png',
    roadmap: [
      'Choose your platform (iOS/Android/Cross-platform)',
      'Learn programming fundamentals',
      'Master mobile UI/UX design',
      'Understand app architecture',
      'Learn state management',
      'Publish your first app',
    ],
    courses: [
      'Flutter Development',
      'React Native Basics',
      'Mobile UI/UX Design',
      'App State Management',
      'App Publishing Guide',
    ],
    topics: [
      'Flutter',
      'Dart',
      'React Native',
      'State Management',
      'API Integration',
      'App Store',
      'Firebase',
      'Testing',
    ],
    resources: [
      ResourceModel(
        title: 'Flutter Documentation',
        url: 'https://flutter.dev',
        type: 'article',
      ),
      ResourceModel(
        title: 'React Native Tutorial',
        url: 'https://reactnative.dev',
        type: 'course',
      ),
      ResourceModel(
        title: 'Mobile App Design Guide',
        url: 'https://example.com',
        type: 'book',
      ),
    ],
  ),
  CourseModel(
    id: '3',
    title: 'Data Science',
    description:
        'Dive into data science with Python, machine learning, data analysis, and visualization techniques to extract insights from data.',
    imagePath: 'assets/images/image.png',
    roadmap: [
      'Learn Python programming',
      'Master data manipulation (Pandas)',
      'Learn data visualization',
      'Explore machine learning basics',
      'Work on real projects',
      'Build a data science portfolio',
    ],
    courses: [
      'Python for Data Science',
      'Pandas & NumPy',
      'Data Visualization with Matplotlib',
      'Machine Learning Fundamentals',
      'Deep Learning Basics',
    ],
    topics: [
      'Python',
      'Pandas',
      'NumPy',
      'Matplotlib',
      'Scikit-learn',
      'TensorFlow',
      'Jupyter',
      'Statistics',
    ],
    resources: [
      ResourceModel(
        title: 'Kaggle Learn',
        url: 'https://kaggle.com/learn',
        type: 'course',
      ),
      ResourceModel(
        title: 'Python Data Science Handbook',
        url: 'https://jakevdp.github.io',
        type: 'book',
      ),
      ResourceModel(
        title: 'Data Science Tutorials',
        url: 'https://example.com',
        type: 'video',
      ),
    ],
  ),
];
