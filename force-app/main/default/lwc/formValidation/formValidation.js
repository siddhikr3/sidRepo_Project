import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class FormValidation extends LightningElement {
    @track name;
    @track email;

    handleChange(event) {
        const field = event.target.dataset.field;
        this[field] = event.target.value;
    }

    handleSubmit() {
        // Validate all inputs
        const inputs = this.template.querySelectorAll('lightning-input');
        let isValid = true;

        inputs.forEach(input => {
            if (!input.checkValidity()) {
                input.reportValidity();
                isValid = false;
            }
        });

        if (!isValid) {
            return; // ❌ Stop form submission
        }

        // ✅ Form is valid
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Form submitted successfully',
                variant: 'success'
            })
        );

        // Call Apex or further processing here
    }
}