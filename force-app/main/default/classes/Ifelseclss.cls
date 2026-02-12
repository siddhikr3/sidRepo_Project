public class Ifelseclss {
        public static void checkMeth(){
        list<integer> lstofintvls = new list<integer>();
        lstofintvls.add(5);
        lstofintvls.add(7);
        lstofintvls.add(10);
        system.debug(lstofintvls);
        
        if(lstofintvls.contains(11)){
            system.debug('true');
        } 
        else if(lstofintvls.contains(2)){
          system.debug('false');  
        }
            else(lstofintvls.contains(10));{
            system.debug('true');
        }
        }
    
      /*  public static void intcheck(){
        list<integer> listintvalues = new list<integer>();
        listintvalues.add(56);
        listintvalues.add(79);
        listintvalues.add(99);
        listintvalues.add(100);
        listintvalues.add(200);
 
        if(listintvalues.isempty())
        {
            system.debug('true');
        }else{
            system.debug('false');
        }*/
        
    }