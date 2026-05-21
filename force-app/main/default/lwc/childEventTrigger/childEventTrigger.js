import { LightningElement } from 'lwc';

export default class ChildEventTrigger extends LightningElement {
    selectedProduct={};

    handelClick(){
        this.selectedProduct = {id: 1, productName: 'Oreo!!'};
        const event = new CustomEvent('sendselectedevent', {
            detail:this.selectedProduct
        });
        this.dispatchEvent(event);  
    }
}