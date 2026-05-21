import { LightningElement } from 'lwc';

export default class ParentToChildEvent extends LightningElement {
    eventReceived = false; 
    valueFormChild={};

    handelResponseFromChild(event) {
        this.eventReceived = true
        this.valueFormChild = event.detail;
    }
}