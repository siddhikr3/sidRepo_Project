import { LightningElement,api,wire } from 'lwc';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Account';

export default class GetObjectInfoDemo extends LightningElement {

    accountInfo;
    accountError;

    @wire(getObjectInfo,{
        objectApiName:ACCOUNT_OBJECT
    })
    outputFunction({data,error}){
        if(data){
            this.accountInfo = data;
            this.accountError =null;
            console.log('Account Obj info',data);
        }
        else if(error){
            this.accountInfo = null;
            this.accountError = error;
            console.log('error',error);
        }
    }
}