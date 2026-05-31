import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/internship.dart';

class InternshipService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Real-world data pool
  final List<Internship> _mockInternships = [
    Internship(
      id: '1',
      company: 'Google',
      logo: '🏢',
      position: 'Flutter Developer Intern',
      location: 'Mountain View, CA',
      type: 'Onsite',
      salary: '\$5000/mo',
      price: 'Free',
      deadline: '2 weeks left',
      description: 'Join the Flutter team at Google to build world-class mobile experiences. Work on real production features used by millions.',
      requirements: ['Proficient in Dart', 'Enrolled in CS degree', 'Knowledge of Material Design'],
      responsibilities: ['Write clean code', 'Fix UI bugs', 'Collaborate with senior engineers'],
      duration: '3 Months',
      seatsLeft: 5,
      matchPercentage: 95,
      postedDays: 2,
      skills: ['Flutter', 'Dart', 'Git'],
      verified: true,
      featured: true,
      trending: true,
    ),
    Internship(
      id: '2',
      company: 'Tesla',
      logo: '⚡',
      position: 'AI Software Intern',
      location: 'Palo Alto, CA',
      type: 'Hybrid',
      salary: '\$4500/mo',
      price: 'Free',
      deadline: '1 month left',
      description: 'Help build the future of sustainable energy. Work on computer vision and autopilot software.',
      requirements: ['Python proficiency', 'Math background', 'Knowledge of PyTorch'],
      responsibilities: ['Train neural networks', 'Data collection', 'Simulate Autopilot scenarios'],
      duration: '6 Months',
      seatsLeft: 2,
      matchPercentage: 85,
      postedDays: 5,
      skills: ['Python', 'AI', 'C++'],
      verified: true,
      featured: true,
      trending: true,
    ),
    Internship(
      id: '3',
      company: 'Be Practical Academy',
      logo: '🎓',
      position: 'Full-Stack Developer Program',
      location: 'Remote',
      type: 'Remote',
      salary: 'Stipend based',
      price: '\$199',
      deadline: 'Ongoing',
      description: 'A premium accelerated program focused on building real-world production apps with Flutter and Node.js.',
      requirements: ['Basic Logic', 'Persistence', 'Passion for code'],
      responsibilities: ['Build 5 live projects', 'Weekly code reviews', 'Team collaboration'],
      duration: '6 Months',
      seatsLeft: 50,
      matchPercentage: 100,
      postedDays: 1,
      skills: ['React', 'Node.js', 'Firebase', 'Flutter'],
      verified: true,
      featured: true,
      trending: true,
    ),
  ];

  Future<List<Internship>> getAllInternships() async {
    // In a production app, you would fetch these from: _db.collection('jobs').get();
    await Future.delayed(const Duration(milliseconds: 800));
    return _mockInternships;
  }

  Future<Internship?> getById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockInternships.firstWhere((i) => i.id == id);
    } catch (e) {
      return null;
    }
  }

  // REAL FIREBASE ACTION: Apply for an internship and save to Firestore
  Future<void> applyToInternship(String internshipId) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception("Please login first");

    final applicationData = {
      'internshipId': internshipId,
      'userId': user.uid,
      'appliedAt': FieldValue.serverTimestamp(),
      'status': 'Under Review',
    };

    // 1. Save to global applications collection
    await _db.collection('applications').add(applicationData);

    // 2. Save to user's private history
    await _db
        .collection('users')
        .doc(user.uid)
        .collection('my_applications')
        .doc(internshipId)
        .set(applicationData);

    // 3. Trigger a notification in Firestore
    await _db
        .collection('users')
        .doc(user.uid)
        .collection('notifications')
        .add({
      'type': 'internship',
      'title': 'Application Received',
      'message': 'Your application for internship #$internshipId has been sent successfully.',
      'time': DateTime.now().toIso8601String(),
      'read': false,
      'isArchived': false,
    });
  }

  Future<List<Internship>> getTrendingInternships() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockInternships.where((i) => i.trending).toList();
  }

  Future<List<Internship>> filterInternships(String category) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (category == 'all') return _mockInternships;
    if (category == 'remote') return _mockInternships.where((i) => i.type == 'Remote').toList();
    return _mockInternships;
  }

  Future<List<Internship>> searchInternships(String query) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockInternships.where((i) =>
    i.position.toLowerCase().contains(query.toLowerCase()) ||
        i.company.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}