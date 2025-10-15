enum Skill { FLUTTER, DART, OTHER }

class Address {
  final String street;
  final String city;
  final String zipCode;

  Address(this.street, this.city, this.zipCode);
  
  @override
  String toString() => '$street, $city, $zipCode';
}

class Employee {
  final List<Skill> _skills;
  final Address _address;
  final int _yearsOfExperience;
  final String _name;
  final double _baseSalary;

  Employee(this._name, this._baseSalary, this._skills, this._address, this._yearsOfExperience);

  Employee.mobileDeveloper(String name, double baseSalary, Address address, int yearsOfExperience): 
    _name = name,
    _baseSalary = baseSalary,
    _skills = const[Skill.FLUTTER, Skill.DART],  
    _address = address,
    _yearsOfExperience = yearsOfExperience;

  void printDetails() {
    print('Employee: $_name, Base Salary: \$${_baseSalary}');
    print('Address: ${_address.street}, ${_address.city}, ${_address.zipCode}');
    print('Experience: $_yearsOfExperience years, Skills: $_skills');
  }

  double computeSalary() {
    double totalSalary = _baseSalary;
    totalSalary += _yearsOfExperience * 2000;
    for (var skill in _skills) {
      if (skill == Skill.FLUTTER) {
        totalSalary += 5000;
      } else if (skill == Skill.DART) {
        totalSalary += 3000;
      } else {
        totalSalary += 1000;
      }
    }
    return totalSalary;
  }

  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skill> get skills => _skills;
  Address get address => _address;
  int get yearsOfExperience => _yearsOfExperience;
  
}

void main() {
  var emp1 = Employee('Sokea', 40000, [Skill.FLUTTER, Skill.DART], Address('123 Main St', 'Cityville', '12345'), 5);
  emp1.printDetails();
  print('Computed Salary: \$${emp1.computeSalary()}');  
  
  var emp2 = Employee('Ronan', 45000, [Skill.DART], Address('456 Elm St', 'Townsville', '67890'), 3);
  emp2.printDetails();
  print('Computed Salary: \$${emp2.computeSalary()}'); 
  
}