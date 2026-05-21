import { LightningElement, wire } from 'lwc';
import getAccount from '@salesforce/apex/AccountRecordController.getAccount';
import validateUser from '@salesforce/apex/AccountRecordController.validateUser';
import verifyOtp from '@salesforce/apex/AccountRecordController.verifyOtp';

const ACCOUNT_COLUMNS = [
    { label: 'Id', fieldName: 'Id' },
    { label: 'Account Number', fieldName: 'AccountNumber' },
    { label: 'Billing Street', fieldName: 'BillingStreet' },
    { label: 'Type', fieldName: 'Type' }
];

export default class DoubleAuthrization extends LightningElement {
    email;
    password;
    otp;

    getUserInfo = true; 
    showOTP = false;
    hasPermission = false;

    Accounts = [];
    columns = ACCOUNT_COLUMNS;

    @wire(getAccount)
    wiredAccounts({ data, error }) {
        if (data) {
            this.Accounts = data;
        } else if (error) {
            console.error(error);
        }
    }

    handleInputChange(event) {
        const field = event.target.name;
        this[field] = event.target.value;
    }

    handleLogin() {
        validateUser({
            email: this.email,
            password: this.password
        })
        .then(result => {
            if (result) {
                this.getUserInfo = false;
                this.showOTP = true;
            } else {
                alert('Invalid credentials');
            }
        })
        .catch(error => {
            console.error(error);
        });
    }

    verifyOTP() {
        verifyOtp({
            email: this.email,
            enteredOtp: this.otp
        })
        .then(result => {
            if (result) {
                this.hasPermission = true;
                this.getUserInfo = false
                this.showOTP = false;
            } else {
                alert('Invalid OTP');
            }
        })
        .catch(error => {
            console.error(error);
        });
    }
}