import { LightningElement ,wire} from 'lwc';
import getAccountData from '@salesforce/apex/AccountHelper.getAccountData';
const columns = [
    { label: 'Account Name', fieldName: 'Name' },
    { label: 'Account Industry', fieldName: 'Industry' },
    { label: 'Account Rating', fieldName: 'Rating' },
];
export default class WireDecoratorWithFunction extends LightningElement {
columns = columns;
 
    accounts;
    errors;

 @wire(getAccountData) accountFunction({data,error}){
    if(data){
        console.log(data);
       let updatedAccounts = data.map((curritem) => {

            let updatedObject = {};

            if(!curritem.hasOwnProperty("Rating")){
             updatedObject = {...curritem, Rating:'Warm'}
            }else{
                updatedObject = {...curritem}
            }
            return updatedObject;
        });
         
        console.log("updtedAccounts",updatedAccounts);
        this.accounts =[...updatedAccounts];
        this.errors = null;
    }else if(error){
        console.log(error);
        this.accounts =null;
        this.errors = error;
    }

 } 
}