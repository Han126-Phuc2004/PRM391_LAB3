import 'employee.dart';

class AdministrativeEmployee extends Employee {
  AdministrativeEmployee(String id, String fullName, double baseSalary)
      : super(id, fullName, baseSalary);

  @override
  double getIncome() => baseSalary;

  @override
  void displayInfo() {
    super.displayInfo();
    print('(No additional fields)');
  }
}
