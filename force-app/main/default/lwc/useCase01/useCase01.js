//     progress Bar in lightning data table custom 

import { LightningElement, wire } from 'lwc';
import getAccount from '@salesforce/apex/AccountController.getAccountForProgressBar';

const columns = [
    { label: 'Id', fieldName: 'Id' },
    { label: 'Account Number', fieldName: 'AccountNumber' },
    { label: 'Billing Street', fieldName: 'BillingStreet' },
    { label: 'Type', fieldName: 'Type' },
    { label: 'Win Ratio', fieldName:'Win_Ratio__c'}
]

export default class UseCase01 extends LightningElement {

    data;
    columns = columns;

    @wire(getAccount) getAccount({data,error}){
        if(data){
            this.data = data;
        }else if(error){
            console.error(error);
        }
    }
}