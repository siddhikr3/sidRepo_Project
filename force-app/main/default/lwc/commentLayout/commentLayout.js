import { LightningElement, api } from 'lwc';

export default class CommentLayout extends LightningElement {
    @api recordId;
    @api objectApiName;
}