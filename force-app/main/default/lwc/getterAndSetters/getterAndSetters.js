import { LightningElement } from 'lwc';

export default class GetterAndSetters extends LightningElement {
    firstName = '';
    lastName = '';

    handelonChange(event) {
        const fieldName = event.target.name;
        const value = event.target.value;

        switch(fieldName){
                case 'firstName':
                    this.firstName = value;
                    break;
            case 'lastName':
                    this.lastName = value;
                    break;
        }
    }

    get fullName() {
        return `${this.firstName} ${this.lastName}`;
    }

}