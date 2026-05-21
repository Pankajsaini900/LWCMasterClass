import { LightningElement } from 'lwc';

export default class EmailValidation extends LightningElement {
    errorMessage = '';
    errorStyle = '';

    handleClick() {
        const emailInput = this.template.querySelector('.emailInput');
        const email = emailInput.value;

        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if(email == '') {
            this.errorMessage = 'email Can\'t be null';
            this.errorStyle = 'color : red';
        }else if (!emailRegex.test(email)) {
            this.errorMessage = '❌ email is not valid';
            this.errorStyle = 'color : red';            
        }else {
            this.errorMessage = '✅ email look\'s good';
            this.errorStyle = 'color : green'; 
        }   
    }
}