abstract class Employee {
  String id;
  String fullName;
  double baseSalary;

  Employee(this.id, this.fullName, this.baseSalary);

  double getIncome();

  double getTax() {
    double income = getIncome();
    if (income < 9000000) return 0;
    if (income <= 15000000) return income * 0.10;
    return income * 0.12;
  }

  void displayInfo() {
    print('ID           : $id');
    print('Full Name    : $fullName');
    print('Base Salary  : ${fmt(baseSalary)}');
    print('Total Income : ${fmt(getIncome())}');
    print('Tax          : ${fmt(getTax())}');
    print('Net Income   : ${fmt(getIncome() - getTax())}');
    print('Type         : ${runtimeType.toString()}');
  }

  String fmt(double v) =>
      v
          .toStringAsFixed(0)
          .replaceAllMapped(
            RegExp(r'(\d)(?=(\d{3})+$)'),
            (m) => '${m[1]},',
          ) +
      ' VND';
}
