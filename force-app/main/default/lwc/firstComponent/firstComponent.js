import { LightningElement } from 'lwc';
import salaar from '@salesforce/resourceUrl/salaar';
import Devara from '@salesforce/resourceUrl/Devara';
import pushpa from '@salesforce/resourceUrl/pushpa';

export default class Tabs extends LightningElement {
    img1 = salaar;
    img2 = Devara;
    img3 = pushpa;
}