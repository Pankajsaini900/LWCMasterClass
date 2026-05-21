import { LightningElement } from 'lwc';
import { createRecord } from 'lightning/uiRecordApi';
import CASE_OBJECT from '@salesforce/schema/Case';
import SUBJECT_FIELD from '@salesforce/schema/Case.Subject';
import PRIORITY_FIELD from '@salesforce/schema/Case.Priority';
import DESCRIPTION_FIELD from '@salesforce/schema/Case.Description';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class CustomCaseCreaterForm extends LightningElement {
    subject='';
    priority='';
    description='';

    get options() {
        return [
            { label: 'Low', value: 'Low' },
            { label: 'Medium', value: 'Medium' },
            { label: 'High', value: 'High' },
        ];
    }

    handleChange(event) {
        this.value = event.detail.value;

    }

    populateSubject(event) {
        this.subject = event.target.value;
    }

    populatePriority(event) {
        this.priority = event.target.value;
    }

    populateDescription(event) {
        this.description = event.target.value;
    }

    async createCase() {
        const fields = {};
        fields[SUBJECT_FIELD.fieldApiName]=this.subject;
        fields[PRIORITY_FIELD.fieldApiName]=this.priority;
        fields[DESCRIPTION_FIELD.fieldApiName]=this.description;

        let recordInput = { apiName :CASE_OBJECT.objectApiName , fields};
        await createRecord(recordInput)
        .then((record)=>{
            this.showToast('Success', `Case is created successfully with recordId ${record.id}`, 'success');
        })
        .catch(error=>{
            this.showToast('Error', 'record is not created', 'error');
        })
    }

    handleClear() {
       
        const inputs = this.template.querySelectorAll(
            'lightning-input, lightning-textarea, lightning-combobox'
        );
        inputs.forEach(input => {
            if (input.type === 'checkbox' || input.type === 'toggle') {
                input.checked = false;
            } else {
                input.value = null;
            }
        });
        this.showToast('Success', 'All fields are clear......', 'info');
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