public class cliApex{
    
//Task 1:  print Table of given number ........6 oct 2026     list<integer>
    public  void printTable(integer num){
        for(integer i=1;i<=10;i++){
            system.debug(i*num);
        }
    }


//Task2: print first n natural numbers(n is input parameter)[1,2,3,4,5,6......infinity---counting number]
    public void printNaturalNums(integer num1){
    for(integer i=1;i<=num1;i++){
        system.debug(i);
    }    
}
    
//Task3: take number as input parameter and check whteher it is positive or negative
    public void checkNumbers(integer nums){
        if(nums<0){
            system.debug(nums +'is negative number');
        }
        else if(nums>0)
        { system.debug(nums +'is positive number');
               }
        else  {system.debug('It is zero');}
             
    }
    
//Task4: write a method that take two string as input concate two string and print that string together
    public void joinTwoString(String str1,String str2){
        system.debug(str1+' '+str2);
    }
    
//Task5: even or odd--home work
    public void oddOrEven(integer num){
        if(math.mod(num,2)==0){
            system.debug(num+ '=>' +'it is even');
        }
        else   system.debug(num+ '=>' +'it is  odd');   
    }
    
//Task6: multiple of 5 or not 
    public void MultipleOfFive(Integer num){
        if(math.mod(num,5)==0){
            system.debug('it is multiple of 5');
        }
        else   system.debug('it is  not multiple of 5');
        
    }
    
//task 7: account insertion method --------------------------------7 oct 2026
    public void insertAccountmethod(){
        account acc=new account();
        acc.name='Delloite';
        acc.phone='9999999';
         insert acc;
        system.debug('Account Inserted Succesfully');
    }
    
//task 8:write am method that queries 10 account record and print the account name
    public void queryAccountRecord(){
   list<account> acclist=[select name,phone from account limit 10];     //limit 10 uses for fetching 10 records 
   for(account acc:acclist){
     system.debug(acc.name);   
        }
    }
        
//task 9: write a method takes integer as parameter ,if num=1 then print mon,num 2=tuesday
       
        public void printDays(integer day){
         
            if(day==1)
            {system.debug('Monday');}
            else if(day==2)
            {system.debug('Tuesday');}
            else if(day==3)
            {system.debug('Wednesday');}
            else if(day==4)
            {system.debug('Thursday');}
            else if(day==5)
            {system.debug('friday');}
            else if(day==6)
            {system.debug('Saturday');}
             else if(day==7)
            {system.debug('Sunday');}
            else {system.debug('Enter valid number');}
            
        }
    
//Task 10: write down a method that queries 10 account record and print the account Id of each account 
        public void printAccRecords(){
            list<account> acclist=[select id,name from account limit 10];
            for(account acc:acclist){
                system.debug(acc.id);                
            }
        }
    
//Task11: switch case example
    	public void printDay(Integer Num) {
    switch on Num {
        when 1 {
            System.debug('Monday');
        }
        when 2 {
            System.debug('Tuesday');
        }
        when 3 {
            System.debug('Wednesday');
        }
        when 4 {
            System.debug('Thursday');
        }
        when 5 {
            System.debug('Friday');
        }
        when 6 {
            System.debug('Saturday');
        }
        when 7 {
            System.debug('Sunday');
        }
        when else {
            System.debug('Invalid day');
        }
    }
        } 
    
//Task12:  months of year      
            public void monthnum(integer num){
                if(num==1){
                    system.debug('Jan');
                }else if(num==2){
                    system.debug('Feb');
                }else if(num==3){
                    system.debug('Mar');
                }else if(num==4){
                    system.debug('April');
                }else if(num==5){
                    system.debug('May');
                }else if(num==6){
                    system.debug('June');
                }else if(num==7){
                    system.debug('July');
                }else if(num==8){
                    system.debug('Aug');
                }else if(num==9){
                    system.debug('Sept');
                }else if(num==10){
                    system.debug('Oct');
                }else if(num==11){
                    system.debug('Nov');
                }else if(num==12){
                    system.debug('Dec');
                }else{
                    system.debug('Invalid Month Number');
      }
  } 
            
           
//Task13: write down method that queries 10 contact record and print contact full name----------08/10
            
         public void getContacts() {
         List<Contact> conList = [SELECT Id, FirstName, LastName FROM Contact LIMIT 10];

        for (Contact con : conList) {
        System.debug('Full Name: ' + con.FirstName + ' ' + con.LastName);
    }
}
    
            
//Task14: write down method that queries 10 contact record and create set of associated account iDS FROM IT and print that set
            public void getAccountIds( ) {      //
            List<Contact> conList = [SELECT Id, AccountId FROM Contact WHERE AccountId != null LIMIT 10];

             Set<Id> idSet = new Set<Id>();

              for (Contact con : conList) {
               idSet.add(con.AccountId);
    }

    System.debug('Account IDs: ' + idSet);   //return idSet; 
}
            
            
//Task15: write down method that queries 10 opp record and return list<opportunity>
            public list<opportunity> getopp(){
                list<opportunity> oppList = [select id,name from opportunity limit 10];
                 
                return oppList;
            }
        
            
            
//Task16: write method that queries 10 opp record with status new /open and create set of account id from it and return that set
            
           public set<id> getAccountId(){
 
     List<Opportunity> oppList = [SELECT Id,AccountId FROM Opportunity WHERE StageName = 'Open' AND AccountId != null LIMIT 10];

       Set<Id> accountIdSet = new Set<Id>( );

    for(Opportunity opp : oppList) {
        accountIdSet.add(opp.AccountId);
    }

        return accountIdSet;
}
            
// All method ke return type likhna hai ,uper jo koi likhe hai us sabka return type likhna .          
            
//Task17: write down method that queries 10 account record ,store the acc name into that list and return that list -----09/10/26  
            
    public List<String> getAccountNames() {

    List<Account> accList = [SELECT Name FROM Account LIMIT 10];

    List<String> nameList = new List<String>();

    for (Account acc : accList) {
        nameList.add(acc.Name);
    }

    return nameList;
}    
            
//Task18: write method that queries 10 contact record create set of acc id from it ,use set to query associated acc record return the list of account            
      
    public List<Account> getAccountsFromContacts() {

    List<Contact> conList = [SELECT Id, AccountId FROM Contact WHERE AccountId != null LIMIT 10];

    Set<Id> accountIdSet = new Set<Id>();

    for (Contact con : conList) {
        accountIdSet.add(con.AccountId);
    }

    List<Account> accList = [
        SELECT Id, Name, Phone
        FROM Account
        WHERE Id IN :accountIdSet
    ];

    return accList;
    }1234
    
//Task 19: write down method that queries 10 opportunity record create set of account id from it ,
// use set of Id to query list of opportunity ,return this list of opportuinity

public List<Opportunity> getOpportunities() {

    // Step 1: Query 10 Opportunity records
    List<Opportunity> oppList = [
        SELECT Id, Name, AccountId
        FROM Opportunity
        LIMIT 10
    ];

    // Step 2: Create a Set of Account IDs
    Set<Id> accountIds = new Set<Id>();

    for (Opportunity opp : oppList) {
        if (opp.AccountId != null) {
            accountIds.add(opp.AccountId);
        }
    }

    // Step 3: Query Opportunities related to those Accounts
    List<Opportunity> finalOppList = [
        SELECT Id, Name, AccountId
        FROM Opportunity
        WHERE AccountId IN :accountIds
    ];

    // Step 4: Return the Opportunity list
    return finalOppList;
}

//Task 20: write down method that insert account record and return account id

public Id createAccount() {

    // Step 1: Create Account record
    Account acc = new Account();
    acc.Name = 'Test Account';

    // Step 2: Insert Account
    insert acc;

    // Step 3: Return Account ID
    return acc.Id;
}

//Task21: write down method , insert Account record,insert contact record and insert opportunity record ,association contact and opportunity with inserted account record

public Id createAccountContactOpportunity() {

    // Step 1: Insert Account
    Account acc = new Account();
    acc.Name = 'Test Account';
    insert acc;

    // Step 2: Insert Contact associated with Account
    Contact con = new Contact();
    con.LastName = 'Test Contact';
    con.AccountId = acc.Id;
    insert con;

    // Step 3: Insert Opportunity associated with Account
    Opportunity opp = new Opportunity();
    opp.Name = 'Test Opportunity';
    opp.AccountId = acc.Id;
    opp.StageName = 'Prospecting';
    opp.CloseDate = Date.today().addDays(30);
    insert opp;

    // Step 4: Return Account ID
    return acc.Id;
}

//task22. write down method that queries 10 contact record ,store account id into set ,use set to query opportunity record and print the amount

public void getOpportunityAmount() {

    // Step 1: Query 10 Contact records
    List<Contact> conList = [
        SELECT Id, LastName, AccountId
        FROM Contact
        WHERE AccountId != null
        LIMIT 10
    ];

    // Step 2: Store Account IDs in a Set
    Set<Id> accountIds = new Set<Id>();

    for (Contact con : conList) {
        accountIds.add(con.AccountId);
    }

    // Step 3: Query Opportunities using Account IDs
    List<Opportunity> oppList = [
        SELECT Id, Name, Amount, AccountId
        FROM Opportunity
        WHERE AccountId IN :accountIds
    ];

    // Step 4: Print Opportunity Amount
    for (Opportunity opp : oppList) {
        System.debug('Opportunity Name: ' + opp.Name);
        System.debug('Opportunity Amount: ' + opp.Amount);
    }
}


//Task23. write the method that queries 10 opportunity record, create set of account id from it ,use set to create associated account record ,return list of account name from list

 public List<String> getAccountsNames() {

    // Step 1
    List<Opportunity> oppList = [
        SELECT Id, AccountId
        FROM Opportunity
        WHERE AccountId != null
        LIMIT 10
    ];

    // Step 2
    Set<Id> accountIds = new Set<Id>();

    // Step 3
    for (Opportunity opp : oppList) {
        accountIds.add(opp.AccountId);
    }

    // Step 4
    List<Account> accList = [
        SELECT Id, Name
        FROM Account
        WHERE Id IN :accountIds
    ];

    // Step 5
    List<String> accountNames = new List<String>();

    for (Account acc : accList) {
        accountNames.add(acc.Name);
    }

    // Step 6
    return accountNames;
}
  
/*
//1.printTable
cliApex a1=new cliApex();
a1.printTable(6);

//2.printNaturalNums
cliApex a1=new cliApex();
a1.printNaturalNums(20);

//3.checkNumbers
cliApex a1=new cliApex();
a1.checkNumbers(-2);

//4.joinTwoString
cliApex a1=new cliApex();
a1.joinTwoString('Prashant','Hake');

//5.oddOrEven
cliApex a1=new cliApex();
a1.oddOrEven(5);

//6.MultipleOfFive
cliApex a1=new cliApex();
a1.MultipleOfFive(45);

//7.insertAccountmethod()
cliApex a1=new cliApex();
a1.insertAccountmethod();

//8.queryAccountRecord()
cliApex a1=new cliApex();
a1.queryAccountRecord();

//9.printDays(integer day)
cliApex a1=new cliApex();
a1.printDays(4);

//10.printAccRecords
cliApex a1=new cliApex();
a1.printAccRecords();

//11.printDay
cliApex a1=new cliApex();
a1.printDay(6);

//12.monthnum
cliApex a1=new cliApex();
a1.monthnum(7);

//13.getContacts()
cliApex a1=new cliApex();
a1.getContacts();

//14.getAccountIds()
cliApex a1=new cliApex();
a1.getAccountIds();

//15.getopp()
cliApex a1=new cliApex();
list<opportunity> opplist=a1.getopp();
system.debug(opplist);

//16.getAccountId()
cliApex a1=new cliApex();
set<id> accountIdSet=a1.getAccountId();
system.debug('Account Id:' +accountIdSet);

//17.getAccountNames()
cliApex a1=new cliApex();
list<string> nameList=a1.getAccountNames();
system.debug(nameList);

//18.getAccountsFromContacts()
cliApex a1=new cliApex();
list<Account> acList=a1.getAccountsFromContacts();
system.debug(acList);

//19.getOpportunities()
cliApex a1=new cliApex();
list<opportunity> opList= a1.getOpportunities();
system.debug(opList);

//20.createAccount()
cliApex a1=new cliApex();
id accid = a1.createAccount();
system.debug(accid);

//21.createAccountContactOpportunity();
cliApex a1=new cliApex();
id accid = a1.createAccountContactOpportunity();
system.debug(accid);

//22.getOpportunityAmount()
cliApex a1=new cliApex();
a1.getOpportunityAmount();

//23.getAccountsNames()
cliApex a1=new cliApex();
List<String> acNames=a1.getAccountsNames();
system.debug(acNames);
*/  
    
    
//write down method that queries 10 opp record ,create set of acc id from it,use set to query associated record, return the account list
     
//write down method that queries 10 opportunity record create set of account id from it ,use set of Id to query set of opportunity ,return this list of opportuinity
    
//Task 24: Inner query parent to child query---write down method that does inner query on account and contact record and print the account list   
    
    public void getAccountContacts() {

    List<Account> accList = [
        SELECT Id, Name,
               (SELECT Id, FirstName, LastName FROM Contacts)
        FROM Account
        LIMIT 10
    ];

    System.debug('Account List: ' + accList);
}
    
//Task 25: write down method that queries acc id ,acc name and create map of acc id vs acc name 
    public Map<Id, String> getAccountMap() {

    List<Account> accList = [
        SELECT Id, Name
        FROM Account
        LIMIT 10
    ];

    Map<Id, String> accMap = new Map<Id, String>();

    for (Account acc : accList) {
        accMap.put(acc.Id, acc.Name);
    }

    System.debug('Account Map: ' + accMap);

    return accMap;
}
    
    
    public void getAccountMap1() {

    List<Account> accList = [
        SELECT Id, Name
        FROM Account
    ];

    Map<Id, String> accMap = new Map<Id, String>();

    for (Account acc : accList) {
        accMap.put(acc.Id, acc.Name);
    }

    System.debug('Account Map: ' + accMap);

}
    
  //task26: write down method that queries 10 contact record and create map of account id vs contact id and print all the keys and values of the map
  
    public void getContactMap() {

    List<Contact> conList = [
        SELECT Id, AccountId
        FROM Contact WHERE AccountId != null
        LIMIT 10
    ];

    Map<Id, Id> accConMap = new Map<Id, Id>();

    for (Contact con : conList) {
        accConMap.put(con.AccountId, con.Id);
    }

    
        System.debug('Account Id: ' + accConMap.keyset());
        System.debug('Contact Id: ' + accConMap.values());
    
}
    
  //Task 27: write down method that query 10 opportunity record ,create map of opp account id vs opp id and include only those opportunity into map where amount for opportunity is greater than 50000  
    
    public void getdata() {

    List<Opportunity> oppList = [
        SELECT Id, AccountId, Amount
        FROM Opportunity
        WHERE AccountId != null
        LIMIT 10
    ];

    Map<Id, Id> oppMap = new Map<Id, Id>();

    for (Opportunity opp : oppList) {
        if (opp.Amount > 50000) {
            oppMap.put(opp.AccountId, opp.Id);
        }
    }

    System.debug('Opportunity Map: ' + oppMap);
}
    
    //date 15/10

    //Task28: write down method that queries 10 cases record and create map of contact id vs case number
    public void getCaseMap() {

    List<Case> caseList = [
        SELECT Id, ContactId, CaseNumber
        FROM Case
        WHERE ContactId != null
        LIMIT 10
    ];

    Map<Id, String> contactCaseMap = new Map<Id, String>();

    for (Case cs : caseList) {
        contactCaseMap.put(cs.ContactId, cs.CaseNumber);
    }

    System.debug('Contact ID vs Case Number: ' + contactCaseMap);
}
   //Task29: write down method that queries 10 contact record ,create map of account id vs no of contact associted to it without using inner query
    
    public void getData2(){
        list<contact> ccList=[select id,accountId from contact limit 10];
        map<id,integer> accMap=new map<id,integer>();
        
        for(contact cc:ccList){
            if(accMap.containsKey(cc.accountId)){
                integer oldValue;
                oldValue=accMap.get(cc.accountId);
                accMap.put(cc.accountId,oldValue+1);
                
            } else{
                    accMap.put(cc.accountId,1);
                }
            }
        }
    
    //2nd way
    public void getData3(){
        map<id,integer> accMap=new map<id,integer>();
        
        list<account> accountList=[select id,name,(select id,name from contacts) from account limit 10];
        
        for(Account acc:accountList){
            accMap.put(acc.id,acc.contacts.size());
        }
        
        system.debug(accMap);        
    }
        
    
    //Task30: write down method that creates map of accountId vs no of opportunities associated it 
   public void getData4() {

    Map<Id, Integer> accMap = new Map<Id, Integer>();

    List<Account> accountList = [
        SELECT Id, Name,
        (SELECT Id, Name FROM Opportunities)
        FROM Account
        LIMIT 10
    ];

    for (Account acc : accountList) {
        accMap.put(acc.Id, acc.Opportunities.size());
    }

    System.debug(accMap);
}
    //Task31: write method that create map of contact id vs no of open cases associated to it, do it as two methods
    public void getData5() {

    Map<Id, Integer> contactMap = new Map<Id, Integer>();

    List<Contact> contactList = [
        SELECT Id, Name,
        (SELECT Id, CaseNumber FROM Cases WHERE IsClosed = false)
        FROM Contact
        LIMIT 10
    ];

    for (Contact con : contactList) {
        contactMap.put(con.Id, con.Cases.size());
    }

    System.debug(contactMap);
}
    
    //2nd way
    public void getData55() {

    List<Case> caseList = [
        SELECT Id, ContactId, IsClosed
        FROM Case
        WHERE IsClosed = false AND ContactId != null
    ];

    Map<Id, Integer> contactMap = new Map<Id, Integer>();

    for (Case cs : caseList) {
        if (contactMap.containsKey(cs.ContactId)) {
            Integer oldValue;
            oldValue = contactMap.get(cs.ContactId);
            contactMap.put(cs.ContactId, oldValue + 1);

        } else {
            contactMap.put(cs.ContactId, 1);
        }
    }

    System.debug(contactMap);
}
    //16-10 32.write down method that queries 10 opportunity records and create map of opportunity id vs opportunity amount
    public void getData6() {
    List<Opportunity> oppList = [
        SELECT Id, Amount
        FROM Opportunity
        LIMIT 10
    ];

    Map<Id, Decimal> oppMap = new Map<Id, Decimal>();

    for (Opportunity opp : oppList) {
        oppMap.put(opp.Id, opp.Amount);
    }

    System.debug('Opportunity ID vs Amount: ' + oppMap);
}
    
    //33.write down method that queries 10 contact record ,create set of account id from it, use the set to do inner query on account and opportunity ,and create map of accont id vs no of opportunity associated to it, return that map
    public Map<Id, Integer> getData66() {
    List<Contact> conList = [
        SELECT Id, AccountId
        FROM Contact
        WHERE AccountId != null
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Contact con : conList) {
        accIds.add(con.AccountId);
    }

    List<Account> accList = [
        SELECT Id, (SELECT Id FROM Opportunities)
        FROM Account
        WHERE Id IN :accIds
    ];

    Map<Id, Integer> accMap = new Map<Id, Integer>();

    for (Account acc : accList) {
        accMap.put(acc.Id, acc.Opportunities.size());
    }

    System.debug(accMap);
    return accMap;
}
    
    //34.write down method that queries 10 opp records, create set of acc id from it,use the set to do inner query on acc id and contact and create map of acc id vs no of opportunities, return that map
    public Map<Id, Integer> getData77() {
    List<Opportunity> oppList = [
        SELECT Id, AccountId
        FROM Opportunity
        WHERE AccountId != null
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Opportunity opp : oppList) {
        accIds.add(opp.AccountId);
    }

    List<Account> accList = [
        SELECT Id, (SELECT Id FROM Contacts)
        FROM Account
        WHERE Id IN :accIds
    ];

    Map<Id, Integer> accMap = new Map<Id, Integer>();

    for (Account acc : accList) {
        accMap.put(acc.Id, acc.Opportunities.size());
    }

    System.debug(accMap);
    return accMap;
}
    
   //35. write down the method that queries 10 contact record, create set contact id from it ,use the set to do inner query on contact and case,create map of contact id vs no of cases associated to it
    
    public Map<Id, Integer> getData88() {
    List<Contact> conList = [
        SELECT Id, Name
        FROM Contact
        LIMIT 10
    ];

    Set<Id> conIds = new Set<Id>();

    for (Contact con : conList) {
        conIds.add(con.Id);
    }

    List<Contact> contactList = [
        SELECT Id, Name, (SELECT Id, Subject FROM Cases)
        FROM Contact
        WHERE Id IN :conIds
    ];

    Map<Id, Integer> conMap = new Map<Id, Integer>();

    for (Contact con : contactList) {
        conMap.put(con.Id, con.Cases.size());
    }

    System.debug(conMap);
    return conMap;
}    
    
    //19/10/2026
    
   //aggregate function--count(id) ,sum(Amount),min(Amount),max(Amount),AVG(Amount)
    
    /*//select AccountId ,count(id) from contact group by AccountId
    list<aggregateResult> aggList=[select accountId,sum(amount)totalAmount,count(id)TotalCount from opportunity group by accountId];
    system.debug(aggList);

    for(aggregateResult agg:aggList){
    system.debug(agg.get('accountId'));
    
    system.debug(agg.get('totalAmount'));
    
     system.debug('######');
}
    
//select groupbyfield function(count,sum,min,max,avg) FROM ObjectName Where Condition Group By groupbyfield  
//alias -->count(id)totalCount    
    
//structure -Map */
    
    //21-10-2026
    
   //36.write method that queries 10 account record,create set of acc id, use set to do aggregate query on contact, print total no of contact associated each account
    
    public void getData89() {
    List<Account> accList = [
        SELECT Id, Name
        FROM Account
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Account acc : accList) {
        accIds.add(acc.Id);
    }

    List<AggregateResult> resultList = [
        SELECT AccountId, COUNT(Id) totalContacts
        FROM Contact
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    for (AggregateResult result : resultList) {
        System.debug(
            'Account ID: ' + result.get('AccountId') +
            ' | Total Contacts: ' + result.get('totalContacts')
        );
    }
}
    //37.write method that queries 10 account record,create set of account id from it ,use set to query total no of opportunity associated to an account by aggrgate query and print that list
    
    public void getData90() {
    List<Account> accList = [
        SELECT Id, Name
        FROM Account
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Account acc : accList) {
        accIds.add(acc.Id);
    }

    List<AggregateResult> resultList = [
        SELECT AccountId, COUNT(Id) totalOpportunities
        FROM Opportunity
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    System.debug(resultList);

    for (AggregateResult result : resultList) {
        System.debug(
            'Account ID: ' + result.get('AccountId') +
            ' | Total Opportunities: ' + result.get('totalOpportunities')
        );
    }
}
    //38.write method that takes set of account id as input parameter, use set to do aggregate query on opportunity to get total sum of amount of opportunity associated to account and print acc id and total sum by for loop
   public void getData92(Set<Id> accIds) {
    List<AggregateResult> resultList = [
        SELECT AccountId, SUM(Amount) totalAmount
        FROM Opportunity
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    for (AggregateResult result : resultList) {
        System.debug('Account ID: ' + result.get('AccountId'));
        System.debug('Total Amount: ' + result.get('totalAmount'));
    }
}

//39.write method that take set of account id input parameter,use query total no of contact associated it, print accounid and totalcontact

public void getData93(Set<Id> accIds) {
    List<AggregateResult> resultList = [
        SELECT AccountId, COUNT(Id) totalContact
        FROM Contact
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    for (AggregateResult result : resultList) {
        System.debug('Account ID: ' + result.get('AccountId'));
        System.debug('Total Contacts: ' + result.get('totalContact'));
    }
}


//22-10-2026 40.write method that queries 10 account record and create map of accountid vs no of contact associated to it
     public Map<Id, Integer> getData94() {
    List<Account> accList = [
        SELECT Id, Name
        FROM Account
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Account acc : accList) {
        accIds.add(acc.Id);
    }

    List<AggregateResult> resultList = [
        SELECT AccountId, COUNT(Id) totalContact
        FROM Contact
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    Map<Id, Integer> accMap = new Map<Id, Integer>();

    for (AggregateResult result : resultList) {
        accMap.put(
            (Id) result.get('AccountId'),
            (Integer) result.get('totalContact')
        );
    }

    System.debug(accMap);
    return accMap;
}
         
    
    
//41.write method that queries 10 contact record and create map of contact id vs no of cases associated to it
    
    public void getData95() {
    List<Contact> conList = [
        SELECT Id, Name
        FROM Contact
        LIMIT 10
    ];

    Set<Id> conIds = new Set<Id>();

    for (Contact con : conList) {
        conIds.add(con.Id);
    }

    List<AggregateResult> aggList = [
        SELECT ContactId, COUNT(Id) totalCases
        FROM Case
        WHERE ContactId IN :conIds
        GROUP BY ContactId
    ];

    Map<Id, Integer> conMap = new Map<Id, Integer>();

    for (AggregateResult agg : aggList) {
        conMap.put(
            (Id) agg.get('ContactId'),
            (Integer) agg.get('totalCases')
        );
    }

    System.debug(conMap);
    
}
    
//42.write method that queries 10 account record ,create map of account id vs sum of amount  of opportunities associated to account
    
    public void getData222(){
        list<Account> accList=[select id,name from account limit 10];
        
        set<id> accids=new set<id>();
        for(Account acc:accList){
        accids.add(acc.id);    
            }
        
        list<aggregateResult> aggList=[select accountid,sum(amount)totalAmount from opportunity where accountid in:accids group by accountid];
        
          
      map<id,decimal>  oppmap=new  map<id,decimal>();
        
        for(aggregateResult agg:aggList){
           id actid= (id)agg.get('accountid');
           decimal amt=(decimal)agg.get('totalAmount');
         oppmap.put(actid,amt);
            
            system.debug(oppmap);

        }
        
        
        
    }
    
//43.WRITE method that takes set of acc id as input parameter and by aggregate query create map account id vs max amount of opportunity associated it
    
    public Map<Id, Decimal> getData97(Set<Id> accIds) {
    List<AggregateResult> aggList = [
        SELECT AccountId, MAX(Amount) maxAmount
        FROM Opportunity
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    Map<Id, Decimal> accMap = new Map<Id, Decimal>();

    for (AggregateResult agg : aggList) {
        
          Id accid =  (Id) agg.get('AccountId');
          Decimal amount=  (Decimal) agg.get('maxAmount');
         accMap.put(accid,amount);
    }

    System.debug(accMap);
    return accMap;
}


//44.write method that queries 10 contact record ,create set of ac id from it ,use the set to create map of account id vs min opportunity amount
  public Map<Id, Decimal> getData98() {
    List<Contact> conList = [
        SELECT Id, AccountId
        FROM Contact
        WHERE AccountId != null
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Contact con : conList) {
        accIds.add(con.AccountId);
    }

    List<AggregateResult> aggList = [
        SELECT AccountId, MIN(Amount) minAmount
        FROM Opportunity
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    Map<Id, Decimal> accMap = new Map<Id, Decimal>();

    for (AggregateResult agg : aggList) {
        Id accId = (Id) agg.get('AccountId');
        Decimal amount = (Decimal) agg.get('minAmount');

        accMap.put(accId, amount);
    }

    System.debug(accMap);
    return accMap;
}

//45.write method that queries 10 opp record ,create map of acc id vs opp name,use the map functions and aggregate query to create map of acc id vs avg opp amount
    
    public Map<Id, Decimal> getData99() {
    List<Opportunity> oppList = [
        SELECT Id, Name, AccountId
        FROM Opportunity
        WHERE AccountId != null
        LIMIT 10
    ];

    Map<Id, String> oppMap = new Map<Id, String>();

    Set<Id> accIds = new Set<Id>();

    for (Opportunity opp : oppList) {
        oppMap.put(opp.AccountId, opp.Name);
        accIds.add(opp.AccountId);
    }

    System.debug('Account ID vs Opportunity Name: ' + oppMap);

    List<AggregateResult> aggList = [
        SELECT AccountId, AVG(Amount) avgAmount
        FROM Opportunity
        WHERE AccountId IN :accIds //(oppMap.keyset())
        GROUP BY AccountId
    ];

    Map<Id, Decimal> accMap = new Map<Id, Decimal>();

    for (AggregateResult agg : aggList) {
        Id accId = (Id) agg.get('AccountId');
        Decimal amount = (Decimal) agg.get('avgAmount');

        accMap.put(accId, amount);
    }

    System.debug('Account ID vs Average Opportunity Amount: ' + accMap);

    return accMap;
}
    
    
//46.HW- write method that queries 10 contact record ,create map of acc id vs contact name,use the map functions and aggregate query to create map of countof id vs avg annual revenue
    
    
    public Map<Integer, Decimal> getData100() {
    List<Contact> conList = [
        SELECT Id, Name, AccountId
        FROM Contact
        WHERE AccountId != null
        LIMIT 10
    ];

    Map<Id, String> conMap = new Map<Id, String>();
    Set<Id> accIds = new Set<Id>();

    for (Contact con : conList) {
        conMap.put(con.AccountId, con.Name);
        accIds.add(con.AccountId);
    }

    System.debug('Account ID vs Contact Name: ' + conMap);

    List<AggregateResult> aggList = [
        SELECT COUNT(Id) totalCount, AVG(AnnualRevenue) avgRevenue
        FROM Account
        WHERE Id IN :accIds
    ];

    Map<Integer, Decimal> resultMap = new Map<Integer, Decimal>();

    for (AggregateResult agg : aggList) {
        Integer totalCount = (Integer) agg.get('totalCount');
        Decimal avgRevenue = (Decimal) agg.get('avgRevenue');

        resultMap.put(totalCount, avgRevenue);
    }

    System.debug('Count of Account IDs vs Average Annual Revenue: ' + resultMap);

    return resultMap;
}
        
        //26-10-2026 47.create map of acc id vs opp sum and getting accountid as input parameter
          public void getData(set<id> accids){

        
        
        list<aggregateResult> aggList=[select accountid,sum(amount)totalamount from opportunity where Accountid in:accids group by Accountid];
        
        map<id,decimal> accMap=new map<id,decimal>();
            
            for(aggregateResult agg:aggList){
            id accid=(id)agg.get('accounid');
        decimal amt=(decimal) agg.get('totalamount');
        accMap.put(accid,amt);
    
    }
    
    
    
          }
    
    
    //48.write method that queries 10 contact record , create set of contact id from it,use it to create map of contact id vs no of cases associated to it
    
public Map<Id, Integer> getData102() {
    List<Contact> conList = [
        SELECT Id, Name
        FROM Contact
        LIMIT 10
    ];

    Set<Id> conIds = new Set<Id>();

    for (Contact con : conList) {
        conIds.add(con.Id);
    }

    List<AggregateResult> aggList = [
        SELECT ContactId, COUNT(Id) totalCases
        FROM Case
        WHERE ContactId IN :conIds
        GROUP BY ContactId
    ];

    Map<Id, Integer> conMap = new Map<Id, Integer>();

    for (AggregateResult agg : aggList) {
        Id conId = (Id) agg.get('ContactId');
        Integer totalCases = (Integer) agg.get('totalCases');

        conMap.put(conId, totalCases);
    }

    System.debug(conMap);
    return conMap;
}

/*//49.write method that queries 10 candidate records,create set of job id from it,use it to create map of job id vs no of candidates passesd (status) also use it to create map of job id vs no of failed candidates
public void getData103() {
    List<Candidate__c> candList = [
        SELECT Id, Name, Job__c, Status__c
        FROM Candidate__c
        WHERE Job__c != null
        LIMIT 10
    ];

    Set<Id> jobIds = new Set<Id>();

    for (Candidate__c cand : candList) {
        jobIds.add(cand.Job__c);
    }

    List<AggregateResult> passedList = [
        SELECT Job__c, COUNT(Id) totalPassed
        FROM Candidate__c
        WHERE Job__c IN :jobIds AND Status__c = 'Passed'
        GROUP BY Job__c
    ];

    List<AggregateResult> failedList = [
        SELECT Job__c, COUNT(Id) totalFailed
        FROM Candidate__c
        WHERE Job__c IN :jobIds AND Status__c = 'Failed'
        GROUP BY Job__c
    ];

    Map<Id, Integer> passedMap = new Map<Id, Integer>();
    Map<Id, Integer> failedMap = new Map<Id, Integer>();

    for (AggregateResult agg : passedList) {
        Id jobId = (Id) agg.get('Job__c');
        Integer totalPassed = (Integer) agg.get('totalPassed');
        passedMap.put(jobId, totalPassed);
    }

    for (AggregateResult agg : failedList) {
        Id jobId = (Id) agg.get('Job__c');
        Integer totalFailed = (Integer) agg.get('totalFailed');
        failedMap.put(jobId, totalFailed);
    }

    System.debug('Job ID vs Passed Candidates: ' + passedMap);
    System.debug('Job ID vs Failed Candidates: ' + failedMap);
}*/
    //27-10
    //50.Q1-->write down the method that takes parameter name and annual revenue if annual revenue is greater than 500 create the account if less then make it 500 and create account
      public void createAccount(String name, Decimal annualRevenue) {
    Account acc = new Account();

    acc.Name = name;

    if (annualRevenue > 500) {
        acc.AnnualRevenue = annualRevenue;
    } else {
        acc.AnnualRevenue = 500;
    }

    insert acc;

    System.debug('Account Created: ' + acc.Id);
}
    // 51.Q2-->write down the method that queries 10 account record ,use the set of account id and create map of its associated contact id and lastname
    public Map<Id, String> getData104() {
    List<Account> accList = [
        SELECT Id, Name
        FROM Account
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Account acc : accList) {
        accIds.add(acc.Id);
    }

    List<Contact> conList = [
        SELECT Id, LastName, AccountId
        FROM Contact
        WHERE AccountId IN :accIds
    ];

    Map<Id, String> conMap = new Map<Id, String>();

    for (Contact con : conList) {
        conMap.put(con.Id, con.LastName);
    }

    System.debug(conMap);
    return conMap;
}
    
    //52.Q3-->write down the method that queries case record create set of account id from and create map of accountid vs total sum of amount of opportunities associated to account
    
    
    public Map<Id, Decimal> getData105() {
    List<Case> caseList = [
        SELECT Id, AccountId
        FROM Case
        WHERE AccountId != null
    ];

    Set<Id> accIds = new Set<Id>();

    for (Case cs : caseList) {
        accIds.add(cs.AccountId);
    }

    List<AggregateResult> aggList = [
        SELECT AccountId, SUM(Amount) totalAmount
        FROM Opportunity
        WHERE AccountId IN :accIds
        GROUP BY AccountId
    ];

    Map<Id, Decimal> accMap = new Map<Id, Decimal>();

    for (AggregateResult agg : aggList) {
        Id accId = (Id) agg.get('AccountId');
        Decimal totalAmount = (Decimal) agg.get('totalAmount');

        accMap.put(accId, totalAmount);
    }

    System.debug(accMap);
    return accMap;
}
    
    //53.Q4-->write down method that queries 10 opportunities and create set of accountid from it,create set to create map of accountid vs account name using set of contactid 
    
    public Map<Id, String> getData106() {
    List<Opportunity> oppList = [
        SELECT Id, AccountId
        FROM Opportunity
        WHERE AccountId != null
        LIMIT 10
    ];

    Set<Id> accIds = new Set<Id>();

    for (Opportunity opp : oppList) {
        accIds.add(opp.AccountId);
    }

    List<Contact> conList = [
        SELECT Id, AccountId
        FROM Contact
        WHERE AccountId IN :accIds
    ];

    Set<Id> conIds = new Set<Id>();

    for (Contact con : conList) {
        conIds.add(con.Id);
    }

    List<Account> accList = [
        SELECT Id, Name
        FROM Account
        WHERE Id IN :accIds
    ];

    Map<Id, String> accMap = new Map<Id, String>();

    for (Account acc : accList) {
        accMap.put(acc.Id, acc.Name);
    }

    System.debug(accMap);
    return accMap;
}
    
    
    
    //28-10-2026 Trigger - 1 trigger on 1 Object before ,after ,insert,update,delete,undelete ---DML operations >Trigger TriggerName on ObjectName (event-before insert,after insert,before update,after update)
    
    
    
    
    
    
    
}