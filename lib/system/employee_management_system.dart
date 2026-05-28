import 'dart:io';
import '../models/models.dart';

class EmployeeManagementSystem {
  final List<Employee> _employees = [];

  // ── Helpers ───────────────────────────────────────────
  String _input(String prompt) {
    stdout.write(prompt);
    return stdin.readLineSync()?.trim() ?? '';
  }

  double _inputDouble(String prompt) {
    while (true) {
      String val = _input(prompt);
      double? d = double.tryParse(val);
      if (d != null && d >= 0) return d;
      print('  Invalid number. Please try again.');
    }
  }

  int _inputInt(String prompt, int min, int max) {
    while (true) {
      String val = _input(prompt);
      int? i = int.tryParse(val);
      if (i != null && i >= min && i <= max) return i;
      print('  Please enter a number between $min and $max.');
    }
  }

  bool _idExists(String id) => _employees.any((e) => e.id == id);

  // ── 1. Add Employee ───────────────────────────────────
  void addEmployee() {
    print('\n=== ADD EMPLOYEE ===');
    print('Type: 1. Administrative  2. Sales  3. Manager');
    int type = _inputInt('Choose type: ', 1, 3);

    String id;
    while (true) {
      id = _input('Employee ID: ');
      if (id.isEmpty) {
        print('  ID cannot be empty.');
      } else if (_idExists(id)) {
        print('  ID already exists.');
      } else {
        break;
      }
    }

    String name;
    while (true) {
      name = _input('Full Name: ');
      if (name.isNotEmpty) break;
      print('  Name cannot be empty.');
    }

    double base = _inputDouble('Base Salary (VND): ');

    switch (type) {
      case 1:
        _employees.add(AdministrativeEmployee(id, name, base));
        break;
      case 2:
        double rev = _inputDouble('Sales Revenue (VND): ');
        double rate = _inputDouble('Commission Rate (e.g. 0.05 for 5%): ');
        _employees.add(SalesEmployee(id, name, base, rev, rate));
        break;
      case 3:
        double allowance = _inputDouble('Responsibility Allowance (VND): ');
        _employees.add(Manager(id, name, base, allowance));
        break;
    }
    print('  Employee added successfully!');
  }

  // ── 2. Display All ────────────────────────────────────
  void displayAll() {
    print('\n=== EMPLOYEE LIST (${_employees.length} employees) ===');
    if (_employees.isEmpty) {
      print('  (No employees found.)');
      return;
    }
    for (var e in _employees) {
      e.displayInfo();
    }
    print('--------------------------------------------------');
  }

  // ── 3. Search by ID ───────────────────────────────────
  void searchById() {
    print('\n=== SEARCH BY ID ===');
    String id = _input('Enter Employee ID: ');
    try {
      Employee e = _employees.firstWhere((e) => e.id == id);
      print('  Employee found:');
      e.displayInfo();
    } catch (_) {
      print('  No employee found with ID: $id');
    }
  }

  // ── 4. Delete by ID ───────────────────────────────────
  void deleteById() {
    print('\n=== DELETE EMPLOYEE ===');
    String id = _input('Enter Employee ID to delete: ');
    int before = _employees.length;
    _employees.removeWhere((e) => e.id == id);
    if (_employees.length < before) {
      print('  Employee $id deleted successfully.');
    } else {
      print('  No employee found with ID: $id');
    }
  }

  // ── 5. Update Employee ────────────────────────────────
  void updateEmployee() {
    print('\n=== UPDATE EMPLOYEE ===');
    String id = _input('Enter Employee ID to update: ');
    int idx = _employees.indexWhere((e) => e.id == id);
    if (idx == -1) {
      print('  No employee found with ID: $id');
      return;
    }

    Employee old = _employees[idx];
    print('  Current info:');
    old.displayInfo();

    print('\n  Leave blank to keep current value.');
    String newName = _input('New Full Name [${old.fullName}]: ');
    if (newName.isEmpty) newName = old.fullName;

    String baseTmp = _input('New Base Salary [${old.baseSalary}]: ');
    double newBase = baseTmp.isEmpty
        ? old.baseSalary
        : (double.tryParse(baseTmp) ?? old.baseSalary);

    if (old is AdministrativeEmployee) {
      _employees[idx] = AdministrativeEmployee(id, newName, newBase);
    } else if (old is SalesEmployee) {
      String revTmp = _input('New Sales Revenue [${old.salesRevenue}]: ');
      double newRev = revTmp.isEmpty
          ? old.salesRevenue
          : (double.tryParse(revTmp) ?? old.salesRevenue);
      String rateTmp =
          _input('New Commission Rate [${old.commissionRate}]: ');
      double newRate = rateTmp.isEmpty
          ? old.commissionRate
          : (double.tryParse(rateTmp) ?? old.commissionRate);
      _employees[idx] = SalesEmployee(id, newName, newBase, newRev, newRate);
    } else if (old is Manager) {
      String alwTmp = _input(
          'New Responsibility Allowance [${old.responsibilityAllowance}]: ');
      double newAlw = alwTmp.isEmpty
          ? old.responsibilityAllowance
          : (double.tryParse(alwTmp) ?? old.responsibilityAllowance);
      _employees[idx] = Manager(id, newName, newBase, newAlw);
    }

    print('  Employee updated successfully!');
  }

  // ── 6. Search by Income Range ─────────────────────────
  void searchByIncomeRange() {
    print('\n=== SEARCH BY INCOME RANGE ===');
    double min = _inputDouble('Min Income (VND): ');
    double max = _inputDouble('Max Income (VND): ');
    List<Employee> results = _employees
        .where((e) => e.getIncome() >= min && e.getIncome() <= max)
        .toList();
    print('  Found ${results.length} employee(s):');
    for (var e in results) {
      e.displayInfo();
    }
    if (results.isEmpty) print('  (No results.)');
  }

  // ── 7. Sort by Full Name ──────────────────────────────
  void sortByName() {
    print('\n=== SORT BY FULL NAME (A → Z) ===');
    List<Employee> sorted = List.from(_employees)
      ..sort((a, b) =>
          a.fullName.toLowerCase().compareTo(b.fullName.toLowerCase()));
    for (var e in sorted) {
      e.displayInfo();
    }
    if (sorted.isEmpty) print('  (No employees.)');
  }

  // ── 8. Sort by Total Income ───────────────────────────
  void sortByIncome() {
    print('\n=== SORT BY TOTAL INCOME (High → Low) ===');
    List<Employee> sorted = List.from(_employees)
      ..sort((a, b) => b.getIncome().compareTo(a.getIncome()));
    for (var e in sorted) {
      e.displayInfo();
    }
    if (sorted.isEmpty) print('  (No employees.)');
  }

  // ── 9. Top 5 Highest Income ───────────────────────────
  void topFiveHighestIncome() {
    print('\n=== TOP 5 EMPLOYEES WITH HIGHEST INCOME ===');
    List<Employee> sorted = List.from(_employees)
      ..sort((a, b) => b.getIncome().compareTo(a.getIncome()));
    List<Employee> top = sorted.take(5).toList();
    if (top.isEmpty) {
      print('  (No employees.)');
      return;
    }
    for (int i = 0; i < top.length; i++) {
      print('\n  #${i + 1}');
      top[i].displayInfo();
    }
  }

  // ── 10. Auto Test Function ────────────────────────────
  void runAutoTest() {
    print('\n========================================');
    print('      STARTING AUTOMATED SYSTEM TEST     ');
    print('========================================');
    _employees.clear();

    print('\n[1] Testing: Precise Data from Assignment');
    
    // 1. Admin: 8.5tr -> Income 8.5tr -> Tax 0% -> Net 8.5tr
    var e1 = AdministrativeEmployee('E001', 'Nguyen Van An', 8500000);
    
    // 2. Sales: 7tr + (200tr * 0.05) = 17tr -> Tax 12% (2.04tr) -> Net 14.96tr
    var e2 = SalesEmployee('E002', 'Tran Thi Bich', 7000000, 200000000, 0.05);
    
    // 3. Manager: 10tr + 6tr = 16tr -> Tax 12% (1.92tr) -> Net 14.08tr
    var e3 = Manager('E003', 'Le Van Cuong', 10000000, 6000000);
    
    // 4. Sales: 6.5tr + (150tr * 0.04) = 12.5tr -> Tax 10% (1.25tr) -> Net 11.25tr
    var e4 = SalesEmployee('E004', 'Pham Thi Dung', 6500000, 150000000, 0.04);
    
    _employees.addAll([e1, e2, e3, e4]);
    displayAll();

    print('\n[2] Verification of Calculations:');
    for (var e in _employees) {
      double income = e.getIncome();
      double tax = e.getTax();
      double net = income - tax;
      print('  ID: ${e.id} | Income: ${e.fmt(income)} | Tax: ${e.fmt(tax)} | Net: ${e.fmt(net)}');
    }

    print('\n[3] Testing: Search by ID (E002)');
    var found = _employees.any((e) => e.id == 'E002');
    print(found ? '  => Success: Found E002' : '  => Failed');

    print('\n[4] Testing: Income Range (12M - 16.5M)');
    var range = _employees.where((e) => e.getIncome() >= 12000000 && e.getIncome() <= 16500000).toList();
    print('  => Found ${range.length} employees (Expected: 2 -> E003 & E004)');

    print('\n[5] Testing: Sort by Name');
    sortByName();

    print('\n[6] Testing: Delete by ID (E001)');
    _employees.removeWhere((e) => e.id == 'E001');
    print('  => Remaining: ${_employees.length} employees (Expected: 3)');

    print('\n========================================');
    print('          AUTO TEST COMPLETED          ');
    print('========================================\n');
    
    _input('Press Enter to return to menu...');
  }

  // ── Sample Data ───────────────────────────────────────
  void loadSampleData() {
    _employees.addAll([
      AdministrativeEmployee('E001', 'Nguyen Van An', 8500000),
      SalesEmployee('E002', 'Tran Thi Bich', 7000000, 200000000, 0.05),
      Manager('E003', 'Le Van Cuong', 10000000, 6000000),
      SalesEmployee('E004', 'Pham Thi Dung', 6500000, 150000000, 0.04),
      AdministrativeEmployee('E005', 'Hoang Van Em', 9500000),
      Manager('E006', 'Vu Thi Phuong', 12000000, 5000000),
    ]);
    print('  Sample data loaded (6 employees).');
  }

  // ── Main Menu ─────────────────────────────────────────
  void run() {
    loadSampleData();
    while (true) {
      print('\n========================================');
      print('   EMPLOYEE SALARY MANAGEMENT SYSTEM  ');
      print('========================================');
      print('  1. Add employee');
      print('  2. Display all employees');
      print('  3. Search by ID');
      print('  4. Delete employee by ID');
      print('  5. Update employee information');
      print('  6. Search by income range');
      print('  7. Sort by full name');
      print('  8. Sort by total income');
      print('  9. Top 5 highest income');
      print('  0. Exit');
      print('========================================');

      int choice = _inputInt('Choose option: ', 0, 9);
      switch (choice) {
        case 1: addEmployee(); break;
        case 2: displayAll(); break;
        case 3: searchById(); break;
        case 4: deleteById(); break;
        case 5: updateEmployee(); break;
        case 6: searchByIncomeRange(); break;
        case 7: sortByName(); break;
        case 8: sortByIncome(); break;
        case 9: topFiveHighestIncome(); break;
        case 0:
          print('\n  Goodbye!');
          return;
      }
    }
  }
}
