  /*  --   University Personnel System   --  */ 
//Part 1 - Encapsulation
class Person{
  String _first_name;
  String _last_name;
  int _birth_year;

  // Constructor
  Person({
    required String first_name,
    required String last_name,
    required int birth_year
  }) : _first_name = first_name,
       _last_name = last_name, 
       _birth_year = birth_year
      //  year validation on creation
       {
          final current_year = DateTime.now().year;
          if (birth_year>current_year){
            throw ArgumentError('Birth year cannot be in the future');
          }
          else if(birth_year<1900){
            throw ArgumentError('Birth year cannot be earlier than 1900');
          }
       }

  // Public getters - accessors
  String get first_name => _first_name;
  String get last_name => _last_name;
  int get birth_year => _birth_year;


  //Setter for birth year - mutator
  set birth_year(int year){
    final current_year = DateTime.now().year; //Exact current year
    //Year validation
    if(year>current_year){
      throw ArgumentError('Birth Year cannot be in the future');
    }
    else if(year<1900){
      throw ArgumentError("Birth year cannot be earlier than 1990");
    }

    _birth_year = year;

  }

  // Read only property for age-getter
  int get age {
    final current_year = DateTime.now().year;
    return current_year - birth_year;
  }

}

//Part 3
// Abstraction - payable interface
abstract  class Payable{ //base class
  static const TAX_RATE = 0.15; // constant class variable
  
  // Abstract method - has no body(abstract)
  double calculate_monthly_pay();

}

//Part 2
//Inheritance and abstraction - staff sub class
class Staff extends Person implements Payable{ // Staff implements from Payable
  String _employee_id;

  // constructor - using named parameters
  Staff({required String first_name, 
         required String last_name, 
         required int birth_year,
         required String employee_id,
       }) : _employee_id = employee_id,
          super( // calling the (superclass) Person's consructor
            first_name : first_name,
            last_name : last_name,
            birth_year : birth_year
        );

  // getter for the id - accessor
  String get employee_id => _employee_id;

  // implementation of the method from the abstract class(Payable)
  @override//to override the abstract method
  double calculate_monthly_pay(){
    const double base_salary = 4000;
    double tax = base_salary * Payable.TAX_RATE;
    return base_salary - tax;

  }
}

// Part 4
// Polymorphism - professor sub class
class Professor extends Staff{ //since staff already implements payable
  // constructor for professor
  Professor({
    required String first_name,
    required String last_name,
    required int birth_year,
    required String employee_id
  }) : super(
    first_name : first_name,
    last_name : last_name,
    birth_year : birth_year,
    employee_id : employee_id
  );
  // Professers have a higher salary and tax rate(20%)
  @override
  double calculate_monthly_pay(){
    double new_tax = Payable.TAX_RATE + 0.05;
    double tax = 6000 * new_tax;
    return 6000 - tax;
  }
}

void main(){
  // To catch the invalid year error
  try{
    // Staff objects
  Staff staff1 = Staff(first_name: 'Sung', last_name: 'Jinwoo', birth_year: 2000, employee_id: 'emp100');
  Staff staff2 = Staff(first_name: 'Winnie', last_name: 'Mugoiri', birth_year: 2002, employee_id: 'emp200');
  // Professer objects
  Professor professer1 = Professor(first_name: 'John', last_name: 'Snow', birth_year: 1970, employee_id: 'prof100');
  Professor professer2 = Professor(first_name: 'Arya', last_name: 'Stark', birth_year: 1985, employee_id: 'prof200');

  List <Staff> payroll = [staff1, staff2, professer1, professer2];

  for (var employee in payroll){ // to determine which method to use when calculating the pay
    print('Calculating payroll...');
    print('${employee.first_name} ${employee.last_name}');
    print('${employee.age} yrs');
    print('Net salary: ${employee.calculate_monthly_pay()}/=');

  }

  
} on ArgumentError catch(e) {
  print('Error : ${e.message}');
}
}