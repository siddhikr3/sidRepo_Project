import { LightningElement,api,wire } from 'lwc';
import{getRecord} from 'lightning/uiRecordApi';

const FIELDS = ['Opportunity.Amount'];
export default class OppApplyDiscount extends LightningElement {

@api recordId;
discountPercentage = 0;
finalAmount = 0;
originalAmount;
startFlowFlag = false;

@wire(getRecord, {recordId: '$recordId', fields: FIELDS})
wiredOpp({data})
{
    if(data){
        this.originalAmount = data.fields.Amount.value;
        this.finalAmount = this.originalAmount;
    }
}

handleDiscountChange(event){
    this.discountPercentage = Number(event.target.value);
    this.finalAmount = this.originalAmount - (this.originalAmount * this.discountPercentage / 100);
};

startFlow(event){
this.startFlowFlag = true;
}

handleStatusChange(event){
    const status = event.detail.status;
    if(status === 'FINISHED'){
      this.startFlowFlag = false;
    }
}

get flowInputs(){
    return [
        {
        name : 'opportunityId',
        type : 'String',
        value: this.recordId
        },

        {
            name:'discountPercent',
            type:'Number',
            value: this.discountPercentage
        },
        {
            name:'finalAmount',
            type: 'Currency',
            value: this.finalAmount
        }
    ];
}

}