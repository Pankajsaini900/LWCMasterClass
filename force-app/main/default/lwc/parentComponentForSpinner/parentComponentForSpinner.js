import { LightningElement } from 'lwc';

export default class ParentComponent extends LightningElement {
    isLoading = false;

    handleRefresh() {
        this.isLoading = true;
        setTimeout(() => {
            this.isLoading = false;
        }, 2000);
    }
}