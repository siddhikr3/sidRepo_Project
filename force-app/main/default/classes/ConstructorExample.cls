public class ConstructorExample {
   public string Name;
   public integer age;
   public string address;
   public boolean married;
    
   public ConstructorExample(string nm, integer intg, string adr, boolean marr){
        this.Name = nm;
        this.age = intg;
        this.address = adr;
        this.married = marr;
        system.debug('---'+nm+'---'+intg+'---'+adr+'---'+marr); 
        }
    
    public void Method1(){
    system.debug(address);
    }

    public static void Listvalues(){
        list<date> lstofdts = new list<date>();
        system.debug(lstofdts);
        lstofdts.add(date.newinstance(2025,01,23));
        lstofdts.add(date.newinstance(2025,02,15));
        lstofdts.add(date.newinstance(2025,03,22));
        lstofdts.add(date.newinstance(2025,07,30));
        system.debug('line no 24==>'+lstofdts);
         boolean bln = lstofdts.isempty();
        system.debug('line no 26==>'+bln);
        
        list<boolean> lstofbln = new list<boolean>();
           lstofbln.add(true);
           lstofbln.add(false);
           lstofbln.add(true);
           lstofbln.add(false);
        system.debug(lstofbln);
    }
        public static void setofstgvls(){
        set<string> setofstvalues = new set<string>();
        setofstvalues.add('siddu');
        setofstvalues.add('yash');
        setofstvalues.add('vj');
        setofstvalues.add('srinu');
         system.debug(setofstvalues);
        }
        public  void setofvls(){
            set<integer> setofintvls = new set<integer>();
            setofintvls.add(33);
            setofintvls.add(44);
            setofintvls.add(76);
            setofintvls.add(65);
            system.debug(setofintvls);
    }
        public static void Mapofvls(){
        Map<string,boolean> mapofstgblnvls = new map<string,boolean>();
             mapofstgblnvls.put('siddu',true);
             mapofstgblnvls.put('srinu',false);
             mapofstgblnvls.put('vijay',true);
             mapofstgblnvls.put('yash',false);
             system.debug(mapofstgblnvls);
            
          boolean  boole = mapofstgblnvls.containskey('siddu');
             system.debug(boole);
    }
        public static void listex(){
        list<string> lstofstringvls = new list<string>();
        lstofstringvls.add('siddu');
        lstofstringvls.add('mahesh');
        lstofstringvls.add('vj');
        lstofstringvls.add('srinu');
        lstofstringvls.add('yash');
        system.debug(lstofstringvls);

        list<string> lstofstringvls2 = new list<string>();
        lstofstringvls2.addAll(lstofstringvls);
            system.debug(lstofstringvls2);
    }
    }