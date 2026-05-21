import { LightningElement } from 'lwc';

export default class PasswordStrengthChecker extends LightningElement {
    infoMessage = '';
    infoMessageStyle = '';

    handleClick() {
        const inputField = this.template.querySelector('.passwordInput');
        const inputValue = inputField.value;

        console.log('Password entered:', inputValue);

        if (inputValue.length === 0) {
            this.infoMessage = '⚠️ Please enter a password';
            this.infoMessageStyle = 'color:gray;';
        } else if (inputValue.length < 4) {
            this.infoMessage = '❌ Too weak';
            this.infoMessageStyle = 'color:red;';
        } else if (inputValue.length < 7) {
            this.infoMessage = '🟡 Medium strength';
            this.infoMessageStyle = 'color:orange;';
        } else {
            this.infoMessage = '✅ Strong password';
            this.infoMessageStyle = 'color:green;';
        }
    }
}