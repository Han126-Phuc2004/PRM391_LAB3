# Employee Salary Management System (OOP Lab Assignment)

A command-line tool built with **Dart** to manage employee information, salaries, and taxes using Object-Oriented Programming (OOP) principles.

## 📌 Project Overview
This project simulates an employee management system for a company with three types of employees. It calculates income based on specific rules for each type and applies personal income tax based on Vietnamese regulations.

### 🏢 Employee Types
1.  **Administrative Employee**: Income = Base Salary.
2.  **Sales Employee**: Income = Base Salary + (Sales Revenue × Commission Rate).
3.  **Manager**: Income = Base Salary + Responsibility Allowance.

### 💸 Tax Calculation Rules
| Total Income | Tax Rate |
| :--- | :--- |
| Below 9,000,000 VND | 0% |
| 9,000,000 - 15,000,000 VND | 10% |
| Above 15,000,000 VND | 12% |

## 🚀 Key Features
1.  **Add Employees**: Support for all three employee types with input validation.
2.  **Display List**: Show all employees with formatted currency (VND) and detailed breakdown (Income, Tax, Net).
3.  **Search by ID**: Quickly find an employee using their unique ID.
4.  **Delete/Update**: Modify or remove employee records.
5.  **Income Range Search**: Filter employees based on their total income.
6.  **Sorting**: Sort employees alphabetically by name or by income level.
7.  **Top 5 Analytics**: Identify the top 5 highest earners in the company.
8.  **Automated Testing**: Built-in test suite in `main.dart` to verify logic with predefined data.

## 🛠 Tech Stack
- **Language**: Dart (3.10+)
- **Architecture**: Object-Oriented Programming (Inheritance, Polymorphism, Abstraction, Encapsulation).

## 📂 Project Structure
```text
lib/
├── models/
│   ├── employee.dart                # Base Abstract Class
│   ├── administrative_employee.dart # Subclass
│   ├── sales_employee.dart         # Subclass
│   ├── manager.dart                # Subclass
│   └── models.dart                 # Export aggregator
├── system/
│   └── employee_management_system.dart # System logic & Menu
└── main.dart                        # Entry point
```

## 🚦 How to Run
1. Ensure you have [Dart SDK](https://dart.dev/get-dart) installed.
2. Clone the repository:
   ```bash
   git clone <your-repo-url>
   ```
3. Run the application:
   ```bash
   dart lib/main.dart
   ```

---
*Created as part of an OOP Lab Assignment.*
