import { LightningElement,track} from 'lwc';

export default class TrackComp extends LightningElement {
    @track myDetails = "siddu"
    @track mytask = ["meeting","offisce","bootcamp"]
    handleclick(event){
        this.myDetails = "siddhik"
    }
    addhandleclick(event){
       this.mytask.push("testing");
    }
}