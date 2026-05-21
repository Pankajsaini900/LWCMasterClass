import { LightningElement, wire } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getObjectData from '@salesforce/apex/LightiningEditFunctionalityController.getObjectData';
import deleteRecord from '@salesforce/apex/LightiningEditFunctionalityController.deleteObjectData'

const actions = [
    { label: 'View', name: 'View' },
    { label: 'Edit', name: 'Edit' },
    { label: 'delete', name: 'delete' }
];
               
const columns = [
    { label: 'Id', fieldName: 'Id' },
    { label: 'Name', fieldName: 'Name'},
    { label: 'Industry', fieldName: 'Industry' },
    { label: 'Rating', fieldName: 'Rating'},
    {type: 'action',typeAttributes: { rowActions: actions },}
];

export default class LightiningEditFunctionality extends LightningElement {
    columns;
    mainPage = true;
    data;
    showRecordData;
    selectedRecordId;
    recordMode ;
    showDeleteTemplate;
    wiredResult;

    constructor() {
        super();
        this.columns = columns;
        this.showRecordData = false;
        this.showDeleteTemplate = false;
        this.recordMode = "view";
    }

    @wire(getObjectData)
    wiredObjectName(result){
        this.wiredResult = result; 
        if(result.data){
            this.data = result.data;
        } else if(result.error){
            console.error(result.error);
        }
    }


    handleRowAction(event) {
        const actionName = event.detail.action.name;
        const row = event.detail.row;
        switch (actionName) {
            case 'View':
                this.selectedRecordId = row.Id;
                this.recordMode = "view";
                this.showRecordData = true;
                break;
            case 'Edit':
                this.selectedRecordId = row.Id;
                this.recordMode = "edit";
                this.showRecordData = true;
                break;
            case 'delete':
                this.selectedRecordId = row.Id;
                this.deleteRow();
                this.showRecordData = false;
                this.showDeleteTemplate = true;
                break;
            default:
        }
    }

    handleSuccess(event) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Record updated successfully!',
                variant: 'success'
            })
        );
        refreshApex(this.wiredResult);
        this.recordMode = "view";
    }


    deleteRow() { 
        deleteRecord({ rawId: this.selectedRecordId })
        .then(() => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Record deleted successfully!',
                    variant: 'success'
                })
            );
            return refreshApex(this.wiredResult);
        })
        .catch(error => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error deleting record',
                    message: error.body.message,
                    variant: 'error'
                })
            );
            console.error('Error deleting record:', error);
        });
    }
}