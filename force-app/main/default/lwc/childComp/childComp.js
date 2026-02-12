import { LightningElement , api } from 'lwc';

export default class ChildComp extends LightningElement {

@api com;
@api designation;
@api details;
@api isAvailable = false;

}