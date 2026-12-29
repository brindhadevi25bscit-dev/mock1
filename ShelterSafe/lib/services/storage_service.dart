import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/disasters_data.dart';
import '../data/learning_data.dart';
import '../data/reference_data.dart';
import '../models/app_models.dart';

/// Offline-first local state and persistence manager using SharedPreferences.
/// Manages auth accounts (with salted SHA-256 password hashes), active session,
/// theme mode, selected region, reading progress, bookmarks, quiz history,
/// and interactive emergency checklists.
class AppState extends ChangeNotifier {
  static const String _kUsers = 'ss_users_v1';
  static const String _kSessionEmail = 'ss_session_email_v1';
  static const String _kIsGuest = 'ss_is_guest_v1';
  static const String _kDarkMode = 'ss_dark_mode_v1';
  static const String _kRegion = 'ss_region_v1';
  static const String _kCompletedGuides = 'ss_completed_guides_v1';
  static const String _kCompletedTopics = 'ss_completed_topics_v1';
  static const String _kBookmarkedTopics = 'ss_bookmarked_topics_v1';
  static const String _kQuizAttempts = 'ss_quiz_attempts_v1';
  static const String _kCheckedItems = 'ss_checked_items_v1';
  static const String _kCustomChecklistItems = 'ss_custom_checklist_v1';
  static const String _kLastQuizReview = 'ss_seen_welcome_v1';

  SharedPreferences? _prefs;
  bool _initialized = false;

  List<UserAccount> _users = [];
  UserAccount? _currentUser;
  bool _isGuest = false;
  bool _seenWelcome = false;
  bool _isDarkMode = false;
  String _selectedRegion = 'All India (National)';

  Set<String> _completedGuides = {};
  Set<String> _completedTopics = {};
  Set<String> _bookmarkedTopics = {};
  List<QuizAttempt> _quizAttempts = [];
  Set<String> _checkedItems = {};
  List<ChecklistItem> _customChecklistItems = [];

  bool get isInitialized => _initialized;
  UserAccount? get currentUser => _currentUser;
  bool get isGuest => _isGuest;
  bool get isSignedIn => _currentUser != null || _isGuest;
  bool get seenWelcome => _seenWelcome;
  bool get isDarkMode => _isDarkMode;
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  String get selectedRegion => _selectedRegion;

  Set<String> get completedGuides => Set.unmodifiable(_completedGuides);
  Set<String> get completedTopics => Set.unmodifiable(_completedTopics);
  Set<String> get bookmarkedTopics => Set.unmodifiable(_bookmarkedTopics);
  List<QuizAttempt> get quizAttempts => List.unmodifiable(_quizAttempts);
  Set<String> get checkedItems => Set.unmodifiable(_checkedItems);
  List<ChecklistItem> get customChecklistItems =>
      List.unmodifiable(_customChecklistItems);

  String get displayName {
    if (_currentUser != null) {
      return _currentUser!.fullName.trim().split(' ').first;
    }
    return 'Guest';
  }

  /// Overall Preparedness Score (0–100) combining guides, lessons, quizzes & checklists
  int get preparednessScore {
    final guideRatio = DisastersData.guides.isEmpty
        ? 0.0
        : _completedGuides.length / DisastersData.guides.length;
    final topicRatio = LearningData.topics.isEmpty
        ? 0.0
        : _completedTopics.length / LearningData.topics.length;

    final totalChecklistCount = allChecklistItemsCount();
    final checklistRatio = totalChecklistCount == 0
        ? 0.0
        : _checkedItems.length / totalChecklistCount;

    double bestQuizRatio = 0.0;
    if (_quizAttempts.isNotEmpty) {
      final best = _quizAttempts
          .map((a) => a.percentage)
          .reduce((a, b) => a > b ? a : b);
      bestQuizRatio = (best / 100.0).clamp(0.0, 1.0);
    }

    final score = (guideRatio * 25) +
        (topicRatio * 25) +
        (checklistRatio * 25) +
        (bestQuizRatio * 25);
    return score.round().clamp(0, 100);
  }

  int allChecklistItemsCount() {
    var count = _customChecklistItems.length;
    for (final cat in ReferenceData.checklists) {
      count += cat.defaultItems.length;
    }
    return count;
  }

  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      _isDarkMode = _prefs?.getBool(_kDarkMode) ?? false;
      _seenWelcome = _prefs?.getBool(_kLastQuizReview) ?? false;
      _selectedRegion =
          _prefs?.getString(_kRegion) ?? 'All India (National)';
      _isGuest = _prefs?.getBool(_kIsGuest) ?? false;

      // Load users
      final rawUsers = _prefs?.getString(_kUsers);
      if (rawUsers != null && rawUsers.isNotEmpty) {
        final decoded = jsonDecode(rawUsers) as List<dynamic>;
        _users = decoded
            .map((e) => UserAccount.fromJson(e as Map<String, dynamic>))
            .toList();
      }

      // Restore session
      final sessionEmail = _prefs?.getString(_kSessionEmail);
      if (sessionEmail != null && sessionEmail.isNotEmpty) {
        for (final u in _users) {
          if (u.email.toLowerCase() == sessionEmail.toLowerCase()) {
            _currentUser = u;
            _selectedRegion = u.region;
            _isGuest = false;
            break;
          }
        }
      }

      _completedGuides =
          (_prefs?.getStringList(_kCompletedGuides) ?? []).toSet();
      _completedTopics =
          (_prefs?.getStringList(_kCompletedTopics) ?? []).toSet();
      _bookmarkedTopics =
          (_prefs?.getStringList(_kBookmarkedTopics) ?? []).toSet();
      _checkedItems = (_prefs?.getStringList(_kCheckedItems) ?? []).toSet();

      // Load quiz attempts
      final rawAttempts = _prefs?.getString(_kQuizAttempts);
      if (rawAttempts != null && rawAttempts.isNotEmpty) {
        final decoded = jsonDecode(rawAttempts) as List<dynamic>;
        _quizAttempts = decoded
            .map((e) => QuizAttempt.fromJson(e as Map<String, dynamic>))
            .toList();
      }

      // Load custom checklist items
      final rawCustom = _prefs?.getString(_kCustomChecklistItems);
      if (rawCustom != null && rawCustom.isNotEmpty) {
        final decoded = jsonDecode(rawCustom) as List<dynamic>;
        _customChecklistItems = decoded
            .map((e) => ChecklistItem.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (_) {
      // Safe fallback to default in-memory state if local storage throws.
    } finally {
      _initialized = true;
      notifyListeners();
    }
  }

  // ---------- PASSWORD HASHING (Salted SHA-256) ----------
  String _generateSalt() {
    final rng = Random.secure();
    final bytes = List<int>.generate(16, (_) => rng.nextInt(256));
    return base64Url.encode(bytes);
  }

  String _hashPassword(String password, String salt) {
    final bytes = utf8.encode('$salt::$password');
    return sha256.convert(bytes).toString();
  }

  // ---------- AUTH ----------
  Future<String?> registerUser({
    required String fullName,
    required String email,
    required String phone,
    required String region,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final cleanName = fullName.trim();
    final cleanPhone = phone.trim();

    if (cleanName.length < 2) {
      return 'Please enter your full name (at least 2 characters).';
    }
    if (_users.any((u) => u.email.toLowerCase() == cleanEmail)) {
      return 'An account with this email already exists. Please sign in.';
    }

    final salt = _generateSalt();
    final hash = _hashPassword(password, salt);
    final newUser = UserAccount(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      fullName: cleanName,
      email: cleanEmail,
      phone: cleanPhone,
      region: region,
      passwordSalt: salt,
      passwordHash: hash,
      createdAt: DateTime.now(),
    );

    _users.add(newUser);
    _currentUser = newUser;
    _isGuest = false;
    _seenWelcome = true;
    _selectedRegion = region;

    await _persistUsers();
    await _prefs?.setString(_kSessionEmail, newUser.email);
    await _prefs?.setBool(_kIsGuest, false);
    await _prefs?.setBool(_kLastQuizReview, true);
    await _prefs?.setString(_kRegion, region);
    notifyListeners();
    return null;
  }

  Future<String?> loginUser({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    UserAccount? found;
    for (final u in _users) {
      if (u.email.toLowerCase() == cleanEmail) {
        found = u;
        break;
      }
    }
    if (found == null) {
      return 'No account found for this email. Please register first.';
    }

    final expectedHash = _hashPassword(password, found.passwordSalt);
    if (expectedHash != found.passwordHash) {
      return 'Incorrect password. Please try again.';
    }

    _currentUser = found;
    _isGuest = false;
    _seenWelcome = true;
    _selectedRegion = found.region;

    await _prefs?.setString(_kSessionEmail, found.email);
    await _prefs?.setBool(_kIsGuest, false);
    await _prefs?.setBool(_kLastQuizReview, true);
    await _prefs?.setString(_kRegion, found.region);
    notifyListeners();
    return null;
  }

  Future<void> continueAsGuest() async {
    _currentUser = null;
    _isGuest = true;
    _seenWelcome = true;
    await _prefs?.remove(_kSessionEmail);
    await _prefs?.setBool(_kIsGuest, true);
    await _prefs?.setBool(_kLastQuizReview, true);
    notifyListeners();
  }

  Future<void> updateProfile({
    required String fullName,
    required String phone,
    required String region,
  }) async {
    if (_currentUser == null) {
      await setRegion(region);
      return;
    }
    final updated = _currentUser!.copyWith(
      fullName: fullName.trim(),
      phone: phone.trim(),
      region: region,
    );
    _users = _users.map((u) => u.id == updated.id ? updated : u).toList();
    _currentUser = updated;
    _selectedRegion = region;
    await _persistUsers();
    await _prefs?.setString(_kRegion, region);
    notifyListeners();
  }

  Future<void> logout() async {
    _currentUser = null;
    _isGuest = false;
    await _prefs?.remove(_kSessionEmail);
    await _prefs?.setBool(_kIsGuest, false);
    notifyListeners();
  }

  Future<void> _persistUsers() async {
    final encoded = jsonEncode(_users.map((u) => u.toJson()).toList());
    await _prefs?.setString(_kUsers, encoded);
  }

  // ---------- PREFERENCES ----------
  Future<void> toggleThemeMode() async {
    _isDarkMode = !_isDarkMode;
    await _prefs?.setBool(_kDarkMode, _isDarkMode);
    notifyListeners();
  }

  Future<void> setRegion(String region) async {
    _selectedRegion = region;
    await _prefs?.setString(_kRegion, region);
    notifyListeners();
  }

  // ---------- GUIDES PROGRESS ----------
  bool isGuideCompleted(String guideId) => _completedGuides.contains(guideId);

  Future<void> toggleGuideCompleted(String guideId) async {
    if (_completedGuides.contains(guideId)) {
      _completedGuides.remove(guideId);
    } else {
      _completedGuides.add(guideId);
    }
    await _prefs?.setStringList(
        _kCompletedGuides, _completedGuides.toList());
    notifyListeners();
  }

  // ---------- LEARNING PROGRESS ----------
  bool isTopicCompleted(String topicId) => _completedTopics.contains(topicId);
  bool isTopicBookmarked(String topicId) => _bookmarkedTopics.contains(topicId);

  Future<void> toggleTopicCompleted(String topicId) async {
    if (_completedTopics.contains(topicId)) {
      _completedTopics.remove(topicId);
    } else {
      _completedTopics.add(topicId);
    }
    await _prefs?.setStringList(
        _kCompletedTopics, _completedTopics.toList());
    notifyListeners();
  }

  Future<void> toggleTopicBookmark(String topicId) async {
    if (_bookmarkedTopics.contains(topicId)) {
      _bookmarkedTopics.remove(topicId);
    } else {
      _bookmarkedTopics.add(topicId);
    }
    await _prefs?.setStringList(
        _kBookmarkedTopics, _bookmarkedTopics.toList());
    notifyListeners();
  }

  // ---------- QUIZZES ----------
  Future<void> recordQuizAttempt(QuizAttempt attempt) async {
    _quizAttempts.insert(0, attempt);
    if (_quizAttempts.length > 50) {
      _quizAttempts = _quizAttempts.sublist(0, 50);
    }
    final encoded = jsonEncode(_quizAttempts.map((a) => a.toJson()).toList());
    await _prefs?.setString(_kQuizAttempts, encoded);
    notifyListeners();
  }

  double? getBestScorePercent(String category) {
    final matching =
        _quizAttempts.where((a) => a.category == category).toList();
    if (matching.isEmpty) return null;
    return matching
        .map((a) => a.percentage)
        .reduce((a, b) => a > b ? a : b);
  }

  int get totalCorrectAnswers =>
      _quizAttempts.fold(0, (sum, a) => sum + a.correctAnswers);

  int get totalIncorrectAnswers =>
      _quizAttempts.fold(0, (sum, a) => sum + a.incorrectAnswers);

  // ---------- CHECKLISTS ----------
  bool isItemChecked(String itemId) => _checkedItems.contains(itemId);

  List<ChecklistItem> getItemsForCategory(ChecklistCategory category) {
    final custom = _customChecklistItems
        .where((item) => item.categoryId == category.id)
        .toList();
    return [...category.defaultItems, ...custom];
  }

  int getCheckedCountForCategory(ChecklistCategory category) {
    final items = getItemsForCategory(category);
    return items.where((item) => _checkedItems.contains(item.id)).length;
  }

  Future<void> toggleChecklistItem(String itemId) async {
    if (_checkedItems.contains(itemId)) {
      _checkedItems.remove(itemId);
    } else {
      _checkedItems.add(itemId);
    }
    await _prefs?.setStringList(_kCheckedItems, _checkedItems.toList());
    notifyListeners();
  }

  Future<void> addCustomChecklistItem({
    required String categoryId,
    required String title,
    String? note,
  }) async {
    final item = ChecklistItem(
      id: 'cust_${DateTime.now().millisecondsSinceEpoch}',
      categoryId: categoryId,
      title: title.trim(),
      note: (note != null && note.trim().isNotEmpty) ? note.trim() : null,
      isCustom: true,
    );
    _customChecklistItems.add(item);
    await _persistCustomItems();
    notifyListeners();
  }

  Future<void> removeCustomChecklistItem(String itemId) async {
    _customChecklistItems.removeWhere((item) => item.id == itemId);
    _checkedItems.remove(itemId);
    await _persistCustomItems();
    await _prefs?.setStringList(_kCheckedItems, _checkedItems.toList());
    notifyListeners();
  }

  Future<void> resetCategoryChecklist(ChecklistCategory category) async {
    final ids = getItemsForCategory(category).map((e) => e.id).toSet();
    _checkedItems.removeWhere(ids.contains);
    await _prefs?.setStringList(_kCheckedItems, _checkedItems.toList());
    notifyListeners();
  }

  Future<void> _persistCustomItems() async {
    final encoded =
        jsonEncode(_customChecklistItems.map((e) => e.toJson()).toList());
    await _prefs?.setString(_kCustomChecklistItems, encoded);
  }
}

/// InheritedNotifier wrapper so any widget can cleanly read/listen to AppState
/// with zero third-party state boilerplate.
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
