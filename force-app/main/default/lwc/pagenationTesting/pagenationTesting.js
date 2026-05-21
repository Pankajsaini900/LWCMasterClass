import { LightningElement } from 'lwc';

const columns = [
    { label: 'Fulfillment Name', fieldName: 'urlLink', type: 'url', typeAttributes: { label: { fieldName: 'name' }, target: '_blank' } },
    { label: 'Ref Number', fieldName: 'RefNumber' },
    { label: 'Start Date', fieldName: 'startDate', type: 'date' },
    { label: 'End Date', fieldName: 'endDate', type: 'date' },
    { label: 'Status', fieldName: 'status' },
    { label: 'Business Unit', fieldName: 'businessUnit' }
];

export default class PagenationTesting extends LightningElement {

    columns = columns;
    products = [];
    displayedRecords = [];

    totalRecords = 0;
    recordsPerPage = 15;
    totalPages = 0;
    startIndex = 0;
    endIndex = 0;

    connectedCallback() {
        this.generateDummyData(155);

        this.totalRecords = this.products.length;
        this.totalPages = Math.ceil(this.totalRecords / this.recordsPerPage);

        this.startIndex = 0;
        this.endIndex = this.recordsPerPage;

        this.showRecords();
    }

    firstPage() {
        this.startIndex = 0;
        this.endIndex = this.recordsPerPage;
        this.showRecords();
    }

    nextPage() {
        if (this.endIndex < this.totalRecords) {
            this.startIndex += this.recordsPerPage;
            this.endIndex = this.startIndex + this.recordsPerPage;

            if (this.endIndex > this.totalRecords) {
                this.endIndex = this.totalRecords;
            }

            this.showRecords();
        }
    }

    prevPage() {
        if (this.startIndex > 0) {

            this.startIndex -= this.recordsPerPage;

            if (this.startIndex < 0) {
                this.startIndex = 0;
            }

            this.endIndex = this.startIndex + this.recordsPerPage;

            if (this.endIndex > this.totalRecords) {
                this.endIndex = this.totalRecords;
            }

            this.showRecords();
        }
    }

    lastPage() {
        this.startIndex = (this.totalPages - 1) * this.recordsPerPage;
        this.endIndex = this.totalRecords;
        this.showRecords();
    }

    showRecords() {
        this.displayedRecords = this.products.slice(this.startIndex, this.endIndex);
    }

    generateDummyData(count) {
        const statuses = ['Active', 'Pending', 'Expired'];
        const businessUnits = ['Marketing', 'Sales', 'Finance'];
        const variants = ['Standard', 'Premium', 'Enterprise'];

        for (let i = 1; i <= count; i++) {
            this.products.push({
                id: i.toString(),
                urlLink: `https://example.com/fulfillment/${i}`,
                name: `Fulfillment ${i}`,
                RefNumber: `REF-${1000 + i}`,
                status: statuses[i % statuses.length],
                businessUnit: businessUnits[i % businessUnits.length],
                productName: `Product ${i}`,
                productCode: `P-${1000 + i}`,
                rmsProductCode: `RMS-${9000 + i}`,
                fulfillmentName: `Fulfillment ${i}`,
                productVariant: variants[i % variants.length],
                productVersion: `v${i}.0`
            });
        }
    }
}