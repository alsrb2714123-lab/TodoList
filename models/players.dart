class Player {
  int level;
  int exp;
  List<String> items;

  Player({
    this.level = 1,
    this.exp = 0,
    List<String>? items,
  }) : items = items ?? [];
}