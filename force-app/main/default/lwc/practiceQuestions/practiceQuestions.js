import { LightningElement } from 'lwc';

export default class PracticeQuestions extends LightningElement {
    userInput = '';
    lengthOfString = '';
    userInputedNumber = '';
    inputedPrice = '';
    inputedQuantity = '';    

    //string to upperCase
    handelupperCaseConverter(event) {
        this.userInput = event.target.value;
    }

    get userInputToUpperCase() {
        return this.userInput.toUpperCase();
    }

    // string length........
    handelLengthCounter(event) {
        this.lengthOfString = event.target.value;
    }

    get lengthOfuserInputString() {
        return this.lengthOfString.length;
    }

    // number Odd or Even.....
    handelnumberOddOrEven(event) {
        this.userInputedNumber = event.target.value;
    }
    
    get numberOddOrEve() {
        return ((this.userInputedNumber % 2 == 0)?'even' : 'odd'); 
    }

    //total amount counter.....
    handeleTotalAmountCounter(event) {
        const field = event.target.name;
        const Value = event.target.value;
        
        switch(field){
            case 'inputedQuantity':
                this.inputedQuantity = Value;
                break;
            case 'inputedPrice':
                this.inputedPrice = Value;
                break;
        }
    }

    get calculatedAmount() {
        return this.inputedPrice * this.inputedQuantity;
    }
}