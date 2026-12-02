// ---------------------------------------------------------------------------
// EDIT ME: every piece of text on the site lives in this one file.
//
// Anything wrapped in [brackets] or marked `TODO(raf)` is a placeholder that
// could not be found in public sources (GitHub profile, public repos, the old
// Jekyll blog's About page). Replace or delete it before going live.
// ---------------------------------------------------------------------------

import 'models.dart';

const profile = Profile(
  name: 'Raf',
  // TODO(raf): full name, if you want it shown.
  fullName: 'Raf',
  role: 'Software Engineer',
  location: 'Gelang Patah, Johor · Singapore',
  motto: "Everyone's a genius until they execute.",
  heroIntro:
      'I build payment systems, backend services and mobile apps, and I '
      'tinker with AI on the side. Mad curious about how things work.',
  // TODO(raf): drop a photo at site/web/assets/avatar.jpg and set this to
  // 'assets/avatar.jpg' (or any https URL). Empty shows initials.
  avatarUrl: 'https://avatars.githubusercontent.com/u/6120781?v=4',
  about: [
    'I studied Electronics Engineering at Multimedia University (MMU), '
        'Cyberjaya. During my final years I spent many hours learning to '
        'code: exploring my Fedora box, writing Python on a Raspberry Pi, '
        'building websites and mobile apps, and wiring up any IoT device I '
        'could get my hands on.',
    'Since then I have worked on payment gateways and e-recharge platforms '
        'handling tens of thousands of transactions a day, and on enterprise '
        'Java systems in insurance. On the side I ship Flutter apps, write a '
        'blog, teach people to code, and experiment with computer vision and '
        'LLM tooling.',
    'Off the keyboard you will find me on a basketball court or out camping.',
  ],
  skillGroups: [
    SkillGroup('Backend', [
      'Java',
      'Spring Boot',
      'Python',
      'REST & SOAP APIs',
      'Payment integration',
    ]),
    SkillGroup('Mobile & Web', ['Flutter', 'Dart', 'Streamlit', 'HTML/CSS']),
    SkillGroup('Data', ['MySQL', 'Oracle']),
    SkillGroup('Ops', ['Linux', 'Bash', 'Docker', 'Tomcat', 'Git', 'Azure']),
    SkillGroup('AI', ['PyTorch', 'YOLO object detection', 'LLMs & RAG']),
  ],
  experience: [
    Job(
      company: 'CPF Board (CPFB)',
      location: 'Singapore',
      title: 'Senior Consultant',
      period: '2023 – Present',
      summary:
          'Many hats. One is delivering CareShield Life policy execution at '
          'CPF Board, improving millions of lives. With the other, I tinker '
          'with and build AI-assisted engineering tools that analyse change '
          'impact, modernize legacy code, prepare test data and automate '
          'testing, plus RAG-based knowledge and code search measured with '
          'proper LLM evaluation.',
    ),
    Job(
      company: 'AIA, Cyberjaya Tech Centre',
      title: 'Senior Java Developer',
      period: 'Oct 2021 – 2023',
      summary:
          'Enterprise Java services for SG insurance platforms. We made the '
          'app 60% faster and won an award!',
    ),
    Job(
      company: 'Kendra Solutions',
      location: 'Kuala Lumpur',
      title: 'Software Engineer',
      period: '2016 – 2021',
      summary:
          'Payment gateway, payment integration and e-recharge systems '
          'handling tens of thousands of daily transactions.',
    ),
    Job(
      company: 'Accenture',
      location: 'Manila, Kuala Lumpur, Kelana Jaya',
      title: 'Junior Software Engineer',
      period: '2015 – 2016',
      summary:
          'Joined 3 months before graduating and missed my graduation (I was '
          'in Manila). Went wherever the projects needed me.',
    ),
    Job(
      company: 'T-Systems',
      location: 'Cyberjaya',
      // TODO(raf): your actual title at T-Systems.
      title: 'Part-time IT Engineer',
      period: '2012 – 2015',
      summary:
          'Learned early that if I had to do something twice, I should script '
          'it. VMs for oil and gas clients across Southeast Asia, automation '
          'for SAP-based workflows.',
    ),
  ],
  // Shown after the jobs.
  education: [
    Job(
      company: 'Multimedia University (MMU), Cyberjaya',
      title: 'Electronics Engineering, majoring in Telecommunications',
      period: '2015',
      summary: 'Poor but driven.',
    ),
  ],
  // Big numbers shown under the hero. Keep them true and checkable.
  stats: [
    Stat(
      '15',
      'years',
      'since my first IT job at T-Systems, Cyberjaya in 2012, while still '
          'studying, spinning up VMs for oil and gas clients across Southeast '
          'Asia and scripting SAP workflows',
    ),
    Stat(
      '10,000s',
      'per day',
      'transactions through payment systems I worked on',
    ),
    Stat('160+', 'posts', 'on the blog since 2017'),
    Stat('5', 'apps', 'shipped with Flutter to Google Play and the App Store'),
  ],
  blogUrl: 'https://mrafsyam.github.io/blog/',
  blogBlurb:
      'Writing since 2017 about Linux, Java, Git, databases and how to get '
      'into software development.',
  links: [
    Link('GitHub', 'https://github.com/mrafsyam', LinkKind.github),
    Link('X / Twitter', 'https://twitter.com/mrafsyam', LinkKind.twitter),
    Link('Telegram', 'https://t.me/everybodycheeze', LinkKind.telegram),
    Link(
      'Instagram',
      'https://www.instagram.com/zeroquitgenes',
      LinkKind.instagram,
    ),
    Link('Blog', 'https://mrafsyam.github.io/blog/', LinkKind.blog),
    // TODO(raf): add LinkedIn and/or email if you want them public, e.g.
    // Link('LinkedIn', 'https://www.linkedin.com/in/[you]', LinkKind.linkedin),
    // Link('Email', 'mailto:[you@example.com]', LinkKind.email),
  ],
);
