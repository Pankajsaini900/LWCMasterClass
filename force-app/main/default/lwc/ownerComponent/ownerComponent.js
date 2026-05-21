import Rating from '@salesforce/schema/Account.Rating';
import { LightningElement } from 'lwc';

export default class OwnerComponent extends LightningElement {
    productList = [
        {id : 1 , name:'apple' , Rating : '3/5'},
        {id : 2 , name:'Mi' , Rating : '2/5'},
        {id : 3 , name:'samsung' , Rating : '4/5'},
    ];

    handelCallChild() {
        this.template.querySelector("c-container-component").handleParentCall();
    }
}