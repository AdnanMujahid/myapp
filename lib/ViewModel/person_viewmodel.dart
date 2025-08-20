import 'package:flutter/foundation.dart';
import '../Model/person_model.dart';

/// ViewModel Layer
/// Stores a list of people and provides methods to update it
class PersonViewModel extends ChangeNotifier {
  final List<PersonModel> _people = [];

  /// Expose the list to the View (read-only)
  List<PersonModel> get people => _people;

  /// Add a new person if not already exists
  String addPerson(String name, int age) {
    // Check if name already exists
    bool exists = _people.any((person) => person.name == name);

    if (exists) {
      return "User already exists";
    } else {
      _people.add(PersonModel(name: name, age: age));
      notifyListeners(); // Tell the UI to rebuild
      return "User saved successfully";
    }
  }
}
