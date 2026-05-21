public class testConstructer {
    
    public static void oddEven() {
        Map<String, List<Integer>> oddEvenMap = new Map<String, List<Integer>>{
            'Even' => new List<Integer>(),
                'Odd' => new List<Integer>()
                };
                    
                    for(Integer i = 0; i <= 20; i++) {
                        String key = (Math.mod(i, 2) == 0) ? 'Even' : 'Odd';
                        
                        oddEvenMap.get(key).add(i);
                    }

        for(String key : oddEvenMap.keySet()) {
            System.debug(key + ' numbers: ' + oddEvenMap.get(key));
        }
    }
}