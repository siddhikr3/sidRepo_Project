import { LightningElement } from 'lwc';

export default class FlagDemo extends LightningElement {
    showDetails = false; // flag

    handleToggle() {
        this.showDetails = !this.showDetails;
    }
}