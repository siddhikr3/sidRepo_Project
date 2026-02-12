public virtual class NewClass {
    public static date getCurrentDate() {  // Static method with return type Date
          date myDateFromString = date.today();
           //system.debug('this is a method name'+ getCurrentDate);
           system.debug('this is a variable name' + myDateFromString);
          return myDateFromString;
         
    }
    public static datetime myCurrentTime(){
        //datetime dt = datetime.valueof(2024,04,23,24,43,00);
    Datetime myDateTime = Datetime.newInstance(2025,03,15);
    //  Datetime myDateTime = DateTime.addDays(2);
        system.debug('this is a time' + myDateTime);
        return myDateTime;
    }
    public boolean checkStatus(){
        boolean b = false;
        //system.debug('if my status is incomplete'+b);
        return b;
    }
    public decimal myValue(){
        decimal a = 55.56;
        decimal b = 48.76;
        decimal c = a-b;
        system.debug('my decimal value'+c);
        return c;
    }
    public static void myName(){
        string s = 'siddu ';
        string n = 'salesforce';
        system.debug('details of student his course');
    }
    public void myInstitute(){
        string s = 'SAQ TECHNOLOGIES';
       //ystem.debug('')
    }
        
    }