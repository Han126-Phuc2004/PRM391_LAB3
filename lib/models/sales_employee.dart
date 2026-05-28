import 'employee.dart';

class SalesEmployee extends Employee {
  double salesRevenue;
  double commissionRate;

  SalesEmployee(
    String id,
    String fullName,
    double baseSalary,
    this.salesRevenue,
    this.commissionRate,
  ) : super(id, fullName, baseSalary);

  @override
  double getIncome() => baseSalary + (salesRevenue * commissionRate);

  @override
  void displayInfo() {
    super.displayInfo();
    print('Sales Revenue   : ${fmt(salesRevenue)}');
    print('Commission Rate : ${(commissionRate * 100).toStringAsFixed(1)}%');
  }
}
