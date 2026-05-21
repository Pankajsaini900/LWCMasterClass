import { LightningElement , api, track } from 'lwc';
import getRelatedContact from '@salesforce/apex/RelatedRecordViewerController.getRelatedContact';

export default class RelatedRecordViewer extends LightningElement {
    @api recordId
    @track data = [];
    error = '';

    @api childObjectApiName = 'Opportunity';
    @api fieldList = 'Name , StageName, CloseDate';
    @api lookupFieldApiName = 'AccountId';
    @api limitSize = '5';

    connectedCallback() {
        this.loadChildRecord();
    }


    async loadChildRecord() {
        try{
            console.log('reach here.......');
            const result = await getRelatedContact({
                recordId : this.recordId,
                childObjectApiName : this.childObjectApiName,
                fieldList : this.fieldList,
                lookupFieldApiName : this.lookupFieldApiName,
                limitSize : this.limitSize
            })
            console.log('result: ' + JSON.stringify(result));
            this.data = result
        }
        catch(e){
            this.data = [];
            this.error = e.body.message;
        }
    }

    get columns() {
        const field = this.fieldList.split(',').map(f=>f.trim()).filter(Boolean);
        return field.map(field=>({label : field , fieldName:field}));
    }
}