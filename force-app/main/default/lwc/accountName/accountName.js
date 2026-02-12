import { LightningElement, wire } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';

const FIELDS = ['Account.Name'];

export default class AccountName extends LightningElement {
    @wire(getRecord, { recordId: '001XXXXXXXXXXXX', fields: FIELDS })
    account;
}