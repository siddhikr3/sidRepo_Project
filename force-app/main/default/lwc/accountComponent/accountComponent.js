import { LightningElement } from 'lwc';
import createAccRecords from '@salesforce/apex/createAccountFromLwc.createAccountRec';
import {ShowTostEvent} from 'lightning/platformShowToastEvent';
export default class AccountComponent extends LightningElement {

    recAccount = {
      Name:'saq',
      Age__c: 22,
      ismarried__c:false,
      DateofBirth:undefined,
      Courses__c:"Net working"
    }
    
    get options(){
  return [{label:"salesforce",value:"salesforce"},
          {label:"Azure",value:"Azure"},
            {label:"net working",value:"Net working"}]
                }

  handlechange(event){
     //console.log('===?',event.target.name);
    if(event.target.name == 'AccName'){
    this.recAccount.Name = event.target.value;     
    }
    else if(event.target.name == 'age'){
    this.recAccount.Age__c = event.target.value;     
    }
    else if(event.target.name == 'dob'){
    this.recAccount.DateofBirth = event.target.value;     
    }
    else if(event.target.name == 'married'){
    this.recAccount.ismarried__c = event.target.value;     
    }
    else if(event.target.name == 'cources'){
    this.recAccount.Courses__c = event.target.value;     
    }
      
  }
                
handlesave(){
createAccRecords({recInfoFromLwc : this.recAccount})
.then(result =>{
  const evt = new ShowTostEvent({
    title:'Tost Notification Success',
    message:'your Account Record' + result+ 'Created Successfully',
    variant:'success',
    mode:'dismissable'
  });
     this.dispatchEvent(evt);
})

.catct(error =>{
  console.log("an error occured"+error)
})
}
}