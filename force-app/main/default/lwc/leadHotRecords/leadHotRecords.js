import { LightningElement, wire } from 'lwc';
import getLeadHotRecords from '@salesforce/apex/FetchLeadHotRecs.leadHotRecords';

const columns = [
    { label: 'Name', fieldName: 'Name' },
    { label: 'Status', fieldName: 'Status' },
    { label: 'Rating', fieldName: 'Rating', type: 'phone' },
];

export default class LeadHotRecords extends LightningElement {
    columns = columns;
    @wire(getLeadHotRecords) leads;
}