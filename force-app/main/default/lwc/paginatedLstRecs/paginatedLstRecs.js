import { LightningElement, track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountPaginationCtrl.getAccounts';


export default class PaginatedLstRecs extends LightningElement {
    

    @track accounts = [];
    limitSize = 20;       // Records per fetch
    offsetSize = 0;       // Start point
    isLoading = false;    // To avoid duplicate calls
    allDataLoaded = false;

    connectedCallback() {
        this.loadMoreAccounts();
    }

    async loadMoreAccounts() {
        if (this.isLoading || this.allDataLoaded) {
            return;
        }
        this.isLoading = true;

        try {
            const result = await getAccounts({
                limitSize: this.limitSize,
                offsetSize: this.offsetSize
            });

            if (result.length > 0) {
                this.accounts = [...this.accounts, ...result];
                this.offsetSize += this.limitSize;   // Move to next batch
            } else {
                this.allDataLoaded = true;           // No more records
            }
        } catch (error) {
            console.error('Error loading accounts:', error);
        }

        this.isLoading = false;
    }

    // Trigger when user scrolls to bottom
    handleScroll(event) {
        const container = event.target;
        if (container.scrollTop + container.clientHeight >= container.scrollHeight - 10) {
            this.loadMoreAccounts();
        }
    }
}