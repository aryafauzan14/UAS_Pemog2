// lib/project.dart
import 'team_member.dart';

class Project {
  final String id;
  final String name;
  final String location;
  final String status;
  final int progress;
  final double currentDepth;
  final double targetDepth;
  final String startDate;
  final String endDate;
  final String budget;
  final String client;
  final String description;
  final List<TeamMember> team;

  Project({
    required this.id,
    required this.name,
    required this.location,
    required this.status,
    required this.progress,
    required this.currentDepth,
    required this.targetDepth,
    required this.startDate,
    required this.endDate,
    required this.budget,
    required this.client,
    required this.description,
    required this.team,
  });
}