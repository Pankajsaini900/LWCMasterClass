import { LightningElement, api } from 'lwc';

export default class FlowNavigateToUrl extends LightningElement {
    @api recordIds; // Flow will pass collection
    @api pageLayout;

    connectedCallback() {
        if (this.recordIds && this.recordIds.length > 0 && this.pageLayout) {
            const idString = this.recordIds.join(',');
            const url = '/apex/LayoutViewer?ids=' + idString + '&pageLayout=' + encodeURIComponent(this.pageLayout);
            console.log('url: ' + url);
            window.open(url, '_blank');
        }
    }
}