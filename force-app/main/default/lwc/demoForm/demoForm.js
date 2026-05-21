import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import Toast from 'lightning/toast';
import LightningAlert from 'lightning/alert';

export default class DemoForm extends NavigationMixin(LightningElement) {
    flag = false;
    fields = ["Name", "Industry", "Rating", "status__c"];
    firstName;
    lastName;
    email;
    telePhone;
    gender;
    termAndConditions = false;
    languages;
    date;
    _selected = [];

    genderOption = [
        { label: 'male', value: 'male' },
        { label: 'female', value: 'female' },
        { label: 'other', value: 'other' }
    ];

    handleOnChangeValues(event) {
        if (event.target.name === "firstName") {
            this.firstName = event.target.value;
        } else if (event.target.name === "lastName") {
            this.lastName = event.target.value;
        } else if (event.target.name === "email") {
            this.email = event.target.value;
        } else if (event.target.name === "termAndConditions") {
            this.termAndConditions = event.target.checked;
        } else if (event.target.name === "date") {
            this.date = event.target.value;
        } else if (event.target.name === "telePhone") {
            this.telePhone = event.target.value;
        }
    }

    get btnDisableOrNot() {
        return !this.termAndConditions;
    }

    handleGenderChange(event) {
        this.gender = event.detail.value;
    }

    get options() {
        return [
            { label: 'English', value: 'en' },
            { label: 'German', value: 'de' },
            { label: 'Spanish', value: 'es' },
            { label: 'French', value: 'fr' },
            { label: 'Italian', value: 'it' },
            { label: 'Japanese', value: 'ja' },
        ];
    }

    get selected() {
        return this._selected.length ? this._selected : 'none';
    }

    handleLanguageChange(event) {
        this._selected = event.detail.value;
    }

    handleToShowData() {
        console.log("firstName: " + this.firstName);
        console.log("LastName: " + this.lastName);
        console.log("email: " + this.email);
        console.log("language: " + this._selected);
        console.log("Date: " + this.date);
        console.log("gender: " + this.gender);
        console.log("phone: " + this.telePhone);
        console.log("T&C accepted: " + this.termAndConditions);
    }

    handleSuccess(event) {
        const recordId = event.detail.id;

        Toast.show({
            label: "Account Created",
            message: "Account record created successfully!",
            mode: "dismissable",
            variant: "success"
        }, this);

        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: recordId,
                objectApiName: 'Account',
                actionName: 'view'
            }
        });
    }


    async handleAlertClick() {
        await LightningAlert.open({
            message: 'this is the alert message',
            theme: 'error',
            label: 'Error!',
        });
    }
}