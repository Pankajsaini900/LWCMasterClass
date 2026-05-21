import { LightningElement } from 'lwc';

export default class ContactInfo extends LightningElement {
    show = false;

    handleClick() {
        this.show = !this.show;
    }
}