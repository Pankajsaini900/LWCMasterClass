import { LightningElement, track } from 'lwc';
import getData from '@salesforce/apex/DynamicObjectController.getData';

export default class DynamicObjectDataViewer extends LightningElement {
    showFieldsToSelect = false;
    selectedFields = [];
    finalResult = [];
    objectApiName = '';
    data = [];
    recordLimit = 10;

    handleLimitChange(event) {
        this.recordLimit = parseInt(event.target.value, 10);
    }

    handleNextBtn() {
        const inputField = this.template.querySelector('lightning-input');
        const inputFieldValue = inputField.value.trim();

        if (!inputFieldValue) {
            console.error('Enter correct object name....');
        } else {
            this.objectApiName = inputFieldValue;
            console.log('Entered object name: ' + this.objectApiName);
            console.log('Limit: ' + this.recordLimit);
            this.showFieldsToSelect = true;
        }
    }

    handleOnClickEnter(event) {
        if (event.key === 'Enter' || event.keyCode === 13) {
            const fieldValue = event.target.value.trim();

            if (!fieldValue) {
                console.error('Field name cannot be empty');
                return;
            }

            if (!this.selectedFields.includes(fieldValue)) {
                this.selectedFields = [...this.selectedFields, fieldValue];
            }

            event.target.value = '';
        }
    }

    handleRemove(event) {
        const fieldNameToRemove = event.target.name;
        this.selectedFields = this.selectedFields.filter(
            field => field !== fieldNameToRemove
        );
    }

    handleFieldsNextBtn() {
        if (!this.recordLimit || this.recordLimit <= 0) {
            console.error('Please enter a valid record limit');
            return;
        }

        getData({
            objectApiName: this.objectApiName,
            fieldNames: this.selectedFields,
            recordLimit: parseInt(this.recordLimit, 10)
        })
            .then(result => {
                this.data = result;
                console.log('Data from Apex: '+ JSON.stringify(result));
                this.selectedFields = [];
                this.recordLimit = '';
            })
            .catch(error => {
                console.error('Error fetching data:', error);
        });

        this.createMergeVariable();
    }

    createMergeVariable(){
        let text1 = "result.";

        for (const item of this.selectedFields) {
            finalResult.push(text1.concat(item));
        }
        for(const item of this.finalResult){
            console.log('item...' + item);
        }
    }

}