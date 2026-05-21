import { LightningElement,api } from 'lwc';

export default class ChildComponanet extends LightningElement {
    myValue = "pankaj Saini";

    handlalChange(event) {
        this.myValue = event.target.value;
    }
}