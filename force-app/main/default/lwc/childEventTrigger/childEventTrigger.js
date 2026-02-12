import { LightningElement ,wire,api,track} from 'lwc';

export default class ChildEventTrigger extends LightningElement {
selectedProduct ={};

handleFiringEvent(){
  this.selectedProduct ={id:1, name: 'Geely Coolray'};
   
  const event = new CustomEvent('sendproductselected',{
    detail :{
      selectedProduct: this.selectedProduct,
      timestamp:new Date().toISOString(),
      selectedby:"siddu"
    }
  })

  this.dispatchEvent(event);

  }

}