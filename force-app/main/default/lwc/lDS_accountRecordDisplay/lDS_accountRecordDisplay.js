import { api, LightningElement } from 'lwc';

export default class LDS_accountRecordDisplay extends LightningElement {
    @api recordId;
    objectApiName='Account';
    fields=['AccountNumber','Type','Industry','Rating'];
}