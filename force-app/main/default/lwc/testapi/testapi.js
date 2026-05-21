import { LightningElement ,api } from 'lwc';

export default class Testapi extends LightningElement {

    @api recordId;
    @api message = "this is message";
    
    handleevent(event){
        this.message = event.target.value;
    }
}