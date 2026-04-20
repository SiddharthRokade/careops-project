import { LightningElement } from 'lwc';

export default class SimpleInterest extends LightningElement {
  currentOutput;
  rate;
  time;
  amount;

  principleHandler(event){
    this.amount = event.target.value;
  }
  RateHandler(event){
    this.rate = event.target.value;
  }
  yearHandler(event){
    this.time = event.target.value;
  }

  SIHandler(){
    if(this.amount && this.rate && this.time){
      const si = (this.amount*this.rate*this.time)/100;
      this.currentOutput = 'Simple interest is '+si;
    }
    else{
      this.currentOutput = 'Enter the values';
    }
  }
  
}