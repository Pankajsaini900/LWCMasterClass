import { LightningElement, api } from 'lwc';

export default class ChildComponent extends LightningElement {
    isModalOpen = false;

    @api
    openModal() {
        this.isModalOpen = true;
    }

    closeModal() {
        this.isModalOpen = false;
    }

    constructor() {
        super();
        console.log('constructor  ++++++');
    }

    connectedCallback() {
        console.log('connectedCallback   ++++++');
    }

    renderedCallback() {
        console.log(' renderedCallback ++++++');
    }
}