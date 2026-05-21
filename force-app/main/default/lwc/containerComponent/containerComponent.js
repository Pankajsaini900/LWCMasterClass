import {api, LightningElement } from 'lwc';

export default class ContainerComponent extends LightningElement {
    @api productFound=false;
    @api productList;
    @api parentCall = false;

    get hasProduct() {
        return this.productFound == "true" ?  true : false;
    }

    @api handleParentCall() {
        this.parentCall = true;
    }
}