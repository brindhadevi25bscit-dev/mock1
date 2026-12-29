import 'package:flutter/material.dart';

enum DisasterType {
  flood,
  earthquake,
  cyclone,
  fire,
  landslide,
}

class UserAccount {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String region;
  final String passwordSalt;
  final String passwordHash;
  final DateTime createdAt;

  const UserAccount({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.region,
    required this.passwordSalt,
    required this.passwordHash,
    required this.createdAt,
  });

  UserAccount copyWith({
    String? fullName,
    String? phone,
    String? region,
  }) {
    return UserAccount(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email,
      phone: phone ?? this.phone,
      region: region ?? this.region,
      passwordSalt: passwordSalt,
      passwordHash: passwordHash,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'region': region,
        'passwordSalt': passwordSalt,
        'passwordHash': passwordHash,
        'createdAt': createdAt.toIso8601String(),
      };

  factory UserAccount.fromJson(Map<String, dynamic> json) => UserAccount(
        id: json['id'] as String? ?? '',
        fullName: json['fullName'] as String? ?? 'Citizen',
        email: json['email'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        region: json['region'] as String? ?? 'All India (National)',
        passwordSalt: json['passwordSalt'] as String? ?? '',
        passwordHash: json['passwordHash'] as String? ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class PracticalExample {
  final String scenario;
  final String safeAction;
  final String whyItWorks;

  const PracticalExample({
    required this.scenario,
    required this.safeAction,
    required this.whyItWorks,
  });
}

class SafetyStep {
  final String title;
  final String detail;
  final IconData icon;

  const SafetyStep({
    required this.title,
    required this.detail,
    required this.icon,
  });
}

class DisasterGuide {
  final DisasterType type;
  final String id;
  final String title;
  final String shortTitle;
  final String tagline;
  final String overview;
  final String goldenRule;
  final String alertLevel;
  final Color color;
  final IconData icon;
  final List<String> warningSigns;
  final List<SafetyStep> beforeSteps;
  final List<SafetyStep> duringSteps;
  final List<SafetyStep> afterSteps;
  final List<String> dos;
  final List<String> donts;
  final List<PracticalExample> examples;
  final List<String> keyTakeaways;

  const DisasterGuide({
    required this.type,
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.tagline,
    required this.overview,
    required this.goldenRule,
    required this.alertLevel,
    required this.color,
    required this.icon,
    required this.warningSigns,
    required this.beforeSteps,
    required this.duringSteps,
    required this.afterSteps,
    required this.dos,
    required this.donts,
    required this.examples,
    required this.keyTakeaways,
  });
}

class ShelterTypeInfo {
  final String title;
  final String subtitle;
  final String description;
  final String idealFor;
  final String typicalDuration;
  final IconData icon;
  final Color color;
  final List<String> keyFeatures;

  const ShelterTypeInfo({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.idealFor,
    required this.typicalDuration,
    required this.icon,
    required this.color,
    required this.keyFeatures,
  });
}

class ShelterFacility {
  final String name;
  final String description;
  final IconData icon;
  final Color color;

  const ShelterFacility({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class LearningLesson {
  final String heading;
  final String body;
  final String? example;

  const LearningLesson({
    required this.heading,
    required this.body,
    this.example,
  });
}

class LearningTopic {
  final String id;
  final String title;
  final String category;
  final String summary;
  final int readMinutes;
  final IconData icon;
  final Color color;
  final String? linkedGuideId;
  final String linkedQuizCategory;
  final List<LearningLesson> lessons;
  final List<String> importantPoints;
  final List<String> keyTakeaways;

  const LearningTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.readMinutes,
    required this.icon,
    required this.color,
    this.linkedGuideId,
    required this.linkedQuizCategory,
    required this.lessons,
    required this.importantPoints,
    required this.keyTakeaways,
  });
}

class QuizQuestion {
  final String id;
  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class QuizAttempt {
  final String id;
  final String category;
  final int totalQuestions;
  final int correctAnswers;
  final int incorrectAnswers;
  final DateTime completedAt;

  const QuizAttempt({
    required this.id,
    required this.category,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.incorrectAnswers,
    required this.completedAt,
  });

  double get percentage =>
      totalQuestions == 0 ? 0 : (correctAnswers / totalQuestions) * 100;

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'totalQuestions': totalQuestions,
        'correctAnswers': correctAnswers,
        'incorrectAnswers': incorrectAnswers,
        'completedAt': completedAt.toIso8601String(),
      };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
        id: json['id'] as String? ?? '',
        category: json['category'] as String? ?? 'Mixed',
        totalQuestions: json['totalQuestions'] as int? ?? 0,
        correctAnswers: json['correctAnswers'] as int? ?? 0,
        incorrectAnswers: json['incorrectAnswers'] as int? ?? 0,
        completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class ChecklistItem {
  final String id;
  final String categoryId;
  final String title;
  final String? note;
  final bool isCustom;

  const ChecklistItem({
    required this.id,
    required this.categoryId,
    required this.title,
    this.note,
    this.isCustom = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'categoryId': categoryId,
        'title': title,
        'note': note,
        'isCustom': isCustom,
      };

  factory ChecklistItem.fromJson(Map<String, dynamic> json) => ChecklistItem(
        id: json['id'] as String? ?? '',
        categoryId: json['categoryId'] as String? ?? 'gobag',
        title: json['title'] as String? ?? '',
        note: json['note'] as String?,
        isCustom: json['isCustom'] as bool? ?? false,
      );
}

class ChecklistCategory {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<ChecklistItem> defaultItems;

  const ChecklistCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.defaultItems,
  });
}

class EmergencyContact {
  final String name;
  final String number;
  final String role;
  final String availability;
  final String region;
  final String category;
  final bool isPrimary;
  final bool verified;
  final IconData icon;
  final Color color;

  const EmergencyContact({
    required this.name,
    required this.number,
    required this.role,
    required this.availability,
    required this.region,
    required this.category,
    this.isPrimary = false,
    this.verified = true,
    required this.icon,
    required this.color,
  });
}
