public class loopsClass {
    public static void forloops(){
        
        for(integer i=0; i <= 15; i++){
            
        Departments__c deprecs = new Departments__c();
           deprecs.name = 'siddu'+i;
           deprecs.Number_of_employees__c = 56+i;
            insert deprecs;
        }
        
      /* for(id idc = 1; idc <= 10; idc++){
         Departments__c deprec = new Departments__c();
             deprec.Id = 'b00dM00000oLzBwQAK';
             insert deprec; */
    }

}