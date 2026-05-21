import { LightningElement, api } from 'lwc';

export default class GenericSpinner extends LightningElement {
    @api showSpinner = false;
    @api spinnerText = 'Loading...';
    @api spinnerSize = 'medium';
    @api spinnerVariant = 'brand';
    
}