import 'employee.dart';

class Manager extends Employee {
  double responsibilityAllowance;

  Manager(
    String id,
    String fullName,
    double baseSalary,
    this.responsibilityAllowance,
  ) : super(id, fullName, baseSalary);

  @override
  double getIncome() => baseSalary + responsibilityAllowance;

  @override
  void displayInfo() {
    super.displayInfo();
    print('Responsibility Allowance : ${fmt(responsibilityAllowance)}');
  }
}
