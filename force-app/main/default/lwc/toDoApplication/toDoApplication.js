import { LightningElement } from 'lwc';

export default class ToDoApplication extends LightningElement {
    taskname="";
    taskdate=null;  

    changeHandler(event){
        let {name,value} = event.target;

        if(name === "taskname"){
            this.taskname = value;
        }else if(name === "taskdate")
            this.taskdate = value; 
        }

        resetHandler(){
          this.taskname="";
          this.taskdate=null;  
        }

        addTaskHandler(){
            
        }


    }