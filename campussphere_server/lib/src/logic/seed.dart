/// Sample data so the feed, TeamUp and Opportunity Radar are not empty on a
/// fresh install. Everything here is flagged `isSample` and labelled in the
/// app; opportunity dates are illustrative and relative to the seed time.
library;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

Future<void> seedIfEmpty(Session session) async {
  if (await Project.db.count(session) > 0) return;
  session.log('Seeding CampusSphere sample data');

  final now = DateTime.now().toUtc();
  DateTime inDays(int d, [int hour = 18]) =>
      DateTime.utc(now.year, now.month, now.day, hour).add(Duration(days: d));

  Future<StudentProfile> profile(
    String name,
    String dept,
    int year,
    List<String> skills,
    List<String> interests,
    String bio,
  ) => StudentProfile.db.insertRow(
    session,
    StudentProfile(
      fullName: name,
      college: 'Sample Institute of Technology',
      department: dept,
      year: year,
      bio: bio,
      skills: skills,
      interests: interests,
      weeklyHours: 8,
      isSample: true,
    ),
  );

  final ananya = await profile(
    'Ananya Rao',
    'CSE',
    4,
    ['Flutter', 'Dart', 'Serverpod', 'PostgreSQL', 'Python', 'NLP'],
    ['App', 'AI/ML'],
    'Building tools that make campus life easier.',
  );
  final rahul = await profile(
    'Rahul Mehta',
    'IT',
    3,
    ['React', 'Node.js', 'JavaScript', 'PostgreSQL', 'Git'],
    ['Web'],
    'Full-stack dev, hackathon regular.',
  );
  final priya = await profile(
    'Priya Nair',
    'AI & DS',
    3,
    ['Python', 'PyTorch', 'Computer Vision', 'Pandas'],
    ['AI/ML'],
    'ML for agriculture and health.',
  );
  final arjun = await profile(
    'Arjun Singh',
    'CSE',
    2,
    ['C++', 'DSA', 'React', 'JavaScript'],
    ['CP', 'Web'],
    'Competitive programmer. 4-star on CodeChef.',
  );
  final meera = await profile(
    'Meera Iyer',
    'ECE',
    4,
    ['Python', 'Cybersecurity', 'JavaScript', 'Machine Learning'],
    ['Cybersecurity', 'AI/ML'],
    'Security research and CTFs.',
  );
  final kabir = await profile(
    'Kabir Das',
    'CSE',
    2,
    ['Flutter', 'Dart', 'Firebase', 'UI/UX'],
    ['App'],
    'Shipped my first app to 600 students.',
  );
  final sneha = await profile(
    'Sneha Kulkarni',
    'CSE',
    3,
    ['Python', 'NLP', 'LLMs', 'REST APIs'],
    ['AI/ML'],
    'Making study material easier to digest.',
  );
  final vikram = await profile(
    'Vikram Joshi',
    'Mechanical',
    3,
    ['TypeScript', 'Next.js', 'PostgreSQL', 'Figma'],
    ['Web'],
    'Mech student who fell in love with web dev.',
  );

  Future<Project> project(
    StudentProfile owner, {
    required String title,
    required String tagline,
    required String description,
    required String category,
    required List<String> tech,
    required List<String> required,
    required ProjectStage stage,
    required int team,
    required int hours,
    required List<String> contributions,
    required int cover,
    required int likes,
    String? repo,
  }) => Project.db.insertRow(
    session,
    Project(
      ownerId: owner.id!,
      title: title,
      tagline: tagline,
      description: description,
      category: category,
      techStack: tech,
      requiredSkills: required,
      stage: stage,
      teamSize: team,
      weeklyCommitmentHours: hours,
      contributionTypes: contributions,
      repoUrl: repo,
      coverStyle: cover,
      likeCount: likes,
      isSample: true,
    ),
  );

  Future<void> vacancy(
    Project p,
    String role,
    String responsibilities,
    List<String> required, {
    List<String> nice = const [],
    int hours = 5,
    int weeks = 8,
    bool learners = true,
  }) => ProjectVacancy.db.insertRow(
    session,
    ProjectVacancy(
      projectId: p.id!,
      role: role,
      responsibilities: responsibilities,
      requiredSkills: required,
      niceToHaveSkills: nice,
      hoursPerWeek: hours,
      durationWeeks: weeks,
      openToLearners: learners,
    ),
  );

  final assistant = await project(
    ananya,
    title: 'AI-Powered Campus Assistant',
    tagline: 'Ask anything about campus: timetables, events, rules.',
    description:
        'A chat assistant that answers questions from the college '
        'handbook, timetables and notice board. The Flutter app talks to '
        'a Serverpod backend that indexes documents and retrieves answers '
        'with citations.',
    category: 'AI/ML',
    tech: ['Flutter', 'Dart', 'Serverpod', 'PostgreSQL', 'NLP'],
    required: ['Flutter', 'REST APIs', 'SQL'],
    stage: ProjectStage.prototype,
    team: 2,
    hours: 5,
    contributions: ['UI development', 'Backend development', 'Testing'],
    cover: 0,
    likes: 42,
  );
  await vacancy(
    assistant,
    'Flutter developer',
    'Build the chat UI, onboarding and settings screens.',
    ['Flutter', 'Dart'],
    nice: ['REST APIs'],
    hours: 5,
  );
  await vacancy(
    assistant,
    'UI/UX designer',
    'Design the chat experience and a simple design system in Figma.',
    ['Figma', 'UI/UX'],
    hours: 4,
    weeks: 6,
  );
  await vacancy(
    assistant,
    'Backend contributor',
    'Add endpoints for document upload and answer feedback.',
    ['Serverpod', 'SQL'],
    nice: ['PostgreSQL'],
    hours: 6,
  );

  final studySync = await project(
    rahul,
    title: 'StudySync',
    tagline: 'Find study partners for any course in two taps.',
    description:
        'Match with classmates by course, time slot and study style. '
        'Includes shared pomodoro rooms and exam countdowns.',
    category: 'Web',
    tech: ['React', 'Node.js', 'PostgreSQL'],
    required: ['React', 'JavaScript'],
    stage: ProjectStage.mvp,
    team: 3,
    hours: 6,
    contributions: ['Frontend', 'Testing'],
    cover: 1,
    likes: 31,
  );
  await vacancy(
    studySync,
    'React frontend developer',
    'Build the matching flow and the study-room UI.',
    ['React', 'JavaScript'],
    nice: ['TypeScript'],
    hours: 6,
  );

  final crop = await project(
    priya,
    title: 'LeafLens: Crop Disease Detector',
    tagline: 'Point your camera at a leaf, get a diagnosis offline.',
    description:
        'A lightweight vision model that runs on-device to detect common '
        'crop diseases, with a Flutter app for farmers in low-connectivity '
        'areas.',
    category: 'AI/ML',
    tech: ['Python', 'PyTorch', 'Computer Vision', 'Flutter'],
    required: ['Python', 'Machine Learning'],
    stage: ProjectStage.prototype,
    team: 2,
    hours: 6,
    contributions: ['Model training', 'Data labelling', 'App development'],
    cover: 2,
    likes: 57,
  );
  await vacancy(
    crop,
    'ML contributor',
    'Clean the dataset, train baselines and evaluate accuracy.',
    ['Python', 'Machine Learning'],
    nice: ['PyTorch', 'Pandas'],
    hours: 6,
  );
  await vacancy(
    crop,
    'Flutter developer',
    'Build the camera screen and integrate the on-device model.',
    ['Flutter', 'Dart'],
    hours: 5,
  );

  final cpLadder = await project(
    arjun,
    title: 'CP Ladder',
    tagline: 'A personalised ladder of problems for your next rating.',
    description:
        'Pulls your solved problems (with your permission) and suggests '
        'the next ten at the right difficulty.',
    category: 'CP',
    tech: ['React', 'C++', 'Node.js'],
    required: ['Node.js', 'SQL'],
    stage: ProjectStage.idea,
    team: 1,
    hours: 4,
    contributions: ['Backend development'],
    cover: 3,
    likes: 18,
  );
  await vacancy(
    cpLadder,
    'Backend developer',
    'Design the problem database and recommendation API.',
    ['Node.js', 'SQL'],
    nice: ['DSA'],
    hours: 4,
  );

  final phish = await project(
    meera,
    title: 'PhishGuard',
    tagline: 'A browser extension that flags phishing pages.',
    description:
        'Combines URL heuristics and a small classifier to warn students '
        'about fake login pages targeting campus accounts.',
    category: 'Cybersecurity',
    tech: ['JavaScript', 'Python', 'Machine Learning'],
    required: ['Cybersecurity', 'JavaScript'],
    stage: ProjectStage.mvp,
    team: 2,
    hours: 5,
    contributions: ['Research', 'Extension development'],
    cover: 4,
    likes: 26,
  );
  await vacancy(
    phish,
    'Security researcher',
    'Collect phishing samples and test detection rules.',
    ['Cybersecurity'],
    nice: ['Python'],
    hours: 4,
    learners: true,
  );

  final canteen = await project(
    kabir,
    title: 'Canteen Queue',
    tagline: 'Order ahead, skip the lunch rush.',
    description:
        'Live canteen menu with pre-orders and pickup slots. Used by 600 '
        'students in a pilot.',
    category: 'App',
    tech: ['Flutter', 'Firebase'],
    required: ['Flutter'],
    stage: ProjectStage.launched,
    team: 2,
    hours: 3,
    contributions: ['Testing', 'UI development'],
    cover: 5,
    likes: 64,
  );
  await vacancy(
    canteen,
    'QA tester',
    'Write test cases and run them before each release.',
    ['Flutter'],
    hours: 3,
    weeks: 4,
  );

  final notes = await project(
    sneha,
    title: 'NoteNinja',
    tagline: 'Turn 60 slides into a one-page revision sheet.',
    description:
        'Summarises lecture slides and notes into revision sheets and '
        'quiz questions using an LLM, with sources highlighted.',
    category: 'AI/ML',
    tech: ['Python', 'NLP', 'LLMs', 'REST APIs'],
    required: ['React', 'REST APIs'],
    stage: ProjectStage.prototype,
    team: 1,
    hours: 5,
    contributions: ['Frontend', 'Prompt design'],
    cover: 6,
    likes: 39,
  );
  await vacancy(
    notes,
    'Frontend developer',
    'Build the upload and revision-sheet viewer.',
    ['React', 'REST APIs'],
    nice: ['TypeScript'],
    hours: 5,
  );

  final clubHub = await project(
    vikram,
    title: 'Club Hub',
    tagline: 'Every club event on campus, in one calendar.',
    description:
        'Clubs post events, students RSVP and get reminders. Early idea '
        'looking for co-founders.',
    category: 'Web',
    tech: ['Next.js', 'TypeScript', 'PostgreSQL'],
    required: ['TypeScript', 'SQL'],
    stage: ProjectStage.idea,
    team: 1,
    hours: 6,
    contributions: ['Full-stack development', 'Design'],
    cover: 7,
    likes: 12,
  );
  await vacancy(
    clubHub,
    'Full-stack developer',
    'Help build the first version end to end.',
    ['TypeScript', 'SQL'],
    nice: ['Next.js'],
    hours: 6,
  );

  final comments = [
    (assistant, rahul, 'Would love an API so other apps can use this!'),
    (assistant, kabir, 'The citation feature is a great idea.'),
    (crop, meera, 'Have you tried data augmentation for the rare classes?'),
    (canteen, ananya, 'Used this last week, saved me 20 minutes.'),
    (notes, priya, 'Does it handle handwritten notes?'),
  ];
  for (final (p, author, text) in comments) {
    await ProjectComment.db.insertRow(
      session,
      ProjectComment(
        projectId: p.id!,
        profileId: author.id!,
        authorName: author.fullName,
        text: text,
      ),
    );
  }
  for (final p in [assistant, crop, canteen, notes]) {
    final count = comments.where((c) => c.$1.id == p.id).length;
    await Project.db.updateRow(session, p.copyWith(commentCount: count));
  }

  await Opportunity.db.insert(session, [
    Opportunity(
      title: 'MLH Global Hack Week (sample entry)',
      organizer: 'Major League Hacking',
      type: OpportunityType.hackathon,
      domains: ['Web', 'App', 'AI/ML'],
      description:
          'A week of online hackathon challenges, workshops and mini-events '
          'open to student hackers.',
      eligibility: 'Students and recent graduates; check MLH rules.',
      officialUrl: 'https://mlh.io',
      registrationDeadline: inDays(2),
      submissionDeadline: inDays(6),
      mode: 'Online',
      teamSizeMin: 1,
      teamSizeMax: 4,
      requiredSkills: ['Git', 'JavaScript'],
      deliverables: ['Demo video', 'GitHub repository', 'Project write-up'],
      isSample: true,
    ),
    Opportunity(
      title: 'Smart India Hackathon (sample entry)',
      organizer: 'Government of India',
      type: OpportunityType.hackathon,
      domains: ['App', 'Web', 'AI/ML'],
      description:
          'A national hackathon where student teams solve problem '
          'statements from ministries and industry.',
      eligibility: 'Teams of 6 from the same institute, incl. 1 woman member.',
      officialUrl: 'https://www.sih.gov.in',
      registrationDeadline: inDays(10),
      submissionDeadline: inDays(24),
      mode: 'Hybrid',
      teamSizeMin: 6,
      teamSizeMax: 6,
      requiredSkills: ['Flutter', 'REST APIs', 'UI/UX'],
      deliverables: ['Idea presentation', 'Demo video'],
      isSample: true,
    ),
    Opportunity(
      title: 'Google Summer of Code (sample entry)',
      organizer: 'Google',
      type: OpportunityType.internship,
      domains: ['Open Source', 'Web', 'AI/ML'],
      description:
          'A remote program where contributors work with open-source '
          'organisations on a coding project with a mentor.',
      eligibility: '18+ and new to open source, or a student; see the rules.',
      officialUrl: 'https://summerofcode.withgoogle.com',
      submissionDeadline: inDays(20),
      mode: 'Online',
      requiredSkills: ['Git', 'Python'],
      deliverables: ['Project proposal'],
      isSample: true,
    ),
    Opportunity(
      title: 'Kaggle Playground Series (sample entry)',
      organizer: 'Kaggle',
      type: OpportunityType.competition,
      domains: ['AI/ML'],
      description:
          'Monthly tabular machine-learning competitions, good for '
          'practising modelling and feature engineering.',
      eligibility: 'Open to everyone with a Kaggle account.',
      officialUrl: 'https://www.kaggle.com/competitions',
      submissionDeadline: inDays(12),
      mode: 'Online',
      teamSizeMin: 1,
      teamSizeMax: 5,
      requiredSkills: ['Python', 'Pandas', 'Machine Learning'],
      deliverables: ['Prediction file', 'Notebook'],
      isSample: true,
    ),
    Opportunity(
      title: 'ICPC Regional Contest (sample entry)',
      organizer: 'ICPC Foundation',
      type: OpportunityType.competition,
      domains: ['CP'],
      description:
          'Team-based algorithmic programming contest for university '
          'students.',
      eligibility: 'Teams of 3 from the same university.',
      officialUrl: 'https://icpc.global',
      registrationDeadline: inDays(15),
      submissionDeadline: inDays(30, 10),
      mode: 'Offline',
      teamSizeMin: 3,
      teamSizeMax: 3,
      requiredSkills: ['DSA', 'C++'],
      deliverables: [],
      isSample: true,
    ),
    Opportunity(
      title: 'Flutter Build Night (sample campus event)',
      organizer: 'Sample Institute Developer Club',
      type: OpportunityType.workshop,
      domains: ['App'],
      description:
          'An evening workshop: build and ship a small Flutter app with '
          'mentors from the senior batch.',
      eligibility: 'All years. Bring a laptop.',
      registrationDeadline: inDays(3, 12),
      submissionDeadline: inDays(4),
      mode: 'Offline, Lab 3',
      requiredSkills: ['Flutter'],
      deliverables: [],
      isSample: true,
    ),
    Opportunity(
      title: 'Startup Cell SDE Internship (sample listing)',
      organizer: 'Sample Institute Incubation Centre',
      type: OpportunityType.internship,
      domains: ['Web', 'App'],
      description:
          'A 10-week internship with campus startups building real '
          'products. Stipend provided.',
      eligibility: '2nd year and above.',
      submissionDeadline: inDays(9),
      mode: 'Hybrid',
      requiredSkills: ['DSA', 'REST APIs', 'Git'],
      deliverables: ['Resume'],
      isSample: true,
    ),
    Opportunity(
      title: 'Inter-College Cyber CTF (sample campus event)',
      organizer: 'Sample Institute Security Club',
      type: OpportunityType.competition,
      domains: ['Cybersecurity'],
      description: 'A 24-hour jeopardy-style capture-the-flag contest.',
      eligibility: 'Teams of up to 3 students.',
      registrationDeadline: inDays(5),
      submissionDeadline: inDays(7, 9),
      mode: 'Online',
      teamSizeMin: 1,
      teamSizeMax: 3,
      requiredSkills: ['Cybersecurity', 'Linux', 'Python'],
      deliverables: [],
      isSample: true,
    ),
  ]);
}
