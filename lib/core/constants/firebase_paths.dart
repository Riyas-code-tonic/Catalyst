class FirestorePaths {
  FirestorePaths._();

  // Top-level collections
  static const users = 'users';
  static const teams = 'teams';
  static const teamMembers = 'team_members';
  static const tasks = 'tasks';
  static const messages = 'messages';
  static const hackathons = 'hackathons';
  static const hackathonRegistrations = 'hackathon_registrations';
  static const userSkills = 'user_skills';
  static const questProgress = 'quest_progress';
  static const notifications = 'notifications';

  // Subcollection under tasks
  static String taskUpdates(String taskId) => 'tasks/$taskId/task_updates';
}