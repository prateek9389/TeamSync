import 'package:flutter/material.dart';

class DeveloperModel {
  final String id;
  final String name;
  final String role;
  final String avatar;
  final String coverImage;
  final String bio;
  final String college;
  final String company;
  final int experienceYears;
  final String location;
  final List<String> skills;
  final List<String> interests;
  final String github;
  final String linkedin;
  final String portfolio;
  final List<BadgeModel> badges;
  final List<ExperienceModel> experience;
  final List<ProjectModel> projects;
  final List<ReviewModel> reviews;
  final double rating;
  final int followers;
  final int following;
  final String availability; // 'Full-Time', 'Part-Time', 'Weekends Only', 'Not Available'
  final bool isPremium;

  DeveloperModel({
    required this.id,
    required this.name,
    required this.role,
    required this.avatar,
    required this.coverImage,
    required this.bio,
    required this.college,
    required this.company,
    required this.experienceYears,
    required this.location,
    required this.skills,
    required this.interests,
    required this.github,
    required this.linkedin,
    required this.portfolio,
    required this.badges,
    required this.experience,
    required this.projects,
    required this.reviews,
    required this.rating,
    required this.followers,
    required this.following,
    required this.availability,
    this.isPremium = false,
  });
}

class BadgeModel {
  final String name;
  final IconData icon;
  final Color color;
  final String description;

  BadgeModel({
    required this.name,
    required this.icon,
    required this.color,
    required this.description,
  });
}

class ExperienceModel {
  final String company;
  final String role;
  final String duration;
  final String description;

  ExperienceModel({
    required this.company,
    required this.role,
    required this.duration,
    required this.description,
  });
}

class ProjectModel {
  final String title;
  final String description;
  final String role;
  final List<String> techStack;
  final String? link;

  ProjectModel({
    required this.title,
    required this.description,
    required this.role,
    required this.techStack,
    this.link,
  });
}

class ReviewModel {
  final String reviewerName;
  final String reviewerAvatar;
  final String comment;
  final double rating;
  final String date;

  ReviewModel({
    required this.reviewerName,
    required this.reviewerAvatar,
    required this.comment,
    required this.rating,
    required this.date,
  });
}

class HackathonModel {
  final String id;
  final String title;
  final String organizer;
  final String coverImage;
  final String description;
  final String prizePool;
  final DateTime date;
  final String location;
  final List<String> tags;
  final int registeredTeams;

  HackathonModel({
    required this.id,
    required this.title,
    required this.organizer,
    required this.coverImage,
    required this.description,
    required this.prizePool,
    required this.date,
    required this.location,
    required this.tags,
    required this.registeredTeams,
  });
}

class TeamModel {
  final String id;
  final String name;
  final String description;
  final String logo;
  final DeveloperModel leader;
  final List<DeveloperModel> members;
  final List<String> requiredSkills;
  final int maxMembers;
  final String projectType; // 'Hackathon', 'Startup', 'Research', 'Freelance'
  final String visibility; // 'Public', 'Private'
  final DateTime deadline;
  final double progress;
  final List<ApplicationModel> applications;

  TeamModel({
    required this.id,
    required this.name,
    required this.description,
    required this.logo,
    required this.leader,
    required this.members,
    required this.requiredSkills,
    required this.maxMembers,
    required this.projectType,
    required this.visibility,
    required this.deadline,
    this.progress = 0.0,
    required this.applications,
  });
}

class ApplicationModel {
  final String id;
  final DeveloperModel applicant;
  final String roleApplied;
  final String note;
  final DateTime appliedAt;
  String status; // 'Pending', 'Accepted', 'Rejected'

  ApplicationModel({
    required this.id,
    required this.applicant,
    required this.roleApplied,
    required this.note,
    required this.appliedAt,
    this.status = 'Pending',
  });
}

class PostModel {
  final String id;
  final DeveloperModel author;
  final String content;
  final List<String> tags;
  final int likes;
  final int comments;
  final String timeAgo;
  bool isLiked;

  PostModel({
    required this.id,
    required this.author,
    required this.content,
    required this.tags,
    required this.likes,
    required this.comments,
    required this.timeAgo,
    this.isLiked = false,
  });
}

class MessageModel {
  final String id;
  final String senderId;
  final String text;
  final DateTime timestamp;
  final bool isRead;
  final List<String> reactions;
  final String? attachmentType; // 'image', 'document', 'voice'
  final String? attachmentName;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.text,
    required this.timestamp,
    this.isRead = false,
    this.reactions = const [],
    this.attachmentType,
    this.attachmentName,
  });
}

class ChatChannel {
  final String id;
  final String name;
  final String avatar;
  final bool isGroup;
  final DeveloperModel? otherUser;
  final List<MessageModel> messages;
  final bool isOnline;
  final String? typingUser;

  ChatChannel({
    required this.id,
    required this.name,
    required this.avatar,
    required this.isGroup,
    this.otherUser,
    required this.messages,
    this.isOnline = false,
    this.typingUser,
  });
}

class AppNotification {
  final String id;
  final String title;
  final String description;
  final String type; // 'invitation', 'application', 'message', 'hackathon', 'announcement'
  final DateTime time;
  final bool isRead;
  final Map<String, dynamic>? data;

  AppNotification({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.time,
    this.isRead = false,
    this.data,
  });
}

class DummyData {
  // Badges
  static final badgeCoder = BadgeModel(name: 'Algorithmic Ace', icon: Icons.code, color: Colors.blue, description: 'Top 5% in platform coding challenges');
  static final badgeHack = BadgeModel(name: 'Hackathon Hero', icon: Icons.emoji_events_outlined, color: Colors.amber, description: 'Won 3+ local hackathons');
  static final badgeCollab = BadgeModel(name: 'Ideal Teammate', icon: Icons.people_outline, color: Colors.green, description: 'Rated 4.8+ by all team members');
  static final badgeLeader = BadgeModel(name: 'Visionary Leader', icon: Icons.lightbulb_outline, color: Colors.purple, description: 'Successfully led 2 startup teams');

  // Developers list
  static final List<DeveloperModel> developers = [
    DeveloperModel(
      id: 'dev_1',
      name: 'Alex Rivera',
      role: 'Full Stack Developer',
      avatar: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=200&auto=format&fit=crop&q=80',
      coverImage: 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=600&auto=format&fit=crop&q=80',
      bio: 'Building scalable web & mobile apps. React, Node, Flutter. Hackathon enthusiast and open-source maintainer.',
      college: 'Stanford University',
      company: 'Vercel Inc.',
      experienceYears: 4,
      location: 'San Francisco, CA',
      skills: ['Flutter', 'React', 'Node.js', 'TypeScript', 'PostgreSQL', 'Docker'],
      interests: ['AI Agents', 'Open Source', 'Hackathons', 'SaaS Products'],
      github: 'github.com/alexrivera',
      linkedin: 'linkedin.com/in/alexrivera',
      portfolio: 'alexrivera.dev',
      badges: [badgeCoder, badgeCollab],
      experience: [
        ExperienceModel(company: 'Vercel', role: 'Software Engineer', duration: '2024 - Present', description: 'Working on serverless framework and React core extensions.'),
        ExperienceModel(company: 'Airbnb', role: 'Frontend Intern', duration: 'Summer 2023', description: 'Rebuilt searching features using React Native and GraphQL.'),
      ],
      projects: [
        ProjectModel(title: 'FastDeploy', description: 'One-click serverless templates creator.', role: 'Creator & Lead', techStack: ['TypeScript', 'Go', 'AWS']),
      ],
      reviews: [
        ReviewModel(reviewerName: 'Sarah Chen', reviewerAvatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&auto=format&fit=crop&q=80', comment: 'Alex is an incredibly fast coder. Saved our team in the last hours of the hackathon!', rating: 5.0, date: '2 weeks ago'),
      ],
      rating: 4.9,
      followers: 1240,
      following: 340,
      availability: 'Weekends Only',
      isPremium: true,
    ),
    DeveloperModel(
      id: 'dev_2',
      name: 'Sarah Chen',
      role: 'UI/UX & Product Designer',
      avatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&auto=format&fit=crop&q=80',
      coverImage: 'https://images.unsplash.com/photo-1634017839464-5c339ebe3cb4?w=600&auto=format&fit=crop&q=80',
      bio: 'Crafting minimalist, premium interface designs that user love. Specializing in mobile apps & web platforms.',
      college: 'RISD (Rhode Island School of Design)',
      company: 'Figma',
      experienceYears: 3,
      location: 'New York, NY',
      skills: ['Figma', 'Prototyping', 'User Research', 'CSS Grid', 'Adobe Creative Suite'],
      interests: ['Design Systems', 'Startups', 'Cyberpunk Aesthetics', 'No-code Builders'],
      github: 'github.com/sarahchen-design',
      linkedin: 'linkedin.com/in/sarahchen-design',
      portfolio: 'sarahchen.design',
      badges: [badgeCollab, badgeLeader],
      experience: [
        ExperienceModel(company: 'Figma', role: 'Product Designer', duration: '2024 - Present', description: 'Improving user testing frameworks and library integrations.'),
      ],
      projects: [
        ProjectModel(title: 'Neumorph UI Kit', description: 'A sleek component library for Figma and CSS.', role: 'Creator', techStack: ['Figma', 'HTML/CSS']),
      ],
      reviews: [
        ReviewModel(reviewerName: 'Marcus Aurelius', reviewerAvatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&auto=format&fit=crop&q=80', comment: 'Her sense of typography and whitespace is impeccable. Highly professional!', rating: 4.8, date: '1 month ago'),
      ],
      rating: 4.8,
      followers: 2450,
      following: 480,
      availability: 'Part-Time',
    ),
    DeveloperModel(
      id: 'dev_3',
      name: 'Marcus Vance',
      role: 'AI / Machine Learning Engineer',
      avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&auto=format&fit=crop&q=80',
      coverImage: 'https://images.unsplash.com/photo-1579783900882-c0d3dad7b119?w=600&auto=format&fit=crop&q=80',
      bio: 'Training LLMs and optimizing transformer architectures. PyTorch, HuggingFace, FastAPI. Doing research on agents.',
      college: 'MIT (Massachusetts Institute of Technology)',
      company: 'OpenAI (Research)',
      experienceYears: 5,
      location: 'Boston, MA',
      skills: ['Python', 'PyTorch', 'Transformers', 'FastAPI', 'Docker', 'Kubernetes'],
      interests: ['Neural Networks', 'Robotics', 'AGI Safety', 'Quantitative Finance'],
      github: 'github.com/marcusvance',
      linkedin: 'linkedin.com/in/marcusvance',
      portfolio: 'marcusvance.ai',
      badges: [badgeCoder, badgeHack, badgeLeader],
      experience: [
        ExperienceModel(company: 'OpenAI', role: 'AI Researcher', duration: '2023 - Present', description: 'Fine-tuning GPT models for code completion and logical execution.'),
      ],
      projects: [
        ProjectModel(title: 'CodeWhisper', description: 'Local lightweight assistant running on laptops.', role: 'Lead Researcher', techStack: ['Python', 'C++', 'LlamaCpp']),
      ],
      reviews: [
        ReviewModel(reviewerName: 'Alex Rivera', reviewerAvatar: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&auto=format&fit=crop&q=80', comment: 'The agent pipelines Marcus created are bulletproof. Best ML dev I know.', rating: 5.0, date: '3 weeks ago'),
      ],
      rating: 5.0,
      followers: 5120,
      following: 190,
      availability: 'Full-Time',
      isPremium: true,
    ),
    DeveloperModel(
      id: 'dev_4',
      name: 'Emily Watson',
      role: 'Startup Founder & Business Strategist',
      avatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&auto=format&fit=crop&q=80',
      coverImage: 'https://images.unsplash.com/photo-1557683316-973673baf926?w=600&auto=format&fit=crop&q=80',
      bio: 'Ex-VC Associate, now launching a fintech SaaS. Pitch deck builder, financial modeling expert, growth marketer.',
      college: 'Harvard Business School',
      company: 'Forge Ventures',
      experienceYears: 6,
      location: 'Miami, FL',
      skills: ['Financial Modeling', 'Pitching', 'Market Research', 'SQL', 'Product Strategy'],
      interests: ['Fintech', 'SaaS', 'Web3', 'Venture Capital'],
      github: 'github.com/emilywatson',
      linkedin: 'linkedin.com/in/emilywatson',
      portfolio: 'emilywatson.co',
      badges: [badgeLeader, badgeCollab],
      experience: [
        ExperienceModel(company: 'Forge Ventures', role: 'Senior Analyst', duration: '2021 - 2024', description: 'Assessed early stage seed checks in fintech/healthtech fields.'),
      ],
      projects: [
        ProjectModel(title: 'Apex Ledger', description: 'Cross-border payroll compliance tool for tech hires.', role: 'Founder', techStack: ['React', 'Stripe', 'Node']),
      ],
      reviews: [
        ReviewModel(reviewerName: 'Sarah Chen', reviewerAvatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&auto=format&fit=crop&q=80', comment: 'Emily is highly detail-oriented and understands exactly what investors want to see.', rating: 4.7, date: '2 months ago'),
      ],
      rating: 4.7,
      followers: 8900,
      following: 950,
      availability: 'Full-Time',
    ),
  ];

  // Hackathons List
  static final List<HackathonModel> hackathons = [
    HackathonModel(
      id: 'hack_1',
      title: 'Global AI Agent Buildathon 2026',
      organizer: 'Google DeepMind & Devpost',
      coverImage: 'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?w=500&auto=format&fit=crop&q=80',
      description: 'Build the future of autonomous workflows, coding agents, and agentic networks. Special tracks for healthcare, developer tools, and accessibility.',
      prizePool: '\$150,000',
      date: DateTime.now().add(const Duration(days: 15)),
      location: 'Hybrid (San Francisco & Virtual)',
      tags: ['AI Agents', 'LLMs', 'Google Cloud', 'Open Source'],
      registeredTeams: 423,
    ),
    HackathonModel(
      id: 'hack_2',
      title: 'Cross-Chain Web3 Hackathon',
      organizer: 'Ethereum Foundation & Solana Lab',
      coverImage: 'https://images.unsplash.com/photo-1639762681485-074b7f938ba0?w=500&auto=format&fit=crop&q=80',
      description: 'Create seamless user interfaces and liquidity pools bridged between Ethereum and Solana networks. Focus on UX, speed, and safety protocols.',
      prizePool: '\$80,000',
      date: DateTime.now().add(const Duration(days: 28)),
      location: 'Virtual',
      tags: ['Solidity', 'Rust', 'Web3', 'Security'],
      registeredTeams: 198,
    ),
    HackathonModel(
      id: 'hack_3',
      title: 'GreenTech Innovations 2026',
      organizer: 'Tesla Energy & MIT',
      coverImage: 'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=500&auto=format&fit=crop&q=80',
      description: 'Solve real-world sustainability challenges. Develop energy monitoring, battery recycling, or carbon emission calculation systems.',
      prizePool: '\$100,000',
      date: DateTime.now().add(const Duration(days: 42)),
      location: 'Boston, MA (In-person)',
      tags: ['IoT', 'Analytics', 'Hardware', 'Sustainability'],
      registeredTeams: 312,
    ),
  ];

  // Teams List
  static final List<TeamModel> teams = [
    TeamModel(
      id: 'team_1',
      name: 'AgenticCoders',
      description: 'Building an autonomous software testing coding agent for the Global AI Buildathon. We have ML skills but need a solid Flutter designer/frontend dev to make it shine.',
      logo: 'https://images.unsplash.com/photo-1614741118887-7a4ee193a5fa?w=100&auto=format&fit=crop&q=80',
      leader: developers[2], // Marcus Vance (AI researcher)
      members: [developers[2], developers[0]], // Marcus, Alex Rivera
      requiredSkills: ['Figma', 'UI/UX Design', 'Flutter Mobile', 'WebSockets'],
      maxMembers: 4,
      projectType: 'Hackathon',
      visibility: 'Public',
      deadline: DateTime.now().add(const Duration(days: 15)),
      progress: 0.45,
      applications: [
        ApplicationModel(
          id: 'app_1',
          applicant: developers[1], // Sarah Chen
          roleApplied: 'UI/UX Designer',
          note: 'Hey Marcus, I have done design systems for 3 hackathons and would love to build the dashboard UI for your testing agent.',
          appliedAt: DateTime.now().subtract(const Duration(hours: 4)),
          status: 'Pending',
        )
      ],
    ),
    TeamModel(
      id: 'team_2',
      name: 'PayFlow Finance',
      description: 'Creating a decentralized cross-border payment startup based in Miami. We are framing the pitch deck and building the MVP. Need full-stack developers and growth hackers.',
      logo: 'https://images.unsplash.com/photo-1559526324-4b87b5e36e44?w=100&auto=format&fit=crop&q=80',
      leader: developers[3], // Emily Watson
      members: [developers[3]], // Emily
      requiredSkills: ['Node.js', 'Solidity', 'Financial Regulations', 'React', 'TypeScript'],
      maxMembers: 5,
      projectType: 'Startup',
      visibility: 'Public',
      deadline: DateTime.now().add(const Duration(days: 90)),
      progress: 0.1,
      applications: [],
    ),
  ];

  // Feed Posts List
  static final List<PostModel> posts = [
    PostModel(
      id: 'post_1',
      author: developers[0], // Alex Rivera
      content: 'Just launched my open source library fast_deploy in the pub.dev market! 🚀 It allows developers to bundle and spin up cloud containers in under 10 seconds. Check it out and let me know if you want to collaborate on features.',
      tags: ['Flutter', 'OpenSource', 'Cloud', 'DevTools'],
      likes: 142,
      comments: 32,
      timeAgo: '4 hours ago',
      isLiked: true,
    ),
    PostModel(
      id: 'post_2',
      author: developers[2], // Marcus Vance
      content: 'Who is going to SF for the Global AI Buildathon next month? My team is looking for a UI designer who knows how to make charts, cards, and smooth animations. Let\'s grab coffee and code together!',
      tags: ['AIBuildathon', 'SiliconValley', 'TeammateWanted', 'Design'],
      likes: 89,
      comments: 21,
      timeAgo: '1 day ago',
    ),
  ];

  // Mock Notifications
  static final List<AppNotification> notifications = [
    AppNotification(
      id: 'not_1',
      title: 'New Applicant for AgenticCoders',
      description: 'Sarah Chen applied to join your team as a UI/UX Designer.',
      type: 'application',
      time: DateTime.now().subtract(const Duration(minutes: 30)),
      isRead: false,
    ),
    AppNotification(
      id: 'not_2',
      title: 'Invitation: Hackathon Hackers',
      description: 'Emily Watson invited you to join the PayFlow Finance startup team.',
      type: 'invitation',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false,
    ),
    AppNotification(
      id: 'not_3',
      title: 'Message from Sarah Chen',
      description: '"Is there any specific data library you guys are using for logs?"',
      type: 'message',
      time: DateTime.now().subtract(const Duration(hours: 3)),
      isRead: true,
    ),
    AppNotification(
      id: 'not_4',
      title: 'Hackathon Alert: Registration Closing',
      description: 'Global AI Agent Buildathon 2026 closes registration in 2 days.',
      type: 'hackathon',
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
    ),
  ];

  // Chat rooms simulation
  static final List<ChatChannel> chatChannels = [
    ChatChannel(
      id: 'chat_1',
      name: 'Sarah Chen',
      avatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&auto=format&fit=crop&q=80',
      isGroup: false,
      otherUser: developers[1],
      isOnline: true,
      messages: [
        MessageModel(id: 'm1', senderId: 'dev_2', text: 'Hey there! I saw your project post on the AI agent Buildathon.', timestamp: DateTime.now().subtract(const Duration(minutes: 60)), isRead: true),
        MessageModel(id: 'm2', senderId: 'current_user', text: 'Hey Sarah! Yes, we are building a coding testing agent. Do you want to see our Figma wireframes?', timestamp: DateTime.now().subtract(const Duration(minutes: 45)), isRead: true),
        MessageModel(id: 'm3', senderId: 'dev_2', text: 'Definitely! I can review it and suggest improvements for mobile layout compatibility.', timestamp: DateTime.now().subtract(const Duration(minutes: 20)), isRead: true),
        MessageModel(id: 'm4', senderId: 'dev_2', text: 'Is there any specific data library you guys are using for logs?', timestamp: DateTime.now().subtract(const Duration(minutes: 10)), isRead: false),
      ],
      typingUser: 'Sarah Chen',
    ),
    ChatChannel(
      id: 'chat_2',
      name: 'AgenticCoders (Team)',
      avatar: 'https://images.unsplash.com/photo-1614741118887-7a4ee193a5fa?w=100&auto=format&fit=crop&q=80',
      isGroup: true,
      messages: [
        MessageModel(id: 'tm1', senderId: 'dev_3', text: 'I finalized the PyTorch embedding pipeline.', timestamp: DateTime.now().subtract(const Duration(hours: 3)), isRead: true),
        MessageModel(id: 'tm2', senderId: 'dev_1', text: 'Awesome. I integrated it with our Dart stream controllers. The latency is under 150ms!', timestamp: DateTime.now().subtract(const Duration(hours: 2)), isRead: true),
      ],
    )
  ];
}
