import { LightningElement } from 'lwc';

export default class ParentComponent extends LightningElement {

    handleClick() {
        const childCmp = this.template.querySelector('c-child-component');
        childCmp.openModal();
    }
}