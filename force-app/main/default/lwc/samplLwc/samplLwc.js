import { LightningElement } from 'lwc';

export default class SamplLwc extends LightningElement {
     greeting = 'World';  // One-way binding example
    name = '';           // For two-way binding

    handleChange(event) {
        this.name = event.target.value;
    }
}