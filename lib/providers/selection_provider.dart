import 'package:services_app/utils/resources.dart';

class SelectionProvider with ChangeNotifier {
  final List<int> _selectedItems = [];

  List<int> get selectedItems => _selectedItems;

  void toggleSelection(int id) {
    if (_selectedItems.contains(id)) {
      _selectedItems.remove(id);
    } else {
      _selectedItems.add(id);
    }
    notifyListeners();
  }

  void clearData() {
    _selectedItems.clear();
  }
}
