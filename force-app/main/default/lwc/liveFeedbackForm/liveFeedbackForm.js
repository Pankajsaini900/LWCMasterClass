import { LightningElement } from 'lwc';

export default class LiveFeedbackForm extends LightningElement {
    inputFirstName = '';
    inputLastName = '';
    inputemail = '';
    inputPhone = '';
    inputpies = '';
    inputGender = '';

    get options() {
        return [
            { label: 'Apple', value: 'apple' },
            { label: 'Blueberry', value: 'blueberry' },
            { label: 'Cherry', value: 'cherry' },
            { label: 'Pumpkin', value: 'pumpkin' },
        ];
    }


    get radioButton() {
        return [
            { label: 'Male', value: 'Male' },
            { label: 'Female', value: 'Female' },
        ];
    }

    handleChange(event) {
        const field = event.target.name;
        const value = event.detail.value || event.target.value;

        switch (field) {
            case 'firstName':
                this.inputFirstName = value;
                break;
            case 'lastName':
                this.inputLastName = value;
                break;
            case 'email':
                this.inputemail = value;
                break;
            case 'phone':
                this.inputPhone = value;
                break;
            case 'pies':
                this.inputpies = value;
                break;
            case 'gender':
                this.inputGender = value;
                break;
        }
    }
}