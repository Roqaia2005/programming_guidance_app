class CourseModel {
  final String id;
  final String title;
  final String description;
  final String imagePath;
  final List<String> roadmap;
  final List<String> courses;
  final List<String> topics;
  final List<ResourceModel> resources;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.roadmap,
    required this.courses,
    required this.topics,
    required this.resources,
  });
}

class ResourceModel {
  final String title;
  final String url;
  final String type; // 'video', 'article', 'book', 'course'

  ResourceModel({required this.title, required this.url, required this.type});
}
