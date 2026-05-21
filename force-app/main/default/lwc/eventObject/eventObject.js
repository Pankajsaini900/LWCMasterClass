import { LightningElement } from 'lwc';

export default class EventObjectDemo extends LightningElement {
    inputField = '';
    inputValue = '';
    buttonLabel = '';
    clickedButtonId = '';
    eventType = '';
    currentTargetTag = '';

    handleInputChange(event) {
        this.inputField = event.target.name;
        this.inputValue = event.target.value;
        this.eventType = event.type;

        console.log('Name:', event.target.name);
        console.log('Value:', event.target.value);
        console.log('Type:', event.type);
    }

    handleButtonClick(event) {
        this.buttonLabel = event.target.label;
        this.eventType = event.type;

        console.log('Button Label:', event.target.label);
        console.log('Type:', event.type);
    }

    handleDivClick(event) {
        this.clickedButtonId = event.target.dataset.id || 'Clicked outside a button';
        this.currentTargetTag = event.currentTarget.tagName;
        this.eventType = event.type;

        console.log('Clicked ID:', this.clickedButtonId);
        console.log('Current Target:', this.currentTargetTag);
    }
}