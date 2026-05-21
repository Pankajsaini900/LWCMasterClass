import { LightningElement } from 'lwc';

export default class TestLogOffModel extends LightningElement {
    showEmployeeLogOffModal = false;

    handleClick() {
        this.showEmployeeLogOffModal = true;
    }
}