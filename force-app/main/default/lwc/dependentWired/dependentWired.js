import { api, LightningElement } from 'lwc';
import LightningModal from 'lightning/modal';
import { loadStyle, loadScript } from 'lightning/platformResourceLoader';
import BOOTSTRAP from '@salesforce/resourceUrl/bootstrap';

export default class DependentWired extends LightningElement {
    @api recordId;
    showModel = true;
    isLibLoaded = false;

    renderedCallback() {
        if (this.isLibLoaded) {
            return;
        }
        this.isLibLoaded = true;

        Promise.all([
            loadStyle(this, BOOTSTRAP + '/bootstrap/css/bootstrap.min.css'),
            loadScript(this, BOOTSTRAP + '/bootstrap/js/bootstrap.min.js')
        ])
        .then(() => {
            console.log('Bootstrap loaded successfully');
        })
        .catch(error => {
            console.error('Error loading bootstrap: ', error);
        });
    }

    handleOkay() {
        this.showModel = !this.showModel;
        console.log('model: ' + this.showModel);
    }
}