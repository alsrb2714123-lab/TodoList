class Todo {
  String title;
  int exp;
  bool done;
  String item;

  Todo({
    required this.title,
    required this.exp,
    required this.item,
    this.done = false,
  });
}