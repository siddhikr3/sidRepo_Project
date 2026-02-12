import { LightningElement } from 'lwc';

export default class Calculator extends LightningElement {
numberOne = '';
numberTwo = '';
result = 0;
displayOutput = false;

changeHandler(event){
if(event.target.name == "number1"){
this.numberOne = event.target.value;
}
if(event.target.name == "number2"){
this.numberTwo = event.target.value;
}
}

handleClick(event){
if(event.target.name == "add"){
this.result = parseInt(this.numberOne) + parseInt(this.numberTwo);
}

else if(event.target.name == "sub"){
this.result = parseInt(this.numberOne) - parseInt(this.numberTwo);
}

else if(event.target.name == "mul"){
this.result = parseInt(this.numberOne) * parseInt(this.numberTwo);

}
else if(event.target.name == "div"){
this.result = parseInt(this.numberOne) / parseInt(this.numberTwo);
}
this.displayOutput = true;
}
}