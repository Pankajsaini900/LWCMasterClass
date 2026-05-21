import { LightningElement, track } from 'lwc';
import findRelatedData from '@salesforce/apex/OppRelatedDataController.findRelatedData';
import searchAccountName from '@salesforce/apex/OppRelatedDataController.searchAccountName';


const contactColumns = [
    { label: 'Contact Name', fieldName: 'Name', type: 'text' },
    { label: 'Email', fieldName: 'Email', type: 'email' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' }
];

const caseColumns = [
    { label: 'Case Number', fieldName: 'CaseNumber', type: 'text' },
    { label: 'Status', fieldName: 'Status', type: 'text' }
];

const opportunityColumns = [
    { label: 'Opportunity Name', fieldName: 'Name', type: 'text' },
    { label: 'Stage', fieldName: 'StageName', type: 'text' },
    { label: 'Amount', fieldName: 'Amount', type: 'currency' }
];

export default class OppRelatedData extends LightningElement {
    accountNameList = [];
    objectName = '';
    isLoading = false;
    hasSearched = false;


    contactColumns = contactColumns;
    caseColumns = caseColumns;
    opportunityColumns = opportunityColumns;
    

    @track recordData = {
        relatedContact: [],
        relatedCase: [],
        relatedOpportunity: []
    };

    typingTimer;

    handleOnChange(event) {
        this.objectName = event.target.value;
        clearTimeout(this.typingTimer);

        if (this.objectName.length < 2) {
            this.accountNameList = [];
            return;
        }

        this.typingTimer = setTimeout(() => {
            searchAccountName({ accountName: this.objectName })
                .then(result => {
                    console.log('Account Suggestions:', result);
                    this.accountNameList = result;
                })
                .catch(error => {
                    console.error(error);
                })
                .finally (()=>{
                    this.isLoading = false;
                });
        }, 400);
    }

    handleAccountSelect(event) {
        this.objectName = event.currentTarget.dataset.name;
        this.accountNameList = [];

        console.log('Selected Account:', this.objectName);

        this.handleSearch();
    }

    handleSearch() {
        this.isLoading = true;
        this.hasSearched = true;

        findRelatedData({ accountName: this.objectName })
            .then(result => {
                this.recordData = result;
            })
            .catch(error => {
                console.error(error);
            })
            .finally(() => {
                this.isLoading = false;
            });
    }

    get noDataFound() {
        return (
            this.hasSearched &&
            !this.isLoading &&
            this.recordData.relatedContact.length === 0 &&
            this.recordData.relatedCase.length === 0 &&
            this.recordData.relatedOpportunity.length === 0
        );
    }

}