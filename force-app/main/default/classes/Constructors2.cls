// create parameterized constructors with 2 parameters with different data types

// create parameterized constructors with private keyword   

public class Constructors2 {

    public Constructors2(id identity, string name){

        system.debug('my data is'+ identity+'----'+ name);
    }
    public  Constructors2(Double db, date nowdate ){
        
        system.debug('my time is'+ db +'----'+nowdate );
    }
}     
     /* private Constructors2(id identity, string name){
        
     }*/