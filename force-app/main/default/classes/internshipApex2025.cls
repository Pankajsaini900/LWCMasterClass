/********************************
 * 
 *  
 * 
 ********************************/
 public class internshipApex2025 {
     public static void sortList() {
         List<string> fruitsName = new List<string>{'Mango', 'Banana', 'Strawberry','Orange', 'Papaya', 'Pineapple', 'Apple'};
         List<string> descSortedList = new List<string>();
         fruitsName.sort();
         System.debug(fruitsName);
         
         Integer length = fruitsName.size();      
         
         For(Integer i = length-1 ; i >=0 ; i--) {     
             descSortedList.add(fruitsName[i]);
         }
         System.debug(descSortedList); 
     }
     
     public static void reversedNameOfFruit() {
         list<string> fruitsName = new list<string>();
         List<string> reverseListName = new list<string>();
         
         fruitsName.add('Mango');
         fruitsName.add('Banana');
         fruitsName.add('Strawberry');
         fruitsName.add('Orange');
         fruitsName.add('Papaya');
         fruitsName.add('Pineapple');
         fruitsName.add('Apple');
         System.debug(fruitsName);
         For(string SingleFruitName : fruitsName) {
            string name = SingleFruitName.reverse();
            reverseListName.add(name);
         } 
         System.debug(reverseListName);
     }
     
     public static void convertingToUppercase(list<string> listOfMonths) {
         List<string> convertedtoUpperCase = new list<string>();
         
         For(string monthName : listOfMonths ) {
             string myString =monthName.toUpperCase();
             convertedtoUpperCase.add(myString);
         }
         System.debug(convertedtoUpperCase);
     } 
     
     public static void sapreatingOddEven(List<Integer> listOfNumber) {
         list<integer> listOfOdd = new list<integer>();
         list<integer> listOfEven = new list<integer>();
         Map<string,List<Integer>> oddEvenByNumber = new Map<string,List<Integer>>();
         
         
         For(Integer listNum : listOfNumber) {
             if (Math.mod(listNum, 2) == 0) {
                 listOfEven.add(listNum);
                 oddEvenByNumber.put('Even', listOfEven);                
                 } else {
                     listOfOdd.add(listNum);
                     oddEvenByNumber.put('Odd', listOfOdd);    
             }
         }
         System.debug('Even=> '+ oddEvenByNumber.get('Even'));
         System.debug('Odd=> '+ oddEvenByNumber.get('Odd'));
         
     }
     public static void removeDublicate(List<Integer> listOfNum) {
         System.debug(listOfNum);
         For(Integer i = 0 ; i < listOfNum.size(); i++) {
             For(Integer j = i+1 ; j < listOfNum.size();j++) {
                 if(listOfNum[i] == listOfNum[j]) {
                     listOfNum.remove(j);
                 }
                
             }                          
         }
         System.debug(listOfNum);
     }
     
     Public Static void mergingTwoMap(Map<String , Integer> firstMap , Map<String ,Integer> secondMap) {
         For(string key : secondMap.keySet()) {
             Integer value = secondMap.get(key);
             firstMap.put(key,value);
         }
         System.debug(firstMap);
     }
     
     public static void MostFrequent(List<Integer> listOfNum) {
    List<Integer> mostOccurrence = new List<Integer>();
    Integer maxCount = 0;

    for (Integer i = 0; i < listOfNum.size(); i++) {
        Integer current = listOfNum.get(i);
        Integer count = 1;

        for (Integer j = i + 1; j < listOfNum.size(); j++) {
            if (current == listOfNum.get(j)) {
                count++;
            }
        }

        if (count > maxCount) {
            maxCount = count;
            mostOccurrence.clear();              // Clear previous values
            mostOccurrence.add(current);         // Add new most frequent
        } else if (count == maxCount && !mostOccurrence.contains(current)) {
            mostOccurrence.add(current);         // Add tie value if not already added
        }
    }

    System.debug('Most frequent number(s): ' + mostOccurrence + ' (Count: ' + maxCount + ')');
}
  
}