enum Skill { FLUTTER, DART, OTHER }

class Address{
  String _street;
  String _city;
  int _zip_code;

  Address({required String street, required String city, required int zip_code}): this._street = street, this._city = city, this._zip_code = zip_code;
}

class Employee 
{
  final String _name;
  final double _baseSalary;
  final List<String> _skills;
  final Address _address;
  final int _years_of_experience;

  Employee(this._name, this._baseSalary, this._skills, this._address, this._years_of_experience);
  Employee.dev() : _name = 'sans', _baseSalary = 20000, _skills = ["Java", "Dart", "Python"], _address = Address(street: "St.21A", city: "Kandal", zip_code: 120202), _years_of_experience = 2;

  String get name => _name;
  double get base_salary => _baseSalary;
  List<String> get skills => _skills;
  Address get address => _address;
  int get years_of_experience => _years_of_experience;

  void salary()
  {
    double bonus = 0;
    for (String skill in skills)
    {
      if (skill.toLowerCase() == 'flutter')
      {
        bonus += 3000;
      }
      else if (skill.toLowerCase() == 'dart')
      {
        bonus += 1200;
      }
      else
      {
        bonus += 700;
      }

    }
    double salary = base_salary + bonus + (1000*years_of_experience);
    // print("$name final salary: $salary");
  }

  void printDetails() {
    print('Employee: $name, Base Salary: \$${base_salary}, Skills: $skills, Address: $address, Years of Experience: $years_of_experience');
  }
}

void main() {
  var emp1 = Employee('Sokea', 40000, ["Dart", 'Python'], Address(street: "St.01", city: "Phnom Penh", zip_code: 1212), 3);
  emp1.printDetails();
  // emp1.salary();

  var emp2 = Employee('Ronan', 45000, ["Flutter", 'Java'], Address(street: "St.42B", city: "Siem Reab", zip_code: 120202), 5);
  emp2.printDetails();
}