import { api, LightningElement } from 'lwc';

export default class LoadACustomViewRecord extends LightningElement {
    @api recordId;
    objectApiName='Case';
    
}