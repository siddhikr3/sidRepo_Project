public class mapClass {
    public static void mapMethod(){
       /* map<id,string> mapofidstvalues = new map<id,string>();
        mapofidstvalues.put('22hd1e0075479878932','siddu');
        mapofidstvalues.put('22hd1e0045464788956','deva');
        mapofidstvalues.put('22hd1e0074564738399','manoj');
        system.debug(mapofidstvalues);*/
        
        
        map<integer,string> mapofintstvls = new map<integer,string>();
        mapofintstvls.put(244,'siddu');
        mapofintstvls.put(455,'vijay');
        mapofintstvls.put(877,'yash');
        mapofintstvls.put(899,'srinu');
        system.debug(mapofintstvls);
        
        set<integer> allkeys = mapofintstvls.keyset(); // to get all keys
        system.debug(allkeys);
        
        set<string> mapofvals = new set<string>();     //to get all values
        list<string> stgvals = mapofintstvls.values();
        system.debug(stgvals);
        
         system.debug(mapofintstvls.get(244));
        
         system.debug(mapofintstvls.isempty());
        
    }

}