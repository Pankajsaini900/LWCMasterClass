import { LightningElement } from 'lwc';

export default class ConditionalRendering extends LightningElement {
    showMessage = true;
    showWelcomeBanner = false;
    showDiscount = false;
    eligible = null;

    toggleVisibility() {
        this.showMessage = !this.showMessage;
    }

    handleshowWelcomeBanner(event) {
        this.showWelcomeBanner = event.target.checked;
    }
    handleDiscountTemplate(event) {
        event.target.value > 500 ? this.showDiscount = true : this.showDiscount = false;
    }

    handleEligibleForVote(event) {
        const age = event.target.value;
        if (age === '' || age === null) {
            this.eligible = null;
        } else {
            this.eligible = age >= 18;
        }
    }
}