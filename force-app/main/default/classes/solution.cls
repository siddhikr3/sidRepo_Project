public  class solution{
  /*  public static void methodDefineTwoVar(){
        integer i = 30000;
        string  s = 'Siddu';
        system.debug('salary :  '+ i +'    Employee Name :  '+ s);
    }
    public static void calculateTheSimpleInterest(){
        integer PrincipalAmount = 20000;
        integer tenure = 5;
        integer ratOfInterest =3;
        integer InterestAmount = (PrincipalAmount * tenure * ratOfInterest) /100;
        system.debug('Interest Amount is....  '+InterestAmount);
    }
    public static void calculateTheBillAmount(){
        integer quantity = 25;
        integer unitPrice = 45;
        integer BillAmount = quantity*unitPrice;
        system.debug(' Bill Amount is......'+BillAmount);
    }
    /* public solution(integer monthNumber){
if(monthNumber >= 1 && monthNumber <=4){
system.debug('Winter Season');
}
else if(monthNumber >=5 && monthNumber <=8){
system.debug('Summer Season');
}
else if(monthNumber >= 9 && monthNumber <= 12){
system.debug('Spring Season');
}
else{
system.debug('Invalid Month Number');
}
}
    public solution(integer monthNum){
        switch on monthNum{
            when 1,2,3,4{
                system.debug('Winter Season');
            }
            when 5,6,7,8{
                system.debug('Summer Season');
            }
            when 9,10,11,12{
                system.debug('Spring Season');
            }
            when else
            {
                system.debug('Invalid Month Number');
            }
        }
    }
    public static void locMeth(){
        string Location = 'Madhapur';
        system.debug('User Location   '+ Location);
    }
    
    public void printPercentage(){
        string Education = 'B.Tech';
        integer Percentage = 75;
        system.debug('Education  : '+ Education + ',    Percentage : '+ Percentage);
    }
    
    public static void printNameLanguage(){
        String PersonName = 'Dan Miller';
        String FirstLanguage = 'English';
        system.debug('PersonName  :  '+ PersonName+ '    ' + 'FirstLanguage  :' + FirstLanguage);
    }
    
    public static void printStudentNameCourse(){
        String StudentName1 = 'Dan Miller';
        String Course1      = 'Salesforce'; 
        System.debug('Student Name  :'+ StudentName1 +'    ,    '+ 'Course  :' + Course1);
        String StudentName2 = 'David';
        String Course2 = 'Python';
        System.debug('Student Name   :'+ StudentName2 +'  ,  ' +'Course  :'+ Course2);
        
    } 
    
    public void printMovieActorName(){
        String MovieName1 = 'Bahubali';
        String Actor1     = 'Prabhas';
        system.debug('Movie Name  :'+ MovieName1+' , '+'Actor  : '+ Actor1);
        String MovieName2 = 'Ayodhya';
        String Actor2 = 'Ram';
        system.debug('Movie Name  :'+ MovieName2+' , '+'Actor  : '+ Actor2); 
        
    }
    
    public static void printReverseContainsWhiteSpace(){
        String S1 = 'Salesforce Developer';
        system.debug('Actual String S1  ;'+S1+',  Reverse String S1'+ S1.reverse());
        system.debug('contains white space:    '+S1.containsWhiteSpace());
    }
    
    public static void printTheVarContains(){   
        String St = 'Adharcard';
        system.debug('String St Contains WhiteSpace: '+St.ContainsWhiteSpace());
        system.debug('String St Contains Only Numeric  : '+St.isNumeric());
        system.debug('String St Contains Only Alpha: '+St.isAlpha());
        system.debug('String St Contains Only AlphaNumeric: '+St.isAlphanumeric());
    }
    
    public static void printTheCompanyName(){
        string s1 = ('https://www.google.com'); 
        system.debug('Identify the company name :' + s1);
        system.debug('company name:'+ s1.substringbetween('.')); 
    }
    public static void convertSentenceAndPrintLength(){
        String sen = 'DataCloud is connected with multiple Systems';
        system.debug('previous Sentence: DataCloud is connected with multiple Systems   '+'Converted Sentence:   '+sen.toUppercase());
        //string senLen = sen.touppercase();
        //system.debug('Sentence Length:  '+ senLen.length());
        system.debug('Sentence Length:  '+sen.length());
    }
    
    public static void convertionOfSentence(){
        string str =  'Prompt builder is used to automate the data using ai and get the use of it.';
        string st = 'ai';
        system.debug('converted uppercase: '+ str);
        system.debug('previous text: ai '+ 'After Convertion:  '+ st.touppercase());
        system.debug('is this contains in str:'+ str.contains('ai'));
        system.debug('is this contains in str:'+ str.contains('AI'));
        system.debug('is this contains in str:'+ str.contains('automation'));
        system.debug('Length of the string:  '+ str.length());
    }
    
    public static void intStringValues(){
        integer num1 = 50;
        integer num2 = 100;
        integer num1num2 = num1 + num2;
        system.debug('Sum of num1 + num2 :  '+ num1num2);
        integer numb = num1 - num2;
        system.debug('substraction of both num1 - num2 :   '+ numb);
        integer mult = num1 * num2;
        system.debug('multiplication of both num1 - num2 :   '+ mult);
        system.debug('addition output + multiplication output +subraction output :  '+ num1num2 + mult + numb);
        string outfinal = string.valueof((num1num2 + numb + mult)* 3.14);
        system.debug('Output in string:  '+ outfinal);
    }
   // Calculate the Net salary (Gross salary-(Medical Insurance+PF+Incometax)) and display output in String, integer */
    public void toCalculateTheNetSalary(){
        integer basic=50000; 
        integer hra= 20000; 
        integer pf= 5000; 
        integer trans= 3000; 
        integer itax= 2000; 
        integer medic=5000;
        integer gross = (basic + hra + pf + trans + itax + medic)*12;
        integer netsal = gross - (medic + PF + itax)*12; 
        String netsalst = String.valueof(netsal);
        system.debug('Net Salary in String :  '+  netsalst );
        system.debug('Net Salary : '+  netsal);
        
    } 
    //Write a Program to add the 10 years to today's date and  Print Month, 
     //date, year, hours, minutes, seconds, and millisecond in GMT format 
    public static void toAddYearsToTodaydate(){
        datetime d1 = datetime.now();
        system.debug('the current datetime : '+ d1);
        datetime d2 = d1.addyears(10);
        system.debug('current datetime :'+ d2);
        integer d3 = d2.monthgmt();
        system.debug('Month in gmt format: '+ d3);
        datetime d4 = d2.dategmt();
        system.debug('date in gmt format :'+ d4);
        integer d5 = d2.yeargmt();
        system.debug('year in gmt format :'+ d5);
        integer d6 = d2.hourgmt();
        system.debug('hour in gmt format :'+ d6);
        integer d7 = d2.minute();
        system.debug('minute in gmt format :'+ d7);
        integer d8 = d2.secondgmt();
        system.debug('seconds in gmt format'+ d8);
        integer d9 = d2.millisecondgmt();
        system.debug('millisecond in gmt format :'+ d9);
    }
    
    //Write a program to hard code the date (1987, 4,3) and convert into 
   //string using the format() , print the string , later convert into 
   //datetime and print the datetime
    public static void hardCodeMethod(){
        date d1 = date.newinstance(1987,4,3);
      //string s1 = string.valueof(d1.format());
        string s1 = d1.format();
        system.debug('string s1 : '+ s1);
        datetime d2 = datetime.newInstance(d1.year(),d1.month(),d1.day());
        system.debug('converting in to date time : '+ d2);
        
        
    }
    
    //Declare the string of year, month, day, hours, minute, second then 
    //combine all the data in string format (YYYY-MM-DD hh:mm:sec) then 
    //convert this string into Datetime. 
    //string year ='2009'; 
    //string month='3'; 
    public static void toConvertSTringToDateTime(){
        string year = '2009';
        string month = '3';
        string day = '6';
        string hours = '6';
        string minute = '55';
        string second = '30';
        //string comb = 'year+'-'+month+'-'+day+':'+hours+':'+minute+':'+second';
        string comb = year+'-'+month+'-'+day+':'+hours+':'+minute+':'+second;
        datetime dt = datetime.valueof(comb);
        system.debug('string in date time : '+ dt);
        
    }
    //Declare the Hard code date (1995-02-12) and display the start the 
    //week for given date also display the number days between the dates 
   //(Hard coded date and start of the week)
    
    public static void declareHaredCodeDate(){
        string year ='1995';
        string month = '02';
        string dt =  '12';
        string s1 = year+'-'+month+'-'+dt;
        date d1 = date.valueof(s1);
        date d2 = d1.tostartofweek();
        system.debug('the start week : '+ d2);
        integer betweendays = d1.daysbetween(d2);
        system.debug('days between the dates: '+ betweendays);
        
    }
    
//Declare the start Date(2023,02,02) and End date (2024,02,02) and 
//display Months between these two dates as well as days between 
//these two dates
    
    public void toFindDaysBetweenTwoDays(){
        date startDate = date.newinstance(2023,02,02);
        date endDate  = date.newinstance(2024,02,02);
        integer monthsBetween = startDate.monthsBetween(endDate);
        system.debug('months between the start and end date : '+ monthsBetween);
        integer daysBetween = startDate.daysBetween(endDate);
        system.debug('days between the start and end date :'+ daysBetween);
        
    }
    
//Declare the Hardcoded Date (1970,5,5) and add 4 years, 4 months and identify the leap year
 
    public static void toFindTheLeapYear(){
        datetime d1 = datetime.newInstance(1970,5,5);
        datetime d2 = d1.addyears(4).addmonths(4);
        boolean bl = date.isleapyear(1974);
        system.debug('actual date :'+ d1);
        system.debug('added 4years 4months to the priveous date :'+d2);
        system.debug('is 1974 leap year :'+ bl);
    }
    
    public static void printTodaysMethod(){
        date dt1 = date.today();
        system.debug('todays date: '+dt1);
        date dt2 = dt1.addyears(4).addmonths(3);
        system.debug('added years months :'+dt2);
        string st1 = string.valueof(dt2);

        system.debug('string format :'+ st1);
       string dt3 = dt2.format();
        system.debug('date format :'+dt3);
    }
    
    public static void printWithAllMethods(){
/*get the today's date and display the out of each function mentioned 
below 
Datetime  
: addDays() - 2 days earlier 
: addMonth() - 4 months 
: addHours() - 2 hours 
: addMinutes() - 10 Minutes 
:addseconds(); -10 seconds 
:addyears() - 2 years 
:format(); 
:day() 
:daysofyear() 
: month() 
:year() 
:second() 
:minutes() 
:time() */
        datetime todayDateTime = datetime.now();
        system.debug('todays datetime : '+ todayDateTime);
        datetime addedDays = todayDateTime.adddays(-2);
        system.debug('2 days earlier : '+ addedDays);
        datetime addedMonths = todayDateTime.addmonths(4);
        system.debug('after adding 4 months to the todayDateTime : '+ addedDays);
        datetime addedHours = todayDateTime.addhours(2);
        system.debug('after adding 2 horurs to the current date time :'+ addedHours);
    }
    
    public static void toPrintPassOrFail(){
        integer quantity = 50;
        integer price = 1000;
        integer Amount = quantity*price;
        if(Amount > 10000){
            system.debug('Discount to be give 20% to the customer');
        }
        else{
            system.debug('no discount provided to the customer');
        }
    }
    
  /*  Write a Logic to declare the Rating as “Hot” and Industry is Banking 
and the Amount is 30,000 
● If it is a banking and cold and the Amount is greater than 30000 then 
the print customer is not VIP but need to focus as there is the highest 
budget  
● else Customer is VIP */
 public void toPrintCustomerVipOrNot(){
        string rating = 'Hot';
        string industry = 'Banking';
        integer amount = 30000;
        if(industry == 'Banking' && rating == 'cold' && amount > 30000){
            system.debug('customer is not valid');
        }
     else{
         system.debug('customer is VIP');
     }
    }
    
/*Write a logic to identify the Birth Country  
string country='India'; 
● check the condition is if the country is India then print local otherwise 
print non-local*/
    public static void toIdentifyTheBirthCountry(){
        string country = 'India';
        if(country == 'India'){
            system.debug('you are local');
        }
        else{
            system.debug('you are non local');
        }
    }
    
/*Write a logic to declare languages with multiple inputs (English, 
Telugu, Hindi...) 
● if the language contains your language then print my mother tongue 
language  
● else print the second language*/
    public static void toPrintMyLanguage(){
        string languages = 'English, Telugu, Hindi';
        if(languages.containsany('Telugu')){
            system.debug('Telugu is my mother tongue');
        }
        else{
            system.debug('Hindi is my second language');
        }
    }
/*Write an apex Program, to find out the student Result and Grade as 
below. 
● 5 Subjects for Student (Ex: English, Hindi, Math's, Physics, Chemistry) 
● Calculate the Total Marks of the Student. 
● Find Out the Student Result. 
● PASS : If the Student got more than 40 marks in each Subject. 
○ Print the Student  Result and Total Marks. 
○ Calculate the Average Marks of the Student. 
○ Find out the Student Grade as below. 
Average Marks                Grade ---------------------------------------------- 
>=60                                GRADE A 
>=50 && <60                   GRADE B 
>=40 && <50                   GRADE C 
 
● Fail: If the student got less than 40 marks in any of the subjects. 
○ Print the student Result and Total Marks. */
    public static void printTheStudentResultAndTotalMarks(){ 
        integer english = 56;
        integer hindi   = 67;
        integer maths   = 39;
        integer physics = 67;
        integer chemistry = 40;
        decimal avgmarks;
        integer totalMarks = english+hindi+maths+physics+chemistry;
        // system.debug('Total marks of the Student : '+ totalMarks);
        if(english >= 40 && hindi >= 40 && maths >= 40 && physics >=40 && chemistry >= 40)
        {
            system.debug('you have passed');
            system.debug('total Marks :'+ totalMarks);
            avgmarks = totalMarks/5;
            if(avgmarks >= 60){
                 system.debug('Grade A');
            }
        }
        else if(avgmarks >= 50 && avgmarks <60){
            system.debug('Grade B');
            system.debug('average marks :'+avgmarks);
        }
        else if(avgmarks >=40 && avgmarks <50){
            system.debug('Grade C');
            system.debug('average marks :'+avgmarks);
        }
        else{
             System.debug('You have Failed.... Better Luck Next time'); 
             System.debug('Total Marks : '+totalMarks);
        }
}
    
    public static void theSoqlMeth(){
        list<contact> conlist = [SELECT Id, Name, Level__c, Languages__c FROM Contact];
       system.debug(' number of records :'+ conlist.size());
         for(contact con : conlist){
         system.debug('custom field value = '+ con.Level__c + ' '+ con.Languages__c);
         }
          }
/*Implement an Apex class to pull All Account records and print the size 
of records and get all the Ids and print Id's line by line (Hint: 
Set<Id>)    
● as well as print all standard field data in each line (Hint: 
List<Account>); */
     
    public static void toPrintAllAccountRecs(){
        list<Account> accList = [SELECT Id, Name, BillingStreet, BillingCity, Phone, Industry, Rating, AnnualRevenue, NumberOfEmployees, Ownership, TickerSymbol, Description, LastModifiedDate, LastModifiedById FROM Account];
        system.debug('The size of Account records :'+ accList.size());
        system.debug('The standard fields data :'+ accList);
        
        //list<id> accIds = new list<id>();
        for(Account acc : accList){
           // accIds.add(acc.id);
            system.debug('All Account Ids :'+ acc.id);
            
        }
    }
    public static void groupbylead(){
        list<AggregateResult> idlist = [select Leadsource,count(id) contid from lead Group by Leadsource];
        system.debug('total number of records :'+ idlist.size());
        for(AggregateResult idl : idlist){
            system.debug('source :'+ idl.get('Leadsource'));
            system.debug('count of lead :'+ idl.get('contid'));
        }
        
    }
    public static void dynamicMethod(string accIndustry,string accRating){
        list<Account> accList = [select id, Name, Rating, Industry from account where Rating = : accRating and Industry = : accIndustry];
        system.debug(accList.size());
        for(Account acc : accList){
            system.debug('Account Id :' + acc.Id +'Account Industry :'+ acc.Industry + 'Account Rating :'+ acc.Rating);
            
        }
        
    }
    public static void getFinanceAccts(set<string> accIndustry,set<string> accRatings){
        //In execute anonymous
/*set<string> accIndustry = new set<string>();
 set<string> accRatings = new set<string>();
accIndustry.add('Finance');
accIndustry.add('Banking');
accRatings.add('Hot');
accRatings.add('Warm');
accRatings.add('Cold');
solution.getFinanceAccts(accIndustry,accRatings);
system.debug('Account Industry :'+ accIndustry);
system.debug('Account Rating :'+ accRatings); */  
        
        list<Account> accList = [select id, Name,Rating,Industry from Account where Rating = :accRatings and Industry = : accIndustry];
        for(Account acc :accList){
            system.debug('Account Id :' + acc.Id +'Account Industry :'+ acc.Industry + 'Account Rating :'+ acc.Rating);
        }
    }
    public static void mapDynamicMethod(map<string,string> accIndustryRating){
/*map<string,string> accIndustryRating = new map<string,string>();
accIndustryRating.put('Agriculture','Hot');
accIndustryRating.put('Banking','cold');
accIndustryRating.put('Education','Warm');
system.debug('account industry rating'+accIndustryRating);
system.debug('account industry '+accIndustryRating.keyset());
system.debug('account  rating'+accIndustryRating.values()); */
        list<Account> accMap = [select id, Name, Rating, Industry from account where Rating = : accIndustryRating.keyset() and Industry = : accIndustryRating.values()];
        system.debug(accMap.size());
        for(Account acc : accMap){
            system.debug('Account Id :' + acc.Id +'Account Industry :'+ acc.Industry + 'Account Rating :'+ acc.Rating);
        }
    }
/*Implement an Apex Class to get the Account details that has 
Opportunities, Cases records  
● Print :  
○   Accout Name : <> Count of Opportunities : <> count of Cases*/     
    public static void retrieveTheAccRecs(){
        list<Account> accoppcs = [SELECT id,Name, (SELECT Id,Name FROM Opportunities), (SELECT Id,Subject FROM Cases) FROM Account LIMIT 8];
        for(Account acc : accoppcs){
            if(acc.Opportunities.size() >0 && acc.Cases.size() >0){
                system.debug('Account Name : '+ acc.Name +'Opportunity count :'+ acc.Opportunities.size() + 'case count : '+ acc.Cases.size());
                for(Opportunity opp : acc.Opportunities){
                    system.debug('Opportunity Name :'+ opp.Name);
                } 
                for(case cs : acc.Cases){
                 system.debug('Case Name :'+ cs.subject);   
                }
                
            }
        }
    }
   //Implement an Apex class to get the count of contacts for each 
   //Account : 
   //Print  
   //Account Name : Contact Count:<> 
    public static void countOfCounts(){
        list<Account> lstAcc = [select Name,(select id from contacts) from Account];
        for(Account acc : lstAcc){
        system.debug('Account Name :'+ acc.Name + 'count of contanct:' + acc.Contacts.size());
        }
    }
//Implement an Apex class to get only the Contacts that has 
//Opportunities where the 
//The opportunity stage is the Qualification     
    public static void soqlContactsWithOpp(){
        list<contact> conOpp = [select id,Name,(select id,StageName from Opportunities where StageName = 'Qualification') from Contact];
        for(contact con : conOpp){
            system.debug('Contact Name :'+con.Name);
            for(Opportunity opp : con.Opportunities){
                if(opp != null){
                    system.debug('Opportunity Stage Name :'+ opp.StageName);
                }
            }
        }
    }
    
    public static void assignAccToCont(){
        list<Contact> lstConts = [SELECT Id,Name,AccountId FROM Contact WHERE AccountId = null];
        Account acc = new Account();
        acc.Name = 'oppo';
        acc.AnnualRevenue = 400000;
        acc.Rating = 'Cold';
        insert acc;
        
        list<Contact> cont = new list<Contact>();
        for(Contact con : lstConts){
            cont.add(con);
            con.AccountId = acc.Id;
            
        }
        update Cont;
    }
    
    
}