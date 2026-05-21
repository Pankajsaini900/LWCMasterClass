import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

import CASE_NUMBER from '@salesforce/schema/Case.CaseNumber';
import ORIGIN_FIELD from '@salesforce/schema/Case.Origin';
import TYPE_FIELD from '@salesforce/schema/Case.Type';
import STATUS_FIELD from '@salesforce/schema/Case.Status';
import PRIORITY_FIELD from '@salesforce/schema/Case.Priority';
import SUBJECT_FIELD from '@salesforce/schema/Case.Subject';

export default class LoadRecordWithoutOFField extends LightningElement {
    @api recordId;

    // Add as many fields as you want here
    fields = [
        CASE_NUMBER,
        ORIGIN_FIELD,
        TYPE_FIELD,
        STATUS_FIELD,
        PRIORITY_FIELD,
        SUBJECT_FIELD
    ];

    @wire(getRecord, { recordId: '$recordId', fields: '$fields' })
    caseVar;

    get caseNumber() {
        return getFieldValue(this.caseVar.data, CASE_NUMBER);
    }

    get origin() {
        return getFieldValue(this.caseVar.data, ORIGIN_FIELD);
    }

    get type() {
        return getFieldValue(this.caseVar.data, TYPE_FIELD);
    }

    get status() {
        return getFieldValue(this.caseVar.data, STATUS_FIELD);
    }

    get priority() {
        return getFieldValue(this.caseVar.data, PRIORITY_FIELD);
    }

    get subject() {
        return getFieldValue(this.caseVar.data, SUBJECT_FIELD);
    }
}