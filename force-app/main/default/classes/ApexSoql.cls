public class ApexSoql {
    public static void methodToQuery(){
        List<Account> acc =[select id,Name,Rating from Account limit 1];
        system.debug(acc);
    }
}