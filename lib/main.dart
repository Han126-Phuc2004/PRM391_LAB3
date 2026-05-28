import 'system/employee_management_system.dart';

void main() {
  final system = EmployeeManagementSystem();

  // ======================================================
  // BẬT DÒNG DƯỚI ĐÂY ĐỂ CHẠY TEST TỰ ĐỘNG (KIỂM TRA LOGIC)
   //system.runAutoTest();
  // ======================================================

  // Chạy chương trình chính với menu từ 1-9 theo yêu cầu
  system.run();
}
