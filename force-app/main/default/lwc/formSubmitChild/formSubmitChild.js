import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class FormSubmitChild extends LightningElement {
    fullName;
    email;

    handelChanges(event) {
        let fieldName = event.target.name;
        let value = event.target.value;

        switch (fieldName) {
            case "fullName":
                this.fullName = value;
                break;
            case "email":
                this.email = value;
                break;
        }
    }

    handleSubmit() {
        
        if (!this.fullName || !this.email) {
            this.showToast('Error', 'Please fill in both Full Name and Email', 'error');
            return;
        }

        this.dispatchEvent(new CustomEvent('sendformdata', {
            detail: {
                fullName: this.fullName,
                email: this.email
            }
        }));

        this.showToast('Success', 'Form submitted successfully!', 'success');
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: title,
                message: message,
                variant: variant
            })
        );
    }
}