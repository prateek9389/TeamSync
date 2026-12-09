import 'package:flutter/material.dart';
import '../constants/dummy_data.dart';

class AppStateProvider extends ChangeNotifier {
  // Mock logged-in user profile (alex Rivera is the active developer in context)
  late DeveloperModel _currentUser;
  DeveloperModel get currentUser => _currentUser;

  // Local state replicas
  List<DeveloperModel> _developers = [];
  List<HackathonModel> _hackathons = [];
  List<TeamModel> _teams = [];
  List<PostModel> _posts = [];
  List<AppNotification> _notifications = [];
  List<ChatChannel> _chatChannels = [];
  List<String> _bookmarkedTeamIds = [];

  // Active filters for discover
  String _searchQuery = '';
  String _selectedProjectType = 'All'; // 'All', 'Hackathon', 'Startup', 'Research', 'Freelance'
  String _selectedExperience = 'All'; // 'All', 'Junior', 'Mid', 'Senior'
  String _selectedAvailability = 'All'; // 'All', 'Full-Time', 'Part-Time', 'Weekends Only'
  List<String> _selectedSkills = [];

  AppStateProvider() {
    _initData();
  }

  void _initData() {
    _currentUser = DeveloperModel(
      id: 'current_user',
      name: 'Prateek Sharma',
      role: 'Mobile & Cloud Architect',
      avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=200&auto=format&fit=crop&q=80',
      coverImage: 'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?w=600&auto=format&fit=crop&q=80',
      bio: 'Crafting premium digital products. Flutter, AWS, Rust. Passionate about design systems and scale.',
      college: 'IIT Delhi',
      company: 'Antigravity Labs',
      experienceYears: 5,
      location: 'New Delhi, India',
      skills: ['Flutter', 'Dart', 'Go', 'AWS', 'TensorFlow', 'Figma'],
      interests: ['AI Tools', 'Startups', 'System Design'],
      github: 'github.com/prateek',
      linkedin: 'linkedin.com/in/prateek',
      portfolio: 'prateek.dev',
      badges: [DummyData.badgeCoder, DummyData.badgeLeader],
      experience: [
        ExperienceModel(company: 'Antigravity Labs', role: 'Lead Architect', duration: '2025 - Present', description: 'Architecting decentralized agent networks.'),
      ],
      projects: [],
      reviews: [],
      rating: 5.0,
      followers: 120,
      following: 80,
      availability: 'Full-Time',
      isPremium: true,
    );

    _developers = List.from(DummyData.developers);
    _hackathons = List.from(DummyData.hackathons);
    _teams = List.from(DummyData.teams);
    _posts = List.from(DummyData.posts);
    _notifications = List.from(DummyData.notifications);
    _chatChannels = List.from(DummyData.chatChannels);
    _bookmarkedTeamIds = ['team_1'];
  }

  // Getters
  List<DeveloperModel> get developers => _developers;
  List<HackathonModel> get hackathons => _hackathons;
  List<TeamModel> get teams => _teams;
  List<PostModel> get posts => _posts;
  List<AppNotification> get notifications => _notifications;
  List<ChatChannel> get chatChannels => _chatChannels;
  List<String> get bookmarkedTeamIds => _bookmarkedTeamIds;

  String get searchQuery => _searchQuery;
  String get selectedProjectType => _selectedProjectType;
  String get selectedExperience => _selectedExperience;
  String get selectedAvailability => _selectedAvailability;
  List<String> get selectedSkills => _selectedSkills;

  int get unreadNotificationsCount => _notifications.where((n) => !n.isRead).length;

  // Bookmarking Teams
  bool isTeamBookmarked(String teamId) => _bookmarkedTeamIds.contains(teamId);

  void toggleBookmarkTeam(String teamId) {
    if (_bookmarkedTeamIds.contains(teamId)) {
      _bookmarkedTeamIds.remove(teamId);
    } else {
      _bookmarkedTeamIds.add(teamId);
    }
    notifyListeners();
  }

  // Messaging System
  void sendMessage(String channelId, String text, {String? attachmentType, String? attachmentName}) {
    final channelIndex = _chatChannels.indexWhere((c) => c.id == channelId);
    if (channelIndex != -1) {
      final newMessage = MessageModel(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        senderId: _currentUser.id,
        text: text,
        timestamp: DateTime.now(),
        isRead: true,
        attachmentType: attachmentType,
        attachmentName: attachmentName,
      );
      
      final updatedMessages = List<MessageModel>.from(_chatChannels[channelIndex].messages)..add(newMessage);
      
      _chatChannels[channelIndex] = ChatChannel(
        id: _chatChannels[channelIndex].id,
        name: _chatChannels[channelIndex].name,
        avatar: _chatChannels[channelIndex].avatar,
        isGroup: _chatChannels[channelIndex].isGroup,
        otherUser: _chatChannels[channelIndex].otherUser,
        isOnline: _chatChannels[channelIndex].isOnline,
        typingUser: null,
        messages: updatedMessages,
      );
      
      notifyListeners();

      // Trigger automatic simulation reply from mock user after 1.5 seconds if it's a DM
      if (!_chatChannels[channelIndex].isGroup) {
        _simulateReply(channelId);
      }
    }
  }

  void _simulateReply(String channelId) async {
    await Future.delayed(const Duration(seconds: 2));
    final channelIndex = _chatChannels.indexWhere((c) => c.id == channelId);
    if (channelIndex != -1) {
      final replyMessage = MessageModel(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        senderId: _chatChannels[channelIndex].otherUser!.id,
        text: 'Sounds great! Let\'s synchronize our code bases tomorrow morning.',
        timestamp: DateTime.now(),
        reactions: ['👍'],
      );
      
      final updatedMessages = List<MessageModel>.from(_chatChannels[channelIndex].messages)..add(replyMessage);
      
      _chatChannels[channelIndex] = ChatChannel(
        id: _chatChannels[channelIndex].id,
        name: _chatChannels[channelIndex].name,
        avatar: _chatChannels[channelIndex].avatar,
        isGroup: _chatChannels[channelIndex].isGroup,
        otherUser: _chatChannels[channelIndex].otherUser,
        isOnline: _chatChannels[channelIndex].isOnline,
        messages: updatedMessages,
      );

      // Add to notifications
      _notifications.insert(0, AppNotification(
        id: 'not_${DateTime.now().millisecondsSinceEpoch}',
        title: 'New message from ${_chatChannels[channelIndex].name}',
        description: replyMessage.text,
        type: 'message',
        time: DateTime.now(),
      ));
      
      notifyListeners();
    }
  }

  // Adding emoji reactions to message
  void addReaction(String channelId, String messageId, String reaction) {
    final channelIndex = _chatChannels.indexWhere((c) => c.id == channelId);
    if (channelIndex != -1) {
      final messages = _chatChannels[channelIndex].messages;
      final msgIndex = messages.indexWhere((m) => m.id == messageId);
      if (msgIndex != -1) {
        final existingReactions = List<String>.from(messages[msgIndex].reactions);
        if (existingReactions.contains(reaction)) {
          existingReactions.remove(reaction);
        } else {
          existingReactions.add(reaction);
        }
        messages[msgIndex] = MessageModel(
          id: messages[msgIndex].id,
          senderId: messages[msgIndex].senderId,
          text: messages[msgIndex].text,
          timestamp: messages[msgIndex].timestamp,
          isRead: messages[msgIndex].isRead,
          attachmentType: messages[msgIndex].attachmentType,
          attachmentName: messages[msgIndex].attachmentName,
          reactions: existingReactions,
        );
        notifyListeners();
      }
    }
  }

  // Feed Actions
  void toggleLikePost(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];
      _posts[index] = PostModel(
        id: post.id,
        author: post.author,
        content: post.content,
        tags: post.tags,
        likes: post.isLiked ? post.likes - 1 : post.likes + 1,
        comments: post.comments,
        timeAgo: post.timeAgo,
        isLiked: !post.isLiked,
      );
      notifyListeners();
    }
  }

  void addCommentToPost(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];
      _posts[index] = PostModel(
        id: post.id,
        author: post.author,
        content: post.content,
        tags: post.tags,
        likes: post.likes,
        comments: post.comments + 1,
        timeAgo: post.timeAgo,
        isLiked: post.isLiked,
      );
      notifyListeners();
    }
  }

  // Team Actions
  void createTeam(TeamModel newTeam) {
    _teams.add(newTeam);
    
    // Add notification
    _notifications.insert(0, AppNotification(
      id: 'not_${DateTime.now().millisecondsSinceEpoch}',
      title: 'Team Created successfully',
      description: 'Your new team "${newTeam.name}" has been registered publically.',
      type: 'announcement',
      time: DateTime.now(),
    ));

    notifyListeners();
  }

  void updateTeam(TeamModel updatedTeam) {
    final index = _teams.indexWhere((t) => t.id == updatedTeam.id);
    if (index != -1) {
      _teams[index] = updatedTeam;
      notifyListeners();
    }
  }

  void deleteTeam(String teamId) {
    _teams.removeWhere((t) => t.id == teamId);
    notifyListeners();
  }

  void submitApplication(String teamId, String role, String note) {
    final teamIndex = _teams.indexWhere((t) => t.id == teamId);
    if (teamIndex != -1) {
      final app = ApplicationModel(
        id: 'app_${DateTime.now().millisecondsSinceEpoch}',
        applicant: _currentUser,
        roleApplied: role,
        note: note,
        appliedAt: DateTime.now(),
        status: 'Pending',
      );
      
      final updatedApps = List<ApplicationModel>.from(_teams[teamIndex].applications)..add(app);
      
      _teams[teamIndex] = TeamModel(
        id: _teams[teamIndex].id,
        name: _teams[teamIndex].name,
        description: _teams[teamIndex].description,
        logo: _teams[teamIndex].logo,
        leader: _teams[teamIndex].leader,
        members: _teams[teamIndex].members,
        requiredSkills: _teams[teamIndex].requiredSkills,
        maxMembers: _teams[teamIndex].maxMembers,
        projectType: _teams[teamIndex].projectType,
        visibility: _teams[teamIndex].visibility,
        deadline: _teams[teamIndex].deadline,
        progress: _teams[teamIndex].progress,
        applications: updatedApps,
      );

      // Notify the owner (if simulated)
      _notifications.insert(0, AppNotification(
        id: 'not_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Application Submitted',
        description: 'You applied to join "${_teams[teamIndex].name}" as a $role.',
        type: 'application',
        time: DateTime.now(),
      ));
      
      notifyListeners();
    }
  }

  void handleApplicationStatus(String teamId, String appId, String status) {
    final teamIndex = _teams.indexWhere((t) => t.id == teamId);
    if (teamIndex != -1) {
      final team = _teams[teamIndex];
      final appIndex = team.applications.indexWhere((a) => a.id == appId);
      if (appIndex != -1) {
        final application = team.applications[appIndex];
        application.status = status;

        if (status == 'Accepted') {
          // Add applicant to members list
          final updatedMembers = List<DeveloperModel>.from(team.members)..add(application.applicant);
          _teams[teamIndex] = TeamModel(
            id: team.id,
            name: team.name,
            description: team.description,
            logo: team.logo,
            leader: team.leader,
            members: updatedMembers,
            requiredSkills: team.requiredSkills,
            maxMembers: team.maxMembers,
            projectType: team.projectType,
            visibility: team.visibility,
            deadline: team.deadline,
            progress: team.progress,
            applications: team.applications,
          );
        }
        
        notifyListeners();
      }
    }
  }

  // Search & Filter Operations
  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilterProjectType(String type) {
    _selectedProjectType = type;
    notifyListeners();
  }

  void setFilterExperience(String exp) {
    _selectedExperience = exp;
    notifyListeners();
  }

  void setFilterAvailability(String avail) {
    _selectedAvailability = avail;
    notifyListeners();
  }

  void toggleFilterSkill(String skill) {
    if (_selectedSkills.contains(skill)) {
      _selectedSkills.remove(skill);
    } else {
      _selectedSkills.add(skill);
    }
    notifyListeners();
  }

  void clearFilters() {
    _selectedProjectType = 'All';
    _selectedExperience = 'All';
    _selectedAvailability = 'All';
    _selectedSkills.clear();
    _searchQuery = '';
    notifyListeners();
  }

  // Update profile details
  void updateProfile({
    required String name,
    required String role,
    required String bio,
    required String location,
    required List<String> skills,
    required List<String> interests,
    required String github,
    required String linkedin,
    required String portfolio,
    required String availability,
  }) {
    _currentUser = DeveloperModel(
      id: _currentUser.id,
      name: name,
      role: role,
      avatar: _currentUser.avatar,
      coverImage: _currentUser.coverImage,
      bio: bio,
      college: _currentUser.college,
      company: _currentUser.company,
      experienceYears: _currentUser.experienceYears,
      location: location,
      skills: skills,
      interests: interests,
      github: github,
      linkedin: linkedin,
      portfolio: portfolio,
      badges: _currentUser.badges,
      experience: _currentUser.experience,
      projects: _currentUser.projects,
      reviews: _currentUser.reviews,
      rating: _currentUser.rating,
      followers: _currentUser.followers,
      following: _currentUser.following,
      availability: availability,
      isPremium: _currentUser.isPremium,
    );
    notifyListeners();
  }

  // Notifications Operations
  void markNotificationAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      final not = _notifications[index];
      _notifications[index] = AppNotification(
        id: not.id,
        title: not.title,
        description: not.description,
        type: not.type,
        time: not.time,
        isRead: true,
        data: not.data,
      );
      notifyListeners();
    }
  }

  void markAllNotificationsAsRead() {
    _notifications = _notifications.map((n) {
      return AppNotification(
        id: n.id,
        title: n.title,
        description: n.description,
        type: n.type,
        time: n.time,
        isRead: true,
        data: n.data,
      );
    }).toList();
    notifyListeners();
  }
}
