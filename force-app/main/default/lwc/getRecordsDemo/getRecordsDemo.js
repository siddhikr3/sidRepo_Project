import { LightningElement,wire,api} from 'lwc';
import {getrecords} from 'lightning/uiRecordApi';
import Account_Name_Field from '@salesforce/schema/Account.Name';
import Contact_Name_Field from '@salesforce/schema/Contact.Name';
export default class GetRecordsDemo extends LightningElement {

    @wire(getrecords,{
        records:[
            {record:['001dM00002l7M35QAE',], fields:[Account_Name_Field]},

            {record:['003dM00001ERHlnQAH'], fields:[Contact_Name_Field]}
                ]
    })
    outputFunction({data,error}){
        if(data){
            console.log('data',data);
        }
    else if(error)
        console.log('error',error)

    }



}