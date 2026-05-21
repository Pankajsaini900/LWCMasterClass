import { LightningElement, wire } from 'lwc';
import getAllObjectNames from '@salesforce/apex/DynamicRecordCreator.getAllObjectNames';

export default class DynamicRecordCreator extends LightningElement {
    objectOptions = [];
    selectedObject;
    ifTrue = false;
    searchObjectName;

    @wire(getAllObjectNames)
    wiredObjects({ data, error }) {
        if (data) {
            this.objectOptions = data.map(obj => ({
                label: obj,
                value: obj
            }));
        } else if (error) {
            console.error('Error fetching objects:', error);
        }
    }
    
    handleChange(event) {
        this.selectedObject = event.detail.value;
        this.ifTrue = true;
    }

    handleSearchObject(event) {             
        this.searchObjectName = event.target.value;
        console.log('searchObjectName: '+this.searchObjectName);
        if(this.objectOptions.includes(this.searchObjectName)){
            console.log('Found');
        }else {
            console.log( wd  );
        }
    }
}