import { LightningElement } from 'lwc';

export default class ParentComp2 extends LightningElement {
  receivedData;
  handleEvent(customEvt){
     this.receivedData = customEvt.detail;
  }
}