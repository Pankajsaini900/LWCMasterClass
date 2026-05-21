import { LightningElement,api } from 'lwc';

export default class TestingSpinner extends LightningElement {
    @api isLoaded = false;
    handleClick() {
        this.isLoaded = !this.isLoaded;
    }
}