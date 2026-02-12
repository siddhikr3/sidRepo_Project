//Create a list of all primitive data types by implementing all list method
//
 public class  ListClass {
    public static void primidttps(){
        list<decimal> lstdecvar = new list<decimal>();
        lstdecvar.add(897.6);   //1
        lstdecvar.add(666.4);   //2
        lstdecvar.add(345.0);   //3
        system.debug('THE DEC VAL===='+lstdecvar);
        lstdecvar.set(3,777);
        system.debug( lstdecvar);
        
        
        
        boolean  bn = lstdecvar.contains(897.6);
        system.debug(' THE  bb ===='+bn);
        
        string dc =lstdecvar.tostring();
        system.debug(' THE  st ===='+ dc);
        
        
        
       list<id> lstrollnos = new list<id>();
        lstrollnos.add('22hd1eoo4312345678');
        lstrollnos.add('22hd1eoo4312345678');
        lstrollnos.add('22hd1eoo4312345678');
        system.debug('lst of rollnos=='+lstrollnos); 
        
        list<date> lstdts = new list<date>();
            lstdts.add(date.Today());
            lstdts.add(date.Today() +1);
            system.debug(lstdts); 
        
        list<long> lstlgvr = new list<long>();
        lstlgvr.add(223344);
        lstlgvr.add(223556);
        system.debug(lstlgvr);
         lstlgvr.clear();
    }
}