import { LightningElement, wire } from 'lwc';
import fetchContact from '@salesforce/apex/contactDirectoryController.fetchContact';

export default class ContactDirectory extends LightningElement {
    conList;
    errorMessage;

    @wire(fetchContact) getContact({Data,Error}){
        if(Data){
            this.conList = Data
        }
        else if(Error){
            this.errorMessage=error.body.Message;
        }
    }
}