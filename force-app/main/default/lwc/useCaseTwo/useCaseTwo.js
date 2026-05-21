import { LightningElement } from 'lwc';

export default class UseCaseTwo extends LightningElement {

    name = '';
    email = '';
    phone = '';
    age = '';

    handleChange(event) {
        const field = event.target.name;
        this[field] = event.target.value;
        event.target.setCustomValidity('');
        event.target.reportValidity();
    }

    handleSubmit() {
        let isValid = true;

        const inputs = this.template.querySelectorAll('lightning-input');

        inputs.forEach(input => {
            input.setCustomValidity('');

            if (input.name === 'name') {
                if (!this.name) {
                    input.setCustomValidity('Name cannot be blank');
                    isValid = false;
                } else if (this.name.trim().length <= 3) {
                    input.setCustomValidity('Name is too short');
                    isValid = false;
                }
            }

            if (input.name === 'email' && !this.email) {
                input.setCustomValidity('Email cannot be blank');
                isValid = false;
            }

            if (input.name === 'age' && this.age) {
                if (this.age <= 15 || this.age > 100) {
                    input.setCustomValidity('Age must be between 15 and 100');
                    isValid = false;
                }
            }

            input.reportValidity();
        });

        if (isValid) {
            console.log('Form submitted successfully');
            this.resetFields();
        }
    }

    resetFields() {
        this.name = '';
        this.email = '';
        this.phone = '';
        this.age = '';

        this.template.querySelectorAll('lightning-input').forEach(input => {
            input.setCustomValidity('');
            input.reportValidity();
        });
    }
}