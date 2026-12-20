/// The CareerCompass rubric: each career track is a list of skill categories,
/// and each category a list of explicit, weighted criteria. A student's
/// progress is the weighted share of criteria they meet, so every percentage
/// the app shows can be traced back to concrete evidence.
library;

/// Which external profile link can serve as an (unverified) signal.
enum LinkSignal { github, leetcode, codechef, linkedin }

class Criterion {
  const Criterion({
    required this.key,
    required this.label,
    required this.weight,
    required this.task,
    required this.taskDetail,
    this.skills = const [],
    this.linkSignal,
    this.needsContribution = false,
    this.minutes = 45,
  });

  final String key;
  final String label;
  final int weight;

  /// Self-reporting any of these skills meets the criterion; an accepted
  /// project role using one of them meets it with verified evidence.
  final List<String> skills;

  /// A linked profile of this kind meets the criterion as inferred evidence.
  final LinkSignal? linkSignal;

  /// Only an owner-confirmed project role can meet this criterion.
  final bool needsContribution;

  /// The roadmap task that works toward this criterion.
  final String task;
  final String taskDetail;
  final int minutes;
}

class SkillCategory {
  const SkillCategory(this.key, this.title, this.criteria);

  final String key;
  final String title;
  final List<Criterion> criteria;
}

class CareerTrack {
  const CareerTrack({
    required this.key,
    required this.title,
    required this.description,
    required this.focusSkills,
    required this.categories,
  });

  final String key;
  final String title;
  final String description;
  final List<String> focusSkills;
  final List<SkillCategory> categories;

  Iterable<Criterion> get criteria => categories.expand((c) => c.criteria);
}

const careerTracks = <CareerTrack>[
  CareerTrack(
    key: 'sde',
    title: 'Software Development Engineer',
    description:
        'Build and ship software at scale. Strong problem solving, CS '
        'fundamentals and real development experience.',
    focusSkills: ['DSA', 'Java', 'C++', 'Python', 'SQL', 'REST APIs', 'Git'],
    categories: [
      SkillCategory('dsa', 'Data structures & algorithms', [
        Criterion(
          key: 'sde_dsa_core',
          label: 'Arrays, strings, hashing and recursion',
          weight: 3,
          skills: ['DSA', 'Algorithms', 'Data Structures'],
          task: 'Solve 3 array/hashing problems',
          taskDetail:
              'Pick easy-medium problems on two pointers and hash maps. '
              'Write the time and space complexity for each.',
          minutes: 60,
        ),
        Criterion(
          key: 'sde_dsa_practice',
          label: 'Regular practice on a coding platform',
          weight: 2,
          linkSignal: LinkSignal.leetcode,
          task: 'Set up a weekly practice log',
          taskDetail:
              'Link a LeetCode or CodeChef profile (optional) and plan 4 '
              'problems for this week.',
          minutes: 20,
        ),
        Criterion(
          key: 'sde_dsa_graphs',
          label: 'Trees, graphs and BFS/DFS',
          weight: 2,
          skills: ['Graphs', 'Trees'],
          task: 'Learn BFS and DFS on graphs',
          taskDetail:
              'Implement both traversals from scratch, then solve one '
              'shortest-path-in-a-grid problem.',
          minutes: 75,
        ),
        Criterion(
          key: 'sde_dsa_dp',
          label: 'Dynamic programming basics',
          weight: 2,
          skills: ['Dynamic Programming'],
          task: 'Work through 2 classic DP problems',
          taskDetail:
              'Climbing stairs and 0/1 knapsack: write the recurrence '
              'first, then the table.',
          minutes: 60,
        ),
      ]),
      SkillCategory('cs', 'CS fundamentals', [
        Criterion(
          key: 'sde_cs_oop',
          label: 'Object-oriented design',
          weight: 2,
          skills: ['OOP', 'Java', 'C++', 'Dart'],
          task: 'Model a library system with classes',
          taskDetail:
              'Use inheritance and interfaces; explain one SOLID '
              'principle you applied.',
        ),
        Criterion(
          key: 'sde_cs_db',
          label: 'Databases and SQL',
          weight: 2,
          skills: ['SQL', 'PostgreSQL', 'MySQL', 'DBMS'],
          task: 'Practice joins and indexes in SQL',
          taskDetail:
              'Write 5 queries with JOIN and GROUP BY on a sample '
              'schema, and explain when an index helps.',
        ),
        Criterion(
          key: 'sde_cs_os',
          label: 'Operating systems & networking basics',
          weight: 1,
          skills: ['Operating Systems', 'Computer Networks'],
          task: 'Revise processes, threads and HTTP',
          taskDetail:
              'Summarise process vs thread, deadlocks, and what '
              'happens when you open a URL.',
        ),
      ]),
      SkillCategory('dev', 'Development experience', [
        Criterion(
          key: 'sde_dev_git',
          label: 'Version control with Git',
          weight: 1,
          skills: ['Git', 'GitHub'],
          linkSignal: LinkSignal.github,
          task: 'Push a project to GitHub with a README',
          taskDetail:
              'Use branches and meaningful commits; add setup steps '
              'to the README.',
          minutes: 30,
        ),
        Criterion(
          key: 'sde_dev_api',
          label: 'Building or integrating REST APIs',
          weight: 2,
          skills: ['REST APIs', 'Node.js', 'Serverpod', 'Django', 'Spring'],
          task: 'Build a small REST API',
          taskDetail:
              'Create two endpoints backed by a database and call '
              'them from a client.',
          minutes: 90,
        ),
        Criterion(
          key: 'sde_dev_team',
          label: 'Contributed to a team project',
          weight: 3,
          needsContribution: true,
          task: 'Apply to a project role on TeamUp',
          taskDetail:
              'Pick an open role that uses your skills and send a '
              'short, specific application.',
          minutes: 20,
        ),
      ]),
      SkillCategory('interview', 'Interview preparation', [
        Criterion(
          key: 'sde_int_resume',
          label: 'One-page resume with projects',
          weight: 1,
          linkSignal: LinkSignal.linkedin,
          task: 'Draft a one-page resume',
          taskDetail: 'Lead with projects; quantify one outcome for each.',
          minutes: 45,
        ),
        Criterion(
          key: 'sde_int_mock',
          label: 'Mock interview practice',
          weight: 1,
          task: 'Do a 30-minute mock interview',
          taskDetail:
              'Pair with a friend: one DSA problem, talk through '
              'your approach out loud.',
          minutes: 30,
        ),
      ]),
    ],
  ),
  CareerTrack(
    key: 'aiml',
    title: 'AI/ML Engineer',
    description:
        'Design, train and deploy machine-learning models. Maths, Python '
        'and hands-on model building.',
    focusSkills: ['Python', 'Machine Learning', 'PyTorch', 'Pandas', 'NLP'],
    categories: [
      SkillCategory('math', 'Mathematics', [
        Criterion(
          key: 'ai_math_la',
          label: 'Linear algebra & probability',
          weight: 2,
          skills: ['Linear Algebra', 'Statistics', 'Probability'],
          task: 'Revise vectors, matrices and Bayes',
          taskDetail:
              'Work 5 exercises on matrix multiplication and one on '
              'Bayes\' rule.',
          minutes: 60,
        ),
      ]),
      SkillCategory('python', 'Python & data', [
        Criterion(
          key: 'ai_py_core',
          label: 'Python programming',
          weight: 2,
          skills: ['Python'],
          task: 'Write a data-cleaning script',
          taskDetail:
              'Load a CSV, handle missing values and print summary '
              'statistics.',
        ),
        Criterion(
          key: 'ai_py_pandas',
          label: 'NumPy & Pandas',
          weight: 2,
          skills: ['Pandas', 'NumPy'],
          task: 'Explore a dataset with Pandas',
          taskDetail:
              'Group, filter and plot one insight from a public '
              'dataset.',
        ),
      ]),
      SkillCategory('ml', 'Machine learning', [
        Criterion(
          key: 'ai_ml_classic',
          label: 'Classic ML with scikit-learn',
          weight: 3,
          skills: ['Machine Learning', 'scikit-learn'],
          task: 'Train and evaluate a classifier',
          taskDetail:
              'Use a train/test split; report accuracy, precision '
              'and recall.',
          minutes: 75,
        ),
        Criterion(
          key: 'ai_ml_dl',
          label: 'Deep learning framework',
          weight: 2,
          skills: ['PyTorch', 'TensorFlow', 'Deep Learning'],
          task: 'Build a small neural network',
          taskDetail: 'Train an MNIST classifier and plot the loss curve.',
          minutes: 90,
        ),
        Criterion(
          key: 'ai_ml_nlp',
          label: 'NLP or computer vision basics',
          weight: 1,
          skills: ['NLP', 'Computer Vision', 'LLMs'],
          task: 'Try a pretrained model',
          taskDetail:
              'Run a sentiment or image model and evaluate it on 20 '
              'examples of your own.',
        ),
      ]),
      SkillCategory('practice', 'Applied experience', [
        Criterion(
          key: 'ai_prac_github',
          label: 'Public ML notebooks or repos',
          weight: 1,
          linkSignal: LinkSignal.github,
          task: 'Publish one notebook to GitHub',
          taskDetail: 'Explain the problem, data and result in the README.',
          minutes: 30,
        ),
        Criterion(
          key: 'ai_prac_team',
          label: 'Contributed to an ML project',
          weight: 3,
          needsContribution: true,
          task: 'Apply to an AI/ML project role',
          taskDetail:
              'Look for roles on TeamUp that use Python or ML and '
              'welcome learners.',
          minutes: 20,
        ),
      ]),
    ],
  ),
  CareerTrack(
    key: 'mobile',
    title: 'Mobile App Developer',
    description:
        'Build polished cross-platform apps. Flutter, state management, '
        'APIs and a shipped app.',
    focusSkills: ['Flutter', 'Dart', 'REST APIs', 'Firebase', 'UI/UX'],
    categories: [
      SkillCategory('core', 'Flutter fundamentals', [
        Criterion(
          key: 'mob_core_dart',
          label: 'Dart language',
          weight: 2,
          skills: ['Dart'],
          task: 'Complete a Dart language tour',
          taskDetail:
              'Cover null safety, async/await and collections; '
              'write 5 small exercises.',
        ),
        Criterion(
          key: 'mob_core_flutter',
          label: 'Flutter widgets & layouts',
          weight: 3,
          skills: ['Flutter'],
          task: 'Rebuild a screen from a popular app',
          taskDetail:
              'Use Row, Column, Stack and ListView; make it '
              'responsive.',
          minutes: 75,
        ),
        Criterion(
          key: 'mob_core_state',
          label: 'State management',
          weight: 2,
          skills: ['Provider', 'Riverpod', 'Bloc'],
          task: 'Add state management to a to-do app',
          taskDetail:
              'Use Provider or Riverpod; keep UI and logic '
              'separate.',
        ),
      ]),
      SkillCategory('backend', 'Data & backend', [
        Criterion(
          key: 'mob_be_api',
          label: 'API integration',
          weight: 2,
          skills: ['REST APIs', 'Serverpod', 'Firebase'],
          task: 'Call a REST API from Flutter',
          taskDetail:
              'Show loading, error and empty states for a list '
              'from an API.',
          minutes: 60,
        ),
        Criterion(
          key: 'mob_be_db',
          label: 'Persistence & databases',
          weight: 1,
          skills: ['SQL', 'Firebase', 'PostgreSQL', 'SQLite'],
          task: 'Persist data locally or in a backend',
          taskDetail: 'Save and reload user data across app restarts.',
        ),
      ]),
      SkillCategory('product', 'Product & shipping', [
        Criterion(
          key: 'mob_prod_ui',
          label: 'UI/UX sense',
          weight: 1,
          skills: ['UI/UX', 'Figma'],
          task: 'Critique and redesign one screen',
          taskDetail: 'Sketch in Figma and list three usability fixes.',
        ),
        Criterion(
          key: 'mob_prod_github',
          label: 'Public app repositories',
          weight: 1,
          linkSignal: LinkSignal.github,
          task: 'Publish an app repo with screenshots',
          taskDetail: 'Add a README with a GIF of the app.',
          minutes: 30,
        ),
        Criterion(
          key: 'mob_prod_team',
          label: 'Contributed to a team app',
          weight: 3,
          needsContribution: true,
          task: 'Apply to a Flutter role on TeamUp',
          taskDetail:
              'Choose a project at prototype stage where your '
              'contribution will be visible.',
          minutes: 20,
        ),
      ]),
    ],
  ),
  CareerTrack(
    key: 'web',
    title: 'Full-Stack Web Developer',
    description:
        'Build web apps end to end: modern frontends, APIs, databases '
        'and deployment.',
    focusSkills: ['JavaScript', 'React', 'Node.js', 'SQL', 'REST APIs'],
    categories: [
      SkillCategory('frontend', 'Frontend', [
        Criterion(
          key: 'web_fe_basics',
          label: 'HTML, CSS & JavaScript',
          weight: 2,
          skills: ['JavaScript', 'HTML', 'CSS', 'TypeScript'],
          task: 'Build a responsive landing page',
          taskDetail: 'Use flexbox/grid and make it work at phone width.',
          minutes: 60,
        ),
        Criterion(
          key: 'web_fe_react',
          label: 'A component framework',
          weight: 3,
          skills: ['React', 'Next.js', 'Vue', 'Angular'],
          task: 'Build a React app with routing',
          taskDetail:
              'Two pages, shared state and data fetched from an '
              'API.',
          minutes: 90,
        ),
      ]),
      SkillCategory('backend', 'Backend', [
        Criterion(
          key: 'web_be_api',
          label: 'Server & REST APIs',
          weight: 3,
          skills: ['Node.js', 'Express', 'REST APIs', 'Django'],
          task: 'Build a CRUD API',
          taskDetail:
              'Create, read, update and delete one resource with '
              'validation.',
          minutes: 90,
        ),
        Criterion(
          key: 'web_be_db',
          label: 'Databases',
          weight: 2,
          skills: ['SQL', 'PostgreSQL', 'MongoDB', 'MySQL'],
          task: 'Design a schema for a blog',
          taskDetail: 'Posts, users and comments with the right relations.',
        ),
      ]),
      SkillCategory('shipping', 'Shipping', [
        Criterion(
          key: 'web_ship_git',
          label: 'Git & public code',
          weight: 1,
          skills: ['Git', 'GitHub'],
          linkSignal: LinkSignal.github,
          task: 'Open a pull request on a repo',
          taskDetail: 'Even on your own repo: branch, PR, review, merge.',
          minutes: 30,
        ),
        Criterion(
          key: 'web_ship_deploy',
          label: 'Deployment',
          weight: 1,
          skills: ['Docker', 'Vercel', 'AWS', 'Deployment'],
          task: 'Deploy an app publicly',
          taskDetail:
              'Ship one project to a free hosting tier and share '
              'the link.',
          minutes: 45,
        ),
        Criterion(
          key: 'web_ship_team',
          label: 'Contributed to a team project',
          weight: 3,
          needsContribution: true,
          task: 'Apply to a web project role',
          taskDetail:
              'Find a role on TeamUp that uses your frontend or '
              'backend skills.',
          minutes: 20,
        ),
      ]),
    ],
  ),
];

CareerTrack? trackByKey(String? key) {
  for (final track in careerTracks) {
    if (track.key == key) return track;
  }
  return null;
}

/// Skills offered as suggestions in onboarding and project forms.
const skillSuggestions = <String>[
  'Flutter',
  'Dart',
  'Python',
  'Java',
  'C++',
  'JavaScript',
  'TypeScript',
  'React',
  'Node.js',
  'SQL',
  'PostgreSQL',
  'Firebase',
  'REST APIs',
  'Serverpod',
  'Machine Learning',
  'PyTorch',
  'TensorFlow',
  'Pandas',
  'NumPy',
  'NLP',
  'Computer Vision',
  'DSA',
  'Git',
  'UI/UX',
  'Figma',
  'Docker',
  'Cybersecurity',
  'Linux',
];
