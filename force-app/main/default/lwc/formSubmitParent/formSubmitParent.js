import { LightningElement } from 'lwc';

export default class FormSubmitParent extends LightningElement {
     valuefromchild = [];
     isValueCome = false;
     
    handelReceivingData(event) {
        const receivedData = event.detail;
        this.valuefromchild.push(receivedData);
        this.isValueCome = true;
    }
}