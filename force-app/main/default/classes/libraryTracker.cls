public class libraryTracker {
    
    public static list<string> allmyBook = new list<string>();
    public static map<string,string> borrowBookRecord = new map<string,string>();
    
    public static void addBooktoLibrary(string bookname) {
        allmyBook.add(bookname);
    }
    
    public static void displayallBook() {
        for(string bookname : allmyBook ){
            system.debug(bookname);
        }        
    }
    
    /*public static string borrow_book(string Bookname, string PersonName) {
        
        for(string searchBook : allmyBook){
            if(Bookname == searchBook){
				borrowBookRecord.put(bookName,PersonName);
                string temp = searchBook;
                allmyBook.remove(searchBook);                            
                return ' here is your book ;)' + temp ;
            }
        }
        return 'Sorry we dont\' have your Book right now :( ';
    }*/
    
    public static String borrow_book(String bookName , string PersonName) {
        
        for (Integer i = 0; i < allmyBook.size(); i++) {
            if (bookName == allmyBook[i]) {
                borrowBookRecord.put(bookName,PersonName);
                String borrowedBook = allmyBook.remove(i);
                return 'Here is your book: ' + borrowedBook;
            }
        }
        return 'Sorry, we don\'t have your book right now. :(';
    }
    
    public static void allborrowedBook() {
        for(string book_name : borrowBookRecord.keyset()){
            system.debug('the Name of the borrower is '+borrowBookRecord.get(book_name) + ' and the book name is ' + book_name);
        }
    }
}