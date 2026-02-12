//create a parameterized and non parameterized constructors and execute it
public virtual class Constructors{
    public integer age;
    public string name;
    public decimal salary;
    
    public Constructors(integer age, string Name, decimal salary){          // parameterized Constructor
        this.age = age;
        this.name = name;
        system.debug(' My Details---'+ age+'----'+ name+'----'+ salary);

    }
    public Constructors(){         //Non - parameterized Constructor                                     
        system.debug('hii folks');
    }
    
    public void mainmethod(){
        
        system.debug(name);
    }
    public Constructors(id identity, string name){

        system.debug('my data is'+ identity+'----'+ name);
    }
    public  Constructors(Double db, date nowdate ){
        
        system.debug('my time is'+ db +'----'+nowdate );
    }
    public  Constructors(string name,integer age) {
    
        system.debug('my details'+name+age);
    }
    
    public Constructors(integer age,string name){
        system.debug('my details'+age+name);
    }
    
}