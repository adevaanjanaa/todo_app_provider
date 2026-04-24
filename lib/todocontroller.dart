

import 'package:flutter/material.dart';

class Todocontroller extends ChangeNotifier {
  List<String> _myTask = [];
  List<String> get myTask => _myTask;
  void addTask(String task) {
    _myTask.add(task);
    notifyListeners();
  }

  void deleteTask(int index) {
    _myTask.removeAt(index);

    notifyListeners();
  }
}
