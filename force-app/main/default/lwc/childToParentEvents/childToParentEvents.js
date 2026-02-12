import { LightningElement } from 'lwc';

export default class ChildToParentEvents extends LightningElement {
    showFinalValue ={};
    eventReceived = false;
    selectedProduct ={};
    timestamp;
    selectedby = 'unknown as of now';

    handleProductSelection(event){
     this.eventReceived=true;   
        const{selectedProduct,timestamp,selectedby} = event.detail;
        this.selectedProduct = selectedProduct;
        this.timestamp = timestamp;
        this.selectedby = selectedby;
    }
}