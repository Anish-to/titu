class Skill {
  final String id;
  final String name;
  final String category;
  final int level;
  final int maxLevel;
  final int xp;
  final int maxXp;

  Skill({
    required this.id,
    required this.name,
    required this.category,
    required this.level,
    required this.maxLevel,
    required this.xp,
    required this.maxXp,
  });

  int get progressPercentage => ((xp / maxXp) * 100).toInt();
}
