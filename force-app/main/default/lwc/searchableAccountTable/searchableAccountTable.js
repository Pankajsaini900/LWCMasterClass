import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getAccounts from '@salesforce/apex/AccountController.getAccountList';

const columns = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Type', fieldName: 'Type' },
    { label: 'Phone', fieldName: 'Phone' },
    { label: 'Industry', fieldName: 'Industry' },
    { label: 'Rating', fieldName: 'Rating' },
    { label: 'Annual Revenue', fieldName: 'AnnualRevenue', type: 'currency' },
    { label: 'Website', fieldName: 'Website' },
    { label: 'Account Number', fieldName: 'AccountNumber' },
    { label: 'Number of Employees', fieldName: 'NumberOfEmployees', type: 'number' },
];

const PAGE_SIZE = 10;
const SEARCH_DELAY = 300;

export default class SearchableAccountTable extends LightningElement {
    columns = columns;
    originalAccounts = [];
    allAccounts = [];
    accounts = [];

    totalPage = 0;
    currentPage = 1;
    pageSize = PAGE_SIZE;
    totalRecords = 0;
    
    isLoading = false;
    searchTimeout;

    connectedCallback() {
        this.loadAccounts();
    }

    loadAccounts() {
        this.isLoading = true;
        
        getAccounts()
            .then((result) => {
                this.originalAccounts = result;
                this.allAccounts = [...result];
                this.totalRecords = this.allAccounts.length;
                this.calculateTotalPages();
                this.loadPage(1);
                
                if (this.originalAccounts.length === 0) {
                    this.showToast(
                        'Info',
                        'No accounts found in the system.',
                        'info'
                    );
                }
                
                this.isLoading = false;
            })
            .catch((error) => {
                console.error('Error loading accounts:', error);
                this.showToast(
                    'Error',
                    'Failed to load accounts: ' + (error.body?.message || error.message),
                    'error'
                );
                this.isLoading = false;
            });
    }

    handleSearch(event) {
        clearTimeout(this.searchTimeout);

        const searchTerm = event.target.value.toLowerCase().trim();

        this.searchTimeout = setTimeout(() => {
            this.performSearch(searchTerm);
        }, SEARCH_DELAY);
    }

    performSearch(searchTerm) {
        if (searchTerm === '') {
            this.allAccounts = [...this.originalAccounts];
        } else {
            this.allAccounts = this.originalAccounts.filter((account) => {
                const nameMatch = account.Name && 
                    account.Name.toLowerCase().includes(searchTerm);
                const phoneMatch = account.Phone && 
                    account.Phone.toLowerCase().includes(searchTerm);
                const industryMatch = account.Industry && 
                    account.Industry.toLowerCase().includes(searchTerm);

                return nameMatch || phoneMatch || industryMatch;
            });
        }

        this.currentPage = 1;
        this.totalRecords = this.allAccounts.length;
        this.calculateTotalPages();
        this.loadPage(1);
    }

    calculateTotalPages() {
        this.totalPage = this.allAccounts.length > 0 
            ? Math.ceil(this.allAccounts.length / this.pageSize)
            : 0;
    }

    loadPage(pageNumber) {
        const startIndex = (pageNumber - 1) * this.pageSize;
        const endIndex = startIndex + this.pageSize;
        this.accounts = this.allAccounts.slice(startIndex, endIndex);
        this.currentPage = pageNumber;
    }

    handlePrevious() {
        if (this.currentPage > 1) {
            this.loadPage(this.currentPage - 1);
            this.scrollToTop();
        }
    }

    handleNext() {
        if (this.currentPage < this.totalPage) {
            this.loadPage(this.currentPage + 1);
            this.scrollToTop();
        }
    }

    handlePageSizeChange(event) {
        const newPageSize = parseInt(event.target.value, 10);

        if (newPageSize > 0 && newPageSize <= 50) {
            this.pageSize = newPageSize;
            this.currentPage = 1;
            this.calculateTotalPages();
            this.loadPage(1);
            this.scrollToTop();
        } else {
            this.showToast(
                'Warning',
                'Page size must be between 1 and 50.',
                'warning'
            );
        }
    }

    scrollToTop() {
        const card = this.template.querySelector('lightning-card');
        if (card) {
            card.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: title,
                message: message,
                variant: variant,
                mode: 'dismissable'
            })
        );
    }

    get hasAccounts() {
        return this.allAccounts.length > 0;
    }

    get isPreviousDisabled() {
        return this.currentPage === 1;
    }

    get isNextDisabled() {
        return this.currentPage === this.totalPage || this.totalPage === 0;
    }
}