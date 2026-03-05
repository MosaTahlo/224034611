import 'package:flutter/foundation.dart'; // For ChangeNotifier
import '../models/student_model.dart';

class StudentViewModel extends ChangeNotifier {
  // PRIVATE Model instance - the SINGLE SOURCE OF TRUTH
  StudentModel _student = StudentModel(
    name: "Mpho",
    currentSubject: "TPG316C",
    subjects: ["TPG316C", "SOD316C", "CMN316C", "ITS316C"],
    currentIndex: 0,
    grade: 75, // NEW: initial grade
  );

  // PUBLIC GETTERS
  String get studentName => _student.name;
  String get currentSubject => _student.currentSubject;
  List<String> get subjects => _student.subjects;
  int get currentIndex => _student.currentIndex;
  int get grade => _student.grade; // NEW

  // CHANGE SUBJECT
  void changeSubject() {
    int newIndex = (_student.currentIndex + 1) % _student.subjects.length;
    String newSubject = _student.subjects[newIndex];

    _student = _student.copyWith(
      currentIndex: newIndex,
      currentSubject: newSubject,
    );

    notifyListeners(); // IMPORTANT
  }

  // INCREASE GRADE
  void increaseGrade() {
    if (_student.grade < 100) {
      _student = _student.copyWith(
        grade: _student.grade + 1,
      );
      notifyListeners();
    }
  }

  // DECREASE GRADE
  void decreaseGrade() {
    if (_student.grade > 0) {
      _student = _student.copyWith(
        grade: _student.grade - 1,
      );
      notifyListeners();
    }
  }
}