  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return "Field is required";
    } else if(value.length <3) {
      return 'Should Be More Than 3';
    }else {
      return null ; 
    }
  }