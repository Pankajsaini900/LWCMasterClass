import { LightningElement , wire , api } from 'lwc';
import callapex from '@salesforce/apex/WireDecorator.ShowMessage';

export default class WireComponanat extends LightningElement {
    @api message;
    @wire(callapex)

    wiredata({error,data}){
        if(data){
            this.message = data;
            
        }else if(error) {
            this.message = 'Error';
        }
    }
}