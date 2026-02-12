import { LightningElement,api } from 'lwc';

export default class LoadARecordLds extends LightningElement {
    @api recordId;
    objectApiName ='Case';
    fields = ['CaseNumber','Priority','Status'];
}