import '../model/skill.dart';

class SkillService {
  final List<Skill> _skills = [
    Skill(
      id: '1',
      name: 'Flutter',
      category: 'Mobile',
      level: 4,
      maxLevel: 5,
      xp: 750,
      maxXp: 1000,
    ),
    Skill(
      id: '2',
      name: 'Dart',
      category: 'Programming',
      level: 4,
      maxLevel: 5,
      xp: 680,
      maxXp: 1000,
    ),
    Skill(
      id: '3',
      name: 'Firebase',
      category: 'Backend',
      level: 3,
      maxLevel: 5,
      xp: 450,
      maxXp: 1000,
    ),
    Skill(
      id: '4',
      name: 'JavaScript',
      category: 'Programming',
      level: 3,
      maxLevel: 5,
      xp: 520,
      maxXp: 1000,
    ),
    Skill(
      id: '5',
      name: 'Python',
      category: 'Programming',
      level: 3,
      maxLevel: 5,
      xp: 600,
      maxXp: 1000,
    ),
  ];

  Future<List<Skill>> getAllSkills() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _skills;
  }

  Future<Skill?> getSkill(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _skills.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> updateSkillProgress(String id, int newXp) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      final skill = _skills.firstWhere((s) => s.id == id);
      skill.xp + newXp;
    } catch (e) {
      // Skill not found
    }
  }
}
