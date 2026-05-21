public class basicusecases {
    
    public static String correctPassword = 'pankaj900';
    public static Integer count = 1 ;
    public static Integer countNumofString = 0;
    
    
    public static void attamptcounter() {
             
        string answer = correctpassword('pankaj');
        system.debug(answer);
        
        answer = correctpassword('pankaj900');
        system.debug(answer);
        
        answer = correctpassword('pankaj900');
        system.debug(answer);
        
        answer = correctpassword('panakj45');
        system.debug(answer);
        
        answer = correctpassword('panakj45');
        system.debug(answer);
        
        answer = correctpassword('panakj45');
        system.debug(answer);
        
        answer = correctpassword('panakj45');
        system.debug(answer);
    }
    
    public Static string correctpassword(String inputpassword) {
        if(count > 3){
            
            return 'maximum Attamp reached sorry :(';            
            
        }else{
        if(inputpassword == correctPassword) {
            
            count = 1;
            return ' success :) ';
            
        }else{
            
            count++;
            return 'failed';    
            
        } 
      }
    }
    
    public static void countstring(list<String> Statement) {
        
        
        integer counterForString = 0;        
        for(string countstring : Statement) {
            countNumofString = countstring.countMatches('is');
        }        
        
        system.debug(countNumofString);
        
        /*
        string iscountain = 'myString is a string variable is that contains the text ‘Hello, world!’';

        if(iscountain.Contains(StringToCount)) {
            system.debug('yes string is present');
        }else{
            system.debug(' string is Not present');            
        }

		Integer countString = iscountain.countMatches('is');
        system.debug(countString);
		*/
        
        
    }
    
    public static void CheckHighestAndLowest(list<integer> Marks) {
        integer i = 0;
        integer j = 0;
        integer heighest = Marks[0];
        integer lowest = Marks[0];
       
        while(i < Marks.size()){
            if(heighest < Marks[i]){
                heighest = Marks[i];
            }
            i++;
        }
        
        while(j < Marks.size()){
            if(lowest > Marks[j]){
                lowest = Marks[j];
            }
            j++;
        }
        	system.debug('heighest is :- ' + heighest + 'And lowest is :- ' + lowest);
        }   
    
}