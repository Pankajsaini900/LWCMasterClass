import { LightningElement } from 'lwc';

export default class GetterExpression extends LightningElement {
    Fname = '';
    lname = '';

    handlalChange(event) {
        const field = event.target.name;
        if(field === 'Fname') {
            this.Fname = event.target.value;
        }
        else if(field === 'lname') {
            this.lname = event.target.value;
        }   
    }

    get uppercaseName() {
        //return `${this.Fname} ${this.lname}`.toUpperCase();
        return this.Fname.toUpperCase() + this.lname.toUpperCase();
    }
}