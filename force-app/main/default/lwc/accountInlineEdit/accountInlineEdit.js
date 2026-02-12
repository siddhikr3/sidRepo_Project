import { LightningElement, wire, track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountInlineEditController.getAccounts';
import updateAccounts from '@salesforce/apex/AccountInlineEditController.updateAccounts';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class AccountInlineEdit extends LightningElement {
    @track data;
    @track draftValues = [];

    columns = [
        { label: 'Name', fieldName: 'Name',editable: true },
        { label: 'Industry', fieldName: 'Industry',editable: true },
        { label: 'Phone', fieldName: 'Phone', type: 'phone',editable: true }
    ];

    @wire(getAccounts)
    wiredAccounts({ data, error }) {
        if (data) this.data = data;
    }

    handleSave(event) {
        const updatedFields = event.detail.draftValues;

        updateAccounts({ accountsToUpdate: updatedFields })
            .then(() => {
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Success',
                        message: 'Records updated',
                        variant: 'success'
                    })
                );
                this.draftValues = [];
                return refreshApex(this.wiredAccounts);
            })
            .catch(error => {
                console.error(error);
            });
    }
}