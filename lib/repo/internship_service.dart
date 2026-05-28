import '../model/internship.dart';

class InternshipService {
  final List<Internship> _mockInternships = [
    Internship(
      id: '1',
      company: 'Google',
      logo: '🏢',
      position: 'Flutter Developer Intern',
      location: 'Mountain View, CA',
      type: 'Onsite',
      salary: '\$5000/mo',
      deadline: '2 weeks left',
      description: 'Join the Flutter team at Google to build world-class mobile experiences. You will work alongside senior engineers to develop new features and optimize performance. Google is committed to diversity and inclusion.',
      requirements: ['Enrolled in CS degree', 'Proficient in Dart', 'Experience with mobile development', 'Good communication skills'],
      responsibilities: ['Write clean, maintainable code', 'Collaborate with designers', 'Participate in code reviews', 'Fix bugs and optimize UI'],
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
      deadline: '1 month left',
      description: 'Work on Autopilot systems and neural networks. You will be part of the core software team building the future of transportation. Help us accelerate the transition to sustainable energy.',
      requirements: ['Python proficiency', 'Knowledge of PyTorch or TensorFlow', 'Strong math background', 'Knowledge of C++'],
      responsibilities: ['Train neural networks', 'Data collection and cleaning', 'Optimize inference speed', 'Simulate Autopilot scenarios'],
      duration: '6 Months',
      seatsLeft: 2,
      matchPercentage: 85,
      postedDays: 5,
      skills: ['Python', 'PyTorch', 'C++'],
      verified: true,
      featured: true,
      trending: true,
    ),
    Internship(
      id: '3',
      company: 'Meta',
      logo: '♾️',
      position: 'Product Design Intern',
      location: 'Remote',
      type: 'Remote',
      salary: '\$4800/mo',
      deadline: '3 days left',
      description: 'Help design the next generation of social interaction in the Metaverse. Work on interfaces used by billions of people. We look for designers who can imagine the impossible.',
      requirements: ['UI/UX portfolio', 'Figma proficiency', 'User research skills', 'Adobe Creative Cloud'],
      responsibilities: ['Create high-fidelity mockups', 'User testing', 'Iterate on feedback', 'Maintain design system'],
      duration: '4 Months',
      seatsLeft: 3,
      matchPercentage: 70,
      postedDays: 1,
      skills: ['Figma', 'UI Design', 'Research'],
      verified: true,
      featured: false,
      trending: true,
    ),
    Internship(
      id: '4',
      company: 'Apple',
      logo: '🍎',
      position: 'Hardware Engineering Intern',
      location: 'Cupertino, CA',
      type: 'Onsite',
      salary: '\$5200/mo',
      deadline: '1 week left',
      description: 'Work on the hardware that powers the next generation of Apple products. You will assist in design verification, board bringing-up, and performance characterization.',
      requirements: ['Background in Electrical Engineering', 'Experience with CAD tools', 'Knowledge of Verilog/VHDL'],
      responsibilities: ['PCB design assistance', 'Signal integrity analysis', 'Hardware testing and debugging'],
      duration: '6 Months',
      seatsLeft: 4,
      matchPercentage: 80,
      postedDays: 4,
      skills: ['Electrical Engineering', 'PCB Design', 'Verilog'],
      verified: true,
      featured: true,
      trending: false,
    ),
    Internship(
      id: '5',
      company: 'Amazon',
      logo: '📦',
      position: 'Cloud Infrastructure Intern',
      location: 'Seattle, WA',
      type: 'Hybrid',
      salary: '\$4900/mo',
      deadline: '3 weeks left',
      description: 'Join AWS and help scale the infrastructure that runs the modern web. You will work on automation, scalability, and security of cloud services.',
      requirements: ['Knowledge of networking', 'Experience with Linux', 'Basic understanding of AWS services'],
      responsibilities: ['Infrastructure automation', 'Monitoring service health', 'Security auditing'],
      duration: '3 Months',
      seatsLeft: 8,
      matchPercentage: 75,
      postedDays: 7,
      skills: ['AWS', 'Linux', 'Python'],
      verified: true,
      featured: false,
      trending: true,
    ),
    Internship(
      id: '6',
      company: 'Netflix',
      logo: '🎬',
      position: 'Video Engineering Intern',
      location: 'Los Gatos, CA',
      type: 'Onsite',
      salary: '\$6000/mo',
      deadline: '5 days left',
      description: 'Help optimize video delivery to millions of screens around the world. Work on codecs, streaming protocols, and player stability.',
      requirements: ['C++ proficiency', 'Interest in multimedia processing', 'Strong algorithm knowledge'],
      responsibilities: ['Codec optimization', 'Player performance analysis', 'Streaming protocol research'],
      duration: '4 Months',
      seatsLeft: 2,
      matchPercentage: 65,
      postedDays: 3,
      skills: ['C++', 'Multimedia', 'Networking'],
      verified: true,
      featured: true,
      trending: true,
    ),
  ];

  Future<List<Internship>> getAllInternships() async {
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
