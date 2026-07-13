class TaskModel {
  final int id;
  final String title;
  final String description;
  final bool completed;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.completed,
  });


  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      completed: json['completed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'completed': completed,
    };
  }
}